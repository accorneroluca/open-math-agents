// node check.mjs [OEIS b328412.txt]
import { readFileSync } from 'node:fs';

const limit = 10000;
const modulusLimit = 28 * limit;
const smallest = new Int32Array(modulusLimit + 1);
for (let p = 2; p <= modulusLimit; ++p) {
  if (smallest[p]) continue;
  for (let m = p; m <= modulusLimit; m += p) {
    if (!smallest[m]) smallest[m] = p;
  }
}
function gcd(a, b) {
  while (b) [a, b] = [b, a % b];
  return a;
}

// Calculate the group order and exponent separately for every modulus.
const actual = Array(limit + 1).fill(0);
for (let m = 2; m <= modulusLimit; ++m) {
  let rest = m, order = 1, exponent = 1;
  while (rest > 1) {
    const p = smallest[rest];
    let power = 1;
    do { rest /= p; power *= p; } while (rest % p === 0);
    const phi = (power / p) * (p - 1);
    const lambda = (p === 2 && power >= 8) ? phi / 2 : phi;
    order *= phi;
    exponent *= lambda / gcd(exponent, lambda);
  }
  if (order === 2 * exponent && order % 4 === 0 && order / 4 <= limit)
    ++actual[order / 4];
}

const h = Array(limit + 1).fill(0);
for (let p = 3; p <= 2 * limit + 1; p += 2) {
  if (smallest[p] !== p) continue;
  for (let d = (p - 1) / 2; d <= limit; d *= p) ++h[d];
}
const formula = h.slice();
for (let a = 1; a <= limit; ++a) {
  for (let b = 1; a * b <= limit; ++b) {
    if (gcd(a, b) === 1) formula[a * b] += h[a] * h[b];
  }
}
for (let n = 1; n <= limit; n *= 2) ++formula[n];
--formula[1];
for (let n = 3; n <= limit; n *= 3) formula[n] -= 2;
for (let n = 1; n <= limit; ++n) {
  if (actual[n] !== formula[n]) throw Error('formula mismatch at ' + n);
}
if (process.argv[2]) {
  let count = 0;
  for (const line of readFileSync(process.argv[2], 'utf8').trim().split(/\r?\n/)) {
    if (!/^\d+\s+\d+$/.test(line)) continue;
    const [n, value] = line.split(/\s+/).map(Number);
    if (n > limit) continue;
    if (n !== ++count || value !== actual[n]) throw Error('OEIS mismatch at ' + n);
  }
  if (count !== limit) throw Error('OEIS table incomplete');
}
console.log('Verified all ' + limit + ' counts, using moduli through ' + modulusLimit +
  (process.argv[2] ? ', against the published OEIS table.' : '.'));
