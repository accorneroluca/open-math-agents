"""Verify the five-vertex example using rational and integer arithmetic only."""

import heapq
from fractions import Fraction as F
from math import isqrt


LARGE, SMALL = F(3, 5), F(1, 20)
PARAMETERS = ((LARGE, SMALL, SMALL, LARGE), (SMALL, LARGE, LARGE, SMALL))
SPLITS = 8
UNIT = 10**6
TARGET = 990000  # 99/100, in millionths


def multiply(a, b):
    return a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0]


def angle_list(parameters):
    rotations = []
    product = (1, 0)
    for t in parameters:
        rotation = ((1-t*t)/(1+t*t), 2*t/(1+t*t))
        rotations.append(rotation)
        product = multiply(product, rotation)
        assert product[1] > 0
    rotations.append((-product[0], product[1]))  # pi minus the first four
    assert all(c > 0 and s > 0 for c, s in rotations)
    return rotations


def fan(first, second):
    points = []
    ray = (1, 0)
    for a, b in zip(first, second):
        radius = b[1] / multiply(a, b)[1]
        vector = multiply(ray, a)
        points.append((radius * vector[0], radius * vector[1]))
        ray = multiply(ray, multiply(a, a))
    assert ray == (1, 0)
    # Every other vertex and the origin must be strictly left of each edge.
    for i, point in enumerate(points):
        neighbor = points[(i+1) % 5]
        x, y = neighbor[0]-point[0], neighbor[1]-point[1]
        for w in [(0, 0)] + [z for z in points if z not in (point, neighbor)]:
            assert x*(w[1]-point[1])-y*(w[0]-point[0]) > 0
    return points


def norm_square(a, b):
    return (a[0]-b[0])**2 + (a[1]-b[1])**2


def upper_length(a, b):
    squared = norm_square(a,b) * UNIT**2
    return isqrt(squared.numerator // squared.denominator) + 1


def midpoint(a, b):
    return (F(a[0]+b[0],2), F(a[1]+b[1],2))


def build_equator(p):
    equator = []
    for i, a in enumerate(p):
        b = p[(i+1)%5]
        for j in range(SPLITS):
            equator.append(tuple(((SPLITS-j)*a[k]+j*b[k])/SPLITS for k in (0, 1)))
    return equator


def distances(weights, source):
    d = [10*UNIT] * len(weights)
    d[source] = 0
    heap = [(0, source)]
    while heap:
        length, i = heapq.heappop(heap)
        if length == d[i]:
            for j, w in enumerate(weights[i]):
                path = length + w
                if path < d[j]:
                    d[j] = path
                    heapq.heappush(heap, (path, j))
    return d


def cover(triangle, disks, depth=0):
    for center, radius2 in disks:
        if all(norm_square(center, p) < radius2 for p in triangle):
            return (1, depth)
    if depth == 10:
        raise ValueError(f'not certified at {triangle}')
    x, y, z = triangle
    a, b, c = midpoint(x,y), midpoint(y,z), midpoint(z,x)
    leaves = [cover(t, disks, depth+1) for t in ((x,a,c), (a,y,b), (b,z,c), (a,b,c))]
    return sum(k for k,_ in leaves), max(h for _,h in leaves)


def verify():
    a, b = [angle_list(p) for p in PARAMETERS]
    polys = [fan(a, b), fan(b, a)]
    for i in range(5):
        assert norm_square(polys[0][i],polys[0][(i+1)%5]) == norm_square(polys[1][i],polys[1][(i+1)%5])
    equators = [build_equator(p) for p in polys]
    weights = [[min(upper_length(eq[i],eq[j]) for eq in equators)
                for j in range(5*SPLITS)] for i in range(5*SPLITS)]
    for i in range(5):
        d = distances(weights, i*SPLITS)
        results = []
        for p,eq in zip(polys,equators):
            disks = [(v, F(TARGET-len_path, UNIT)**2) for v,len_path in zip(eq,d)
                     if len_path < TARGET]
            for j in range(5):
                results.append(cover(((0,0),p[j],p[(j+1)%5]),disks))
        print(f'vertex {i+1}: {sum(k for k,_ in results)} cells, maximum depth {max(h for _,h in results)}')


if __name__ == '__main__':
    verify()
