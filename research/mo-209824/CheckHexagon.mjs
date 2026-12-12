// node CheckHexagon.mjs
// Exact certificate for F of area 30 with minimum lattice enclosure area 64.
const F = [[6, 1], [0, 8], [1, 8], [8, 7], [8, 6], [7, 0]];
const cross = ([x, y], [a, b]) => x * b - y * a;
const twiceArea = Math.abs(F.reduce((total, p, i) =>
  total + cross(p, F[(i + 1) % F.length]), 0));
if (twiceArea !== 60) throw Error('polygon area');
if (!F.every(p => p.every(x => 0 <= x && x <= 8))) throw Error('square witness');

// For any side z of a parallelogram of area N, cross(z,p) ranges over an
// interval of length N. Apply this to the triangle (0,8), (8,7), (7,0).
const sides = [];
for (let x = -16; x <= 16; ++x) {
  for (let y = 0; y <= 9; ++y) {
    if (y === 0 && x <= 0) continue;
    const u = [x, y];
    const values = F.map(p => cross(u, p));
    const lo = Math.min(...values), hi = Math.max(...values);
    if (hi - lo <= 63) sides.push({u, lo, hi});
  }
}
const pairCounts = Array(64).fill(0);
const originCounts = Array(64).fill(0);
for (let i = 0; i < sides.length; ++i) {
  for (let j = 0; j < i; ++j) {
    let U = sides[i], V = sides[j];
    if (cross(U.u, V.u) < 0) [U, V] = [V, U];
    const n = cross(U.u, V.u);
    if (n < 57 || n > 63 || U.hi - U.lo > n || V.hi - V.lo > n) continue;
    ++pairCounts[n];
    for (let b = U.hi - n; b <= U.lo; ++b) {
      for (let c = -V.lo - n; c <= -V.hi; ++c) {
        const x = c * U.u[0] + b * V.u[0], y = c * U.u[1] + b * V.u[1];
        if (x % n === 0 && y % n === 0) ++originCounts[n];
      }
    }
  }
}
const pairs = pairCounts.slice(57), origins = originCounts.slice(57);
if (String(pairs) !== '0,3,3,3,3,3,3' || origins.some(n => n !== 0))
  throw Error('certificate failed');
console.log({twiceArea, sides: sides.length, areas: [57,58,59,60,61,62,63], pairs, origins,
  minimum: 64, ratio: '32/15'});
