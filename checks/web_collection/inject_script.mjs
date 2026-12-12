import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';

export async function injectScript(page, dir, script) {
  const test = fs.readFileSync(script).toString('base64');
  await page.route('**/index.html', async route => {
    const html = fs.readFileSync(path.join(dir, 'index.html'), 'utf8');
    const start = 'engine.startGame({';
    assert.ok(html.includes(start), 'Godot Web entry point changed');
    const inject = `engine.preloadFile(Uint8Array.from(atob('${test}'), c => c.charCodeAt(0)), '/review.gd');
      engine.startGame({args: ['--script', '/review.gd'],`;
    await route.fulfill({ contentType: 'text/html', body: html.replace(start, inject) });
  });
}
