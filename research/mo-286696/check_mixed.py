"""Reproduce the exact Lyapunov value and the certificate constants using rationals."""

from fractions import Fraction as Q


def solve(matrix, target):
    rows = [[Q(x) for x in row] + [Q(y)] for row, y in zip(matrix, target)]
    for i in range(len(rows)):
        pivot = next(j for j in range(i, len(rows)) if rows[j][i])
        rows[i], rows[pivot] = rows[pivot], rows[i]
        scale = rows[i][i]
        rows[i] = [x / scale for x in rows[i]]
        for j in range(len(rows)):
            if j != i:
                ratio = rows[j][i]
                rows[j] = [x - ratio * y for x, y in zip(rows[j], rows[i])]
    return [row[-1] for row in rows]


def lyapunov_value(matrix, covariance):
    n = len(matrix)
    pairs = [(i, j) for i in range(n) for j in range(n)]
    coefficients = [
        [
            (matrix[i][k] if j == l else 0) + (matrix[j][l] if i == k else 0)
            for k, l in pairs
        ]
        for i, j in pairs
    ]
    solution = solve(coefficients, [-covariance[i][j] for i, j in pairs])
    return sum(x * covariance[j][i] for x, (i, j) in zip(solution, pairs))


def check_frequency(omega):
    matrix = [
        [-1, -omega, 4, 0],
        [omega, -1, 0, 4],
        [0, 0, -1, -omega],
        [0, 0, omega, -1],
    ]
    optimizer = [[Q(i % 2 == j % 2, 4) for j in range(4)] for i in range(4)]
    pure = [[Q(i % 2 == 0 and j % 2 == 0, 2) for j in range(4)] for i in range(4)]
    d = 4 * (1 + omega**2)
    real_inverse = Q(2, d)
    imag_inverse = Q(2 * omega, d)
    real_square = real_inverse**2 - imag_inverse**2
    real_cube = real_inverse**3 - 3 * real_inverse * imag_inverse**2
    alpha = (real_inverse + 4 * real_square + 8 * real_cube) / 2
    assert lyapunov_value(matrix, optimizer) == Q(5, 4)
    assert lyapunov_value(matrix, pure) == Q(5, 4) + alpha
    assert alpha <= -Q(3, 4 * d)
    assert Q(110, d) < 1
    return alpha


if __name__ == "__main__":
    for omega in [-10, -6, 6, 10, 100]:
        print(f"omega={omega}: exact optimum witness 5/4, alpha={check_frequency(omega)}")
    assert Q(20244, 40804) < Q(497, 1000)
    assert Q(3, 4) + Q(497, 1000) + Q(1, 400) + Q(1, 2000) == Q(5, 4)
    assert Q(1, 2) - Q(20244, 40804) - Q(1, 404) - Q(1, 2000) > Q(1, 1250)
    assert Q(1, 1250) > Q(19, 100000)
