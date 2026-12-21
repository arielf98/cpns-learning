import { execFileSync } from 'node:child_process';

// Workers Builds also runs the custom build for previews and npm run build (dry run).
const { WORKERS_CI, WORKERS_CI_BRANCH, WRANGLER_COMMAND, npm_lifecycle_event } = process.env;
if (WORKERS_CI === '1' && WORKERS_CI_BRANCH === 'main' &&
    WRANGLER_COMMAND === 'deploy' && npm_lifecycle_event !== 'build') {
  console.log('Checking production D1 migrations before deploying main.');
  execFileSync('npm', ['run', 'db:remote'], { stdio: 'inherit' });
}
