import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import { launch, loadChromium, serve } from '../web_audio/harness.mjs';

const dir = path.resolve(process.argv[2]);
const test = fs.readFileSync(new URL('./download_check.gd', import.meta.url)).toString('base64');
const preview = name => JSON.parse(fs.readFileSync(new URL(
  '../../museum/data/previews/' + name + '.json', import.meta.url)));
const success = preview('OBJ-ADZE-001_adze').sha256;
const missing = preview('OBJ-AWL-001_awl').sha256;
const { srv, port } = await serve(dir);
let browser;
try {
  browser = await launch(loadChromium());
  const page = await browser.newPage();
  const observations = new Map();
  page.on('response', response => observations.set(new URL(response.url()).pathname, response.status()));
  page.on('console', message => { if (message.type() === 'error') console.error(message.text()); });
  await page.route('**/detail/' + missing + '.glb', route => route.fulfill({ status: 404, body: '' }));
  await page.route('**/index.html', async route => {
    const html = fs.readFileSync(path.join(dir, 'index.html'), 'utf8');
    const start = 'engine.startGame({';
    assert.ok(html.includes(start), 'Godot Web entry point changed');
    const inject = `engine.preloadFile(Uint8Array.from(atob('${test}'), c => c.charCodeAt(0)), '/collection_check.gd');
      engine.startGame({args: ['--script', '/collection_check.gd'],`;
    await route.fulfill({ contentType: 'text/html', body: html.replace(start, inject) });
  });
  await page.goto(`http://127.0.0.1:${port}/index.html`);
  await page.waitForFunction(() => window.collectionCheckPassed === true, null, { timeout: 180000 });
  assert.equal(observations.get('/detail/' + success + '.glb'), 200);
  assert.equal(observations.get('/detail/' + missing + '.glb'), 404);
  console.log('PASS collection: Chromium installed the requested GLB and kept the preview after a 404');
} finally {
  await browser?.close();
  srv.close();
}
