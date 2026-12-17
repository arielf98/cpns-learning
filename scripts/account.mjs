import { createHash, randomBytes } from 'node:crypto';
import { mkdtemp, rm, writeFile } from 'node:fs/promises';
import { spawnSync } from 'node:child_process';
import { tmpdir } from 'node:os';
import { join } from 'node:path';

const [target, role, emailInput, name] = process.argv.slice(2);
const email = emailInput?.trim().toLowerCase();
if (!['--local', '--remote'].includes(target) || !['admin', 'user'].includes(role)
    || !email || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email) || email.length > 254
    || !name?.trim() || name.length > 70) {
  console.error('Penggunaan: npm run account -- --local admin email@example.com "Nama"');
  process.exit(1);
}

const password = randomBytes(24).toString('base64url');
const salt = randomBytes(16).toString('hex');
const verifier = createHash('sha256').update(salt + password).digest('hex');
const sqlString = value => "'" + value.replaceAll("'", "''") + "'";
const directory = await mkdtemp(join(tmpdir(), 'ruang-skd-'));
try {
  const file = join(directory, 'account.sql');
  await writeFile(file, `INSERT INTO users (role, email, name, salt, verifier)
  VALUES (${[role, email, name.trim(), salt, verifier].map(sqlString).join(', ')})
  ON CONFLICT(role) DO UPDATE SET email = excluded.email, name = excluded.name,
    salt = excluded.salt, verifier = excluded.verifier;
  DELETE FROM sessions WHERE role = ${sqlString(role)};`, { mode: 0o600 });
  const wrangler = process.platform === 'win32' ? 'wrangler.cmd' : 'wrangler';
  const result = spawnSync(wrangler, ['d1', 'execute', 'DB', target, '--file', file, '--yes'], { stdio: 'inherit' });
  if (result.status !== 0) {
    process.exitCode = 1;
  } else {
    console.log(`\nAkun ${role}: ${email}\nKata sandi: ${password}\nSimpan kata sandi ini sekarang. Menjalankan perintah lagi mengganti kata sandi dan mengakhiri sesi akun tersebut.`);
  }
} finally {
  await rm(directory, { recursive: true, force: true });
}
