"""Two exact tests for positive 2 by 2 matrices."""
from fractions import Fraction as Q
from itertools import product


def mul(a, b):
    return (a[0]*b[0]+a[1]*b[2], a[0]*b[1]+a[1]*b[3],
            a[2]*b[0]+a[3]*b[2], a[2]*b[1]+a[3]*b[3])


def tr(a):
    return a[0] + a[3]


def resolvent(a, t):
    x, y, z, w = a
    det = (x+t)*(w+t)-y*z
    assert det > 0
    return tuple(a/det for a in (w+t, -y, -z, x+t))


def sandwich(c, a):
    return mul(mul(c, a), c)


def positive_pairs():
    # Test both principal minors and the determinant for A and I-A.
    for i, j, h in product(range(5), range(5), range(-2, 3)):
        if h*h <= min(i*j, (4-i)*(4-j)):
            yield (Q(i, 4), Q(h, 4), Q(h, 4), Q(j, 4))


def congruences():
    for x, y, z in product(range(4), range(4), range(-3, 4)):
        if z*z <= x*y:
            yield (x, z, z, y)


def unit_test():
    total = equal = noncommuting = 0
    for a, c in product(positive_pairs(), congruences()):
        b = tuple(x-y for x, y in zip((1, 0, 0, 1), a))
        x, y = sandwich(c, a), sandwich(c, b)
        xy = mul(x, y)
        for t in (Q(1, 7), Q(1), Q(11, 2)):
            lhs = tr(mul(mul(mul(x, x), resolvent(x, t)), b))
            rhs = tr(mul(xy, resolvent(y, t)))
            assert 0 <= lhs <= rhs
            assert (lhs == rhs) == (not any(xy))
            total += 1
            equal += lhs == rhs
            noncommuting += xy != mul(y, x)
    assert 0 < equal < total and noncommuting
    print(f"Resolvent: {total} tests, {equal} equalities, {noncommuting} noncommuting")


def remainder_test():
    total = equal = 0
    for p in range(1, 81):
        for q in range(p+1):
            c = (p, q, q, p)
            x = sandwich(c, (1, 0, 0, 0))
            y = sandwich(c, (0, 0, 0, 1))
            r, d, m = p*p+q*q, 2*p*q, (p+q)**2
            xy = mul(x, y)
            gap = sum((i-j)**2 for i, j in zip(xy, mul(y, x)))
            assert gap == 2*d*d*(r*r-d*d)
            # Multiply the s=1/2 inequality by sqrt(r).
            lhs = r*x[3] + Q(r*gap, 24*m**3)
            rhs = Q(tr(xy), 2)
            assert lhs <= rhs
            assert (lhs == rhs) == (q == 0 or q == p)
            total += 1
            equal += lhs == rhs
    print(f"Rank-one remainder: {total} tests, {equal} equalities")


if __name__ == "__main__":
    unit_test()
    remainder_test()
