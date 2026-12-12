// node RunCertificate.mjs
// Recompile with checked integer arithmetic, verify every (w,h) exactly once,
// and reject a purported universal constant just below the claimed optimum.
import { spawnSync } from 'node:child_process';
import { mkdtempSync, rmSync, existsSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const source = join(dirname(fileURLToPath(import.meta.url)), 'BoxCertificate.cs');
const scratch = mkdtempSync(join(tmpdir(), 'lattice-certificate-'));
const exe = join(scratch, 'BoxCertificate.exe');
const windows = process.platform === 'win32';
const framework = join(process.env.WINDIR || 'C:/Windows', 'Microsoft.NET/Framework64/v4.0.30319/csc.exe');
function run(bin, args) {
  const proc = spawnSync(bin, args, {encoding: 'utf8', windowsHide: true});
  if (proc.error || proc.signal) throw proc.error || Error('Process terminated: ' + proc.signal);
  return proc;
}
function program(args) {
  return windows ? run(exe, args) : run('mono', [exe, ...args]);
}
try {
  const compiler = process.env.CSC || (windows ? (existsSync(framework) ? framework : 'csc') : 'mcs');
  const compiled = run(compiler, ['-checked+', '-optimize+', '-out:' + exe, source]);
  if (compiled.status !== 0) throw Error(compiled.stdout + compiled.stderr);
  const neg = program(['8','8','17','8','500000','8']);
  if (neg.status !== 1 || !/^8 x 8: OPEN  (\d+) nodes\s*$/m.test(neg.stdout) ||
      !neg.stdout.includes('Uncovered hull:')) throw Error('Negative control failed: ' + neg.stdout + neg.stderr);
  console.log(neg.stdout.trim());
  let totalBoxes = 0, totalNodes = 0;
  for (let h=1; h<=39; ++h) {
    const result = program([String(h),String(h),'32','15','3000000']);
    if (result.status !== 0) throw Error(result.stdout + result.stderr);
    const seen = new Set();
    let nodes = 0;
    for (const line of result.stdout.trim().split(/\r?\n/)) {
      const m = /^(\d+) x (\d+): PASS  (\d+) nodes$/.exec(line);
      if (!m) throw Error('Unexpected certificate result: ' + line);
      const w = Number(m[1]);
      if (Number(m[2]) !== h || w < 1 || w > h || seen.has(w)) throw Error('Invalid box: ' + line);
      seen.add(w); nodes += Number(m[3]);
    }
    if (seen.size !== h) throw Error('Missing box at height ' + h);
    totalBoxes += seen.size; totalNodes += nodes;
    console.log('h=' + h + ' boxes=' + seen.size + ' nodes=' + nodes);
  }
  if (totalBoxes !== 780) throw Error('Incomplete certificate');
  console.log('PASS ' + totalBoxes + ' boxes, ' + totalNodes + ' nodes');
} finally {
  rmSync(scratch, {force:true, recursive:true});
}
