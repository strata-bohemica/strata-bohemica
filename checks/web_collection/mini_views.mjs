import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import { loadChromium, serve } from '../web_audio/harness.mjs';
import { injectScript } from './inject_script.mjs';

const dir = path.resolve(process.argv[2]);
const output = path.resolve(process.argv[3]);
fs.mkdirSync(output, { recursive: true });
const { srv, port } = await serve(dir);
let browser;
try {
  browser = await loadChromium().launch({
    executablePath: process.env.CHROMIUM_PATH,
    headless: false,
    args: ['--use-gl=angle', '--use-angle=gl', '--ignore-gpu-blocklist'],
  });
  const page = await browser.newPage({ viewport: { width: 1280, height: 720 }, deviceScaleFactor: 1 });
  page.on('console', message => { if (message.type() === 'error') console.error(message.text()); });
  await injectScript(page, dir, new URL('./mini_views.gd', import.meta.url));
  await page.goto(`http://127.0.0.1:${port}/index.html`);
  for (const name of ['riverbank', 'field-path', 'grass-at-night']) {
    await page.waitForFunction(() => Boolean(window.miniView), name, { timeout: 120000 });
    const frame = await page.evaluate(() => ({ name: window.miniView, png: window.miniPng }));
    assert.equal(frame.name, name, 'Expected a rendered view with visible detail');
    fs.writeFileSync(path.join(output, name + '.png'), Buffer.from(frame.png, 'base64'));
    await page.evaluate(() => { window.miniView = null; });
  }
} finally {
  await browser?.close();
  srv.close();
}
