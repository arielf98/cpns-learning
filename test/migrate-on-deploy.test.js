import assert from 'node:assert/strict';
import { spawnSync } from 'node:child_process';
import { mkdtempSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { test } from 'node:test';
import { fileURLToPath } from 'node:url';

const script = fileURLToPath(new URL('../scripts/migrate-on-deploy.mjs', import.meta.url));

test('only the main Workers Builds deployment applies D1 migrations and errors stop the build', t => {
  const dir = mkdtempSync(join(tmpdir(), 'skd-ci-'));
  t.after(() => rmSync(dir, { recursive: true, force: true }));
  // Isolate PATH so even a failing test cannot reach a real database.
  writeFileSync(join(dir, 'npm'), '#!/bin/sh\necho "$@"\nexit "${EXIT_CODE:-0}"\n', { mode: 0o755 });
  const production = { WORKERS_CI: '1', WORKERS_CI_BRANCH: 'main', WRANGLER_COMMAND: 'deploy' };
  const run = env => spawnSync(process.execPath, [script], {
    encoding: 'utf8', env: { ...production, ...env, PATH: dir },
  });
  for (const env of [
    { WORKERS_CI: '' }, { WORKERS_CI_BRANCH: '' }, { WORKERS_CI_BRANCH: 'preview' },
    { WRANGLER_COMMAND: 'dev' }, { WRANGLER_COMMAND: 'versions upload' },
    { npm_lifecycle_event: 'build' },
  ]) {
    const skipped = run(env);
    assert.equal(skipped.status, 0, skipped.stderr);
    assert.equal(skipped.stdout, '');
  }
  const deployed = run({});
  assert.equal(deployed.status, 0, deployed.stderr);
  assert.deepEqual(deployed.stdout.trim().split('\n').slice(1), ['run db:remote']);
  assert.notEqual(run({ EXIT_CODE: '1' }).status, 0);
});
