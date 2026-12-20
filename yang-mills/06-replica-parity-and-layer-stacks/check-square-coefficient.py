"""Exact auxiliary check of the four-edge coefficient in LayerStack.md.

Q8's two-dimensional complex representation is irreducible, so its Schur
second moment agrees with SU(2) Haar for this particular integral: each
vertical link occurs once and once inversely.  This test is a check at one
pair of explicit holonomies, not a proof of the general cluster expansion.
"""
from fractions import Fraction
from itertools import product


def multiply(u, v):
    a, b, c, d = u
    e, f, g, h = v
    return (a*e-b*f-c*g-d*h, a*f+b*e+c*h-d*g,
            a*g-b*h+c*e+d*f, a*h+b*g-c*f+d*e)


def conjugate(u):
    return (u[0], -u[1], -u[2], -u[3])


one = (1, 0, 0, 0)
quaternions = [tuple(sign if i == j else 0 for i in range(4))
               for j in range(4) for sign in (-1, 1)]
# The first A and B numerators have denominators 5 and 13, respectively.
A = [(3, 4, 0, 0), one, one, one]
B = [(-5, 0, 12, 0), one, one, one]
total = 0
for x in product(quaternions, repeat=4):
    term = 1
    for j in range(4):
        u = multiply(A[j], x[(j+1) % 4])
        term *= multiply(multiply(u, conjugate(B[j])), conjugate(x[j]))[0]
    total += term

computed = Fraction(total, 5 * 13 * 8**4)
expected = Fraction(3, 5) * Fraction(-5, 13) / 64
assert computed == expected
print(f"4096 exact assignments: {computed} (expected {expected})")
