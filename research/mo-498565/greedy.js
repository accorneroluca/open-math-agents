// Exact enumeration of Stanley's greedy Latin-row extension process.
// Run with Node.js, e.g. node greedy.js 8; optional final argument min or max.
'use strict';
const n = Number(process.argv[2]);
if (!Number.isInteger(n) || n < 2 || n > 12) throw Error('Supported orders are 2 through 12');
if (process.argv[3] && !['min','max'].includes(process.argv[3])) throw Error('Choose min or max');
const all = (1 << n) - 1;
const counts = new Int32Array(1 << n);
const pops = new Uint8Array(1 << n);
for (let x = 1; x <= all; ++x) pops[x] = 1 + pops[x & (x - 1)];

function permanent(rows) {
  // Every entry is at most 12!, which fits into a signed 32-bit integer.
  counts.fill(0); counts[0] = 1;
  for (let mask = 0; mask < all; ++mask) {
    if (counts[mask] === 0) continue;
    let allow = rows[pops[mask]] & ~mask;
    while (allow) {
      const b = allow & -allow;
      counts[mask | b] += counts[mask];
      allow ^= b;
    }
  }
  return counts[all];
}

function eachChild(rows, f) {
  const child = rows.slice();
  function visit(i, used) {
    if (i === n) { f(child); return; }
    let avail = rows[i] & ~used;
    while (avail) {
      const b = avail & -avail; avail ^= b;
      child[i] = rows[i] ^ b;
      visit(i + 1, used | b);
    }
  }
  visit(0, 0);
}

// Canonical form modulo separate permutations of the two parts.
// At each level columns having the same already chosen entries may be
// permuted freely. For each candidate next row put its zeros first within
// each tied block, keep the lexically least possible row, then recurse on ties.
function canon(original) {
  const degree = pops[original[0]];
  const complement = degree > n/2;
  const rows = complement ? original.map(x => all ^ x) : original.slice();
  const d = pops[rows[0]];
  if (d <= 1) return Array.from({length:n}, (_,i) => (d ? 1 << i : 0) ^ (complement ? all : 0));
  if (d === 2) {
    const sizes = [];
    let remaining = all;
    while (remaining) {
      let columns = remaining & -remaining, old;
      do {
        old = columns;
        for (const row of rows) if (columns & row) columns |= row;
      } while (old !== columns);
      sizes.push(pops[columns]); remaining &= ~columns;
    }
    sizes.sort((a,b) => a-b);
    const ans = []; let start = 0;
    for (const size of sizes) {
      for (let i=0; i<size; ++i) ans.push((1 << (start+i)) | (1 << (start+(i+1)%size)));
      start += size;
    }
    return complement ? ans.map(x=>all^x) : ans;
  }
  function rec(available, blocks) {
    if (available === 0) return [];
    let least = all + 1, candidates = [];
    const handled = new Set();
    for (let i=0; i<n; ++i) {
      if (!(available & (1<<i)) || handled.has(rows[i])) continue;
      handled.add(rows[i]);
      let value = 0;
      for (const block of blocks) {
        const ones = pops[block & rows[i]];
        value = (value << pops[block]) | ((1<<ones)-1);
      }
      if (value < least) { least = value; candidates = []; }
      if (value === least) candidates.push(i);
    }
    let best;
    for (const i of candidates) {
      const next = [];
      for (const b of blocks) {
        if (b & ~rows[i]) next.push(b & ~rows[i]);
        if (b & rows[i]) next.push(b & rows[i]);
      }
      const tail = rec(available ^ (1<<i), next);
      if (best === undefined || lexLess(tail,best)) best = tail;
    }
    return [least, ...best];
  }
  const form = rec(all, [all]);
  return complement ? form.map(x=>all^x) : form;
}

function lexLess(a,b) {
  for (let j=0; j<a.length; ++j) if (a[j] !== b[j]) return a[j] < b[j];
  return false;
}
function facts(i) { let r=1n; while(i) r*=BigInt(i--); return r; }
function secondChoices() {
  const choices = [];
  function next(rest,min,parts) {
    if (!rest) {
      const rows = [];
      let k=0, denominator=1n; const seen=new Map();
      for (const length of parts) {
        const m = (seen.get(length) || 0) + 1; seen.set(length,m);
        denominator *= BigInt(length*m);
        for (let i=0; i<length; ++i)
          rows.push(all ^ (1<<(k+i)) ^ (1<<(k+(i+1)%length)));
        k+=length;
      }
      choices.push({rows, p:permanent(rows), ways:facts(n)/denominator, cycle:parts.slice()});
    }
    for (let j=min; j<=rest; ++j) next(rest-j,j,parts.concat(j));
  }
  next(n,2,[]);
  return choices;
}
function record(map,rows,w) {
  const key = rows.join(',');
  if (!map.has(key)) map.set(key,{rows,ways:0n});
  map.get(key).ways += w;
}
function run(mode) {
  const choose = mode==='min' ? Math.min : Math.max;
  const initial = secondChoices(), p2=choose(...initial.map(z=>z.p));
  let states = new Map();
  for (const z of initial) if (z.p===p2) record(states,canon(z.rows),z.ways);
  const summary=[];
  const start = Array.from({length:n},(_,i)=>all^(1<<i));
  summary.push({rows:1,classes:1,counts:[permanent(start)],prefixes:"1"});
  const transitions=[];
  for (let k=2; k<=n; ++k) {
    const values=[...new Set([...states.values()].map(s=>permanent(s.rows)))].sort((a,b)=>a-b);
    const ways=[...states.values()].reduce((acc,s)=>acc+s.ways,0n);
    summary.push({rows:k,classes:states.size,counts:values,prefixes:ways.toString()});
    if(k===n) break;
    const next = new Map();
    for (const parent of states.values()) {
      let best = mode==='min' ? Infinity : -Infinity;
      const ties=[];
      eachChild(parent.rows,child=>{
        const p=permanent(child);
        if (choose(p,best)!==best) { best=p; ties.length=0; }
        if (p===best) ties.push(child.slice());
      });
      const edges=new Map();
      for (const child of ties) record(edges,canon(child),1n);
      for (const s of edges.values()) {
        record(next,s.rows,parent.ways*s.ways);
        transitions.push({rows:k,parent:parent.rows,child:s.rows,count:s.ways.toString()});
      }
    }
    states=next;
  }
  return {order:n,mode,second:initial.filter(z=>z.p===p2).map(z=>z.cycle),summary,transitions};
}
for(const mode of (process.argv[3]?[process.argv[3]]:['min','max']))
  console.log(JSON.stringify(run(mode)));
