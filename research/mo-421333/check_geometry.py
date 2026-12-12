"""Numerical separating-axis check of the construction on finite windows."""

import math


def add(a, b):
    return (a[0] + b[0], a[1] + b[1])


def sub(a, b):
    return (a[0] - b[0], a[1] - b[1])


def mul(c, a):
    return (c * a[0], c * a[1])


def dot(a, b):
    return a[0] * b[0] + a[1] * b[1]


def det(a, b):
    return a[0] * b[1] - a[1] * b[0]


def rot(angle, a):
    c, s = math.cos(angle), math.sin(angle)
    return (c * a[0] - s * a[1], s * a[0] + c * a[1])


def shifted(tile, z):
    return [add(z, point) for point in tile]


def axes(tile):
    for i, a in enumerate(tile):
        x, y = sub(tile[(i + 1) % 3], a)
        length = math.hypot(x, y)
        yield (-y / length, x / length)


def separating_gap(a, b):
    # Positive for disjoint closed triangles, zero at a boundary contact.
    best = -math.inf
    for n in list(axes(a)) + list(axes(b)):
        pa, pb = [dot(v, n) for v in a], [dot(v, n) for v in b]
        best = max(best, min(pa) - max(pb), min(pb) - max(pa))
    return best


def check_shape(p, height):
    u, v, zero = (1, 0), (p, height), (0, 0)
    assert math.hypot(*v) <= 1 + 1e-14 and math.hypot(p - 1, height) <= 1 + 1e-14
    levels = range(-16, 17)
    rows = {}
    lower = {}
    for i in levels:
        angle = min(0.002, height * 0.002) * math.exp(-abs(i) / 10000)
        alpha, beta = (1 - p) * angle, p * angle
        up = [zero, rot(-alpha, u), rot(-alpha, v)]
        plus = [zero, rot(beta, u), rot(beta, v)]
        rows[i] = (up, plus)
        lower[i] = mul(1 - math.sin(beta) / math.sin(angle), up[1])

    tiles = {}
    a = zero
    for i in levels:
        up, plus = rows[i]
        tiles[i, 0] = shifted(up, a)
        tiles[i, 1] = shifted([mul(-1, w) for w in plus], add(a, lower[i]))
        if i < max(levels):
            _, neighbor = rows[i + 1]
            col1, col2 = up[2], sub(neighbor[1], neighbor[2])
            rhs = add(sub(up[2], neighbor[2]), sub(neighbor[1], u))
            t = det(rhs, col2) / det(col1, col2)
            k = det(col1, rhs) / det(col1, col2)
            assert 0 < t < 1 and 0 < k < 1
            upper = add(neighbor[2], mul(t, up[2]))
            a = add(a, sub(upper, lower[i + 1]))

    tolerance = 3e-13
    count = contacts = 0
    smallest_other = math.inf
    for i in range(-13, 14):
        for color in (0, 1):
            test = tiles[i, color]
            base_x = test[0][0]
            found = []
            for j in range(i - 3, i + 4):
                for other in (0, 1):
                    target = tiles[j, other]
                    shift0 = round(base_x - target[0][0])
                    for m in range(shift0 - 2, shift0 + 3):
                        if (i, color, 0) == (j, other, m):
                            continue
                        gap = separating_gap(test, shifted(target, (m, 0)))
                        count += 1
                        assert gap > -tolerance, (p, height, i, j, m, gap)
                        if abs(gap) <= tolerance:
                            found.append((j, other, m))
                        else:
                            smallest_other = min(smallest_other, gap)
            if color == 0:
                expected = {(j, 1, m) for j in (i, i + 1) for m in (0, 1)}
            else:
                expected = {(j, 0, m) for j in (i, i - 1) for m in (0, -1)}
            assert set(found) == expected, (i, color, found, expected)
            contacts += len(found)
    return count, contacts, smallest_other


if __name__ == "__main__":
    for shape in [(0.5, math.sqrt(3) / 2), (0.25, 0.65), (0.97, 0.22),
                  (0.4, math.sqrt(0.24)), (0.63, 0.035), (0.016, 0.16)]:
        print(shape, check_shape(*shape))
