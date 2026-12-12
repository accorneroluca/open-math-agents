// Count two-step drawdowns after first visits to prime-count record levels.
// Laishram's R_n < p_(3n) certifies when the sieve has seen every such drop.
const limit = 600_000_000;
const levels = 10_000_000;
const oddComposites = new Uint8Array(Math.ceil((limit + 1) / 16));

function isPrime(n) {
  if (n % 2 === 0) return n === 2;
  return n > 1 && (oddComposites[n >>> 4] & (1 << ((n >>> 1) & 7))) === 0;
}

for (let p = 3; p * p <= limit; p += 2) {
  if (isPrime(p)) {
    for (let multiple = p * p; multiple <= limit; multiple += 2 * p) {
      oddComposites[multiple >>> 4] |= 1 << ((multiple >>> 1) & 7);
    }
  }
}

const nonzero = new Uint8Array(levels + 1);
let height = 1; // The up-step at 2.
let record = 1;
let primeCount = 1;
for (let half = 1; 2 * half <= limit; half++) {
  if (isPrime(half)) {
    if (height <= levels && record > height) nonzero[height] = 1;
    height--;
  }
  if (2 * half + 1 <= limit && isPrime(2 * half + 1)) {
    primeCount++;
    height++;
    if (height > record) record = height;
  }
}
if (primeCount < 3 * levels || record <= levels) {
  throw new Error("The chosen cutoff does not certify every requested level.");
}
const checkpoints = new Set([1000, 10000, 16385, 100000, 1000000, levels]);
let count = 0;
for (let n = 1; n <= levels; n++) {
  count += nonzero[n];
  if (checkpoints.has(n)) console.log(n, count);
}
console.log("Primes through cutoff", primeCount);
