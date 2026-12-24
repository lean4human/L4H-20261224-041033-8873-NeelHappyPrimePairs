from math import isqrt


def prime(n):
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    return all(n % d != 0 for d in range(3, isqrt(n) + 1, 2))


def digit_step(n):
    return sum(int(digit) ** 2 for digit in str(n))


def verify(a, b):
    p = 2 * 10**a + 3 * 10**b + 33
    q = p + 6
    assert [digit_step(p), digit_step(q)] == [31, 103]
    assert prime(31) and prime(103)
    assert digit_step(31) == digit_step(103) == 10
    assert digit_step(10) == 1
    divisors = (2, 5, 2, 3, 2)
    assert all(divisor < p + offset and (p + offset) % divisor == 0
               for offset, divisor in enumerate(divisors, start=1))
    if prime(p) and prime(q):
        print(f"a={a}, b={b}: ({p}, {q})")


for a in range(3, 11):
    for b in range(2, a):
        verify(a, b)
