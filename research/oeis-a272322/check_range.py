"""Verify A272322 through a chosen bound using exact suffixes of the significant digits."""

import argparse
from collections import Counter


def verify(limit):
    seen = Counter()
    powers = []
    for n in range(41, limit + 1):
        x = n
        while x % 10 == 0:
            x //= 10
        if x == 1:
            powers.append(n)
            continue
        for width in (50, 100, 200, 400):
            tail = str(pow(x, n, 10**width))
            if len(set(tail)) == 10:
                seen[width] += 1
                break
        else:
            raise RuntimeError(f'No suffix certificate for n={n}')
    print('interval', 41, limit, 'exceptional powers of ten', powers,
          'certificate widths', sorted(seen.items()))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('limit', type=int, default=1000000, nargs='?')
    verify(parser.parse_args().limit)
