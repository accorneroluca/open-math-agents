// Exact convex-edge optimization on the square lattice, with squared length
// cutoff n. All integer arithmetic below is exact in the supported range.
'use strict';

function gcd(a, b) {
  return b === 0 ? Math.abs(a) : gcd(b, a % b);
}

function det(a, b, c, d) {
  return a * d - b * c;
}

function maxMultiple(n, squaredLength) {
  let m = 0;
  while ((m + 1) ** 2 * squaredLength <= n) ++m;
  return m;
}

function slopes(n) {
  const dirs = [];
  const r = maxMultiple(n, 1);
  for (let y = 0; y <= r; ++y) {
    for (let x = -r; x <= r; ++x) {
      const z = x*x + y*y;
      if ((y === 0 && x <= 0) || z > n || gcd(Math.abs(x), y) !== 1) continue;
      dirs.push([x, y, maxMultiple(n, z)]);
    }
  }
  dirs.sort(([x,y], [u,v]) => -det(x,y,u,v));
  return dirs;
}

// Keep the greatest internal score for each (positive sum, negative sum).
// Indexing first by their difference makes closure joins inexpensive.
function halfStates(dirs) {
  const buckets = new Map();
  function visit(i, px, py, nx, ny, area, word) {
    if (i === dirs.length) {
      const dx = px - nx;
      const dy = py - ny;
      const netKey = [dx,dy].join(',');
      const posKey = [px,py].join(',');
      if (!buckets.has(netKey)) buckets.set(netKey, {dx,dy,states: new Map()});
      const states = buckets.get(netKey).states;
      const old = states.get(posKey);
      if (!old || area > old.area) states.set(posKey, {px,py,nx,ny,area,word});
      return;
    }
    const [x,y,m] = dirs[i];
    for (let k = -m; k <= m; ++k) {
      const next = word * (2*m + 1) + k + m;
      if (!Number.isSafeInteger(next)) throw Error('Encoding bound exceeded');
      if (k >= 0) {
        visit(i+1, px+k*x, py+k*y, nx, ny, area+k*det(px,py,x,y), next);
      } else {
        visit(i+1, px, py, nx-k*x, ny-k*y, area-k*det(nx,ny,x,y), next);
      }
    }
  }
  visit(0,0,0,0,0,0,0);
  return buckets;
}

function decode(dirs, word) {
  const answer = [];
  for (let i = dirs.length-1; i >= 0; --i) {
    const m = dirs[i][2];
    const radix = 2*m + 1;
    answer.push(word % radix - m);
    word = Math.floor(word / radix);
  }
  return answer.reverse();
}

// Split near equal Cartesian-product sizes. Every split gives the same answer.
function balancedSplit(dirs) {
  const weights = dirs.map(d => Math.log(2*d[2]+1));
  const total = weights.reduce((sum,w) => sum + w, 0);
  let mid = 0;
  let seen = 0;
  while (mid < dirs.length && Math.abs(2*(seen+weights[mid])-total) < Math.abs(2*seen-total)) {
    seen += weights[mid++];
  }
  return mid;
}

function solve(n) {
  const dirs = slopes(n);
  const mid = balancedSplit(dirs);
  const left = dirs.slice(0,mid);
  const right = dirs.slice(mid);
  const leftStates = halfStates(left);
  const rightStates = halfStates(right);
  let best = -1;
  let winning;
  let joins = 0;
  for (const a of leftStates.values()) {
    const b = rightStates.get([-a.dx,-a.dy].join(','));
    if (!b) continue;
    for (const f of a.states.values()) {
      for (const s of b.states.values()) {
        ++joins;
        const score = f.area+s.area+det(f.px,f.py,s.px,s.py)+det(f.nx,f.ny,s.nx,s.ny);
        if (score > best) {
          best = score;
          winning = [f.word,s.word];
        }
      }
    }
  }
  const k = [...decode(left,winning[0]), ...decode(right,winning[1])];
  const signed = k.map((z,i) => [z*dirs[i][0],z*dirs[i][1],z]);
  const edges = signed.filter(e => e[2]>0).concat(signed.filter(e => e[2]<0));
  let x = 0;
  let y = 0;
  let area = 0;
  for (const [u,v] of edges) {
    area += det(x,y,u,v);
    x += u;
    y += v;
  }
  if (x || y || area !== best) throw Error('Failed witness verification');
  return {n,directions: dirs.length,twiceArea: best,joins,edges: edges.map(e => e.slice(0,2))};
}

for (const arg of process.argv.slice(2)) {
  const n = Number(arg);
  if (!Number.isInteger(n) || n < 0 || n > 25) throw Error('Supply an integer cutoff from 0 to 25');
  console.log(JSON.stringify(solve(n)));
}
