"""Replay the parity congruences and finite Fox–Milnor test from CET E02a."""
from math import isqrt
from sympy import Matrix, eye

a = Matrix([[2, -1, 0], [1, 0, 0], [0, 0, 1]])
b = Matrix([[1, 0, 0], [0, 2, -1], [0, 1, 0]])
centre = (a * b) ** 3
lap = b * a**2 * b
assert a**2 * lap == centre and centre**2 == eye(3)
assert a * centre == centre * a and (a - eye(3))**2 == Matrix.zeros(3)
assert lap**2 == eye(3) - 4 * (a - eye(3))

parameters = set()
for parity, order in ((0, 240), (1, 232)):
    parameters.add(parity)
    for j in range(1, order // 4 + 1):
        if order % (4 * j) == 0:
            parameters.update((parity - 2 * j, parity + 2 * j))

for slope in (-710, -1468, 1468, -3646):
    survivors = sorted(k for k in parameters
                       if isqrt(abs(1089 + slope * k))**2 == abs(1089 + slope * k))
    print(slope, survivors)
    assert survivors == [0]
