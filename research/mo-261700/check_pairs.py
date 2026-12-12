"""Independent direct-sampling check of the two-disk invisible-pair formula."""

from math import cos, dist, pi, sin, sqrt
from random import Random


def random_point(rng, center, radius):
    while True:
        x, y = 2*rng.random()-1, 2*rng.random()-1
        if x*x+y*y <= 1:
            return center+radius*x, radius*y


def check(r1, r2, angle, samples=250_000):
    d = sqrt(r1*r1+r2*r2-2*r1*r2*cos(angle))
    chord_x = (d*d+r1*r1-r2*r2)/(2*d)
    chord_height_sq = r1*r1-chord_x*chord_x
    expected = (2*angle**2+angle*sin(2*angle)-4*sin(angle)**2)/(2*pi*pi)
    rng = Random(260261700)
    hits = 0
    for _ in range(samples):
        x = random_point(rng, 0, r1)
        y = random_point(rng, d, r2)
        if dist(x,(d,0)) <= r2 or dist(y,(0,0)) <= r1:
            continue
        # Exclusive points lie on opposite sides of the common chord line.
        alpha = (chord_x-x[0])/(y[0]-x[0])
        assert 0 < alpha < 1
        crossing_height = x[1]+alpha*(y[1]-x[1])
        hits += crossing_height**2 > chord_height_sq
    observed = hits/samples
    assert abs(observed-expected) <= 6*sqrt(expected*(1-expected)/samples)+3/samples
    print(f"radii {r1:g}, {r2:g}; angle {angle:.5f}; observed {observed:.5f}; formula {expected:.5f}")


if __name__ == "__main__":
    for r1, r2 in [(1, 1), (2, 1), (1, 5)]:
        for angle in [pi/3, pi/2, 5*pi/6, 0.99*pi]:
            check(r1, r2, angle)
