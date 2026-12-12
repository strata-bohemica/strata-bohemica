import fs from 'node:fs';
import path from 'node:path';
import { launch, loadChromium, serve } from '../web_audio/harness.mjs';
import { injectScript } from './inject_script.mjs';

const dir = path.resolve(process.argv[2]);
const output = path.resolve(process.argv[3]);
fs.mkdirSync(output, { recursive: true });
const { srv, port } = await serve(dir);
let browser;
try {
  browser = await launch(loadChromium());
  const page = await browser.newPage({ viewport: { width: 1280, height: 720 }, deviceScaleFactor: 1 });
  page.on('console', message => { if (message.type() === 'error') console.error(message.text()); });
  await injectScript(page, dir, new URL('./mini_views.gd', import.meta.url));
  await page.goto(`http://127.0.0.1:${port}/index.html`);
  for (const name of ['riverbank', 'field-path', 'grass-at-night']) {
    await page.waitForFunction(name => window.miniView === name, name, { timeout: 120000 });
    await page.locator('#canvas').screenshot({ path: path.join(output, name + '.png') });
    await page.evaluate(() => { window.miniView = null; });
  }
} finally {
  await browser?.close();
  srv.close();
}
