# Are there infinitely many pairs of consecutive happy primes six apart whose first iterates are prime?

## Original statement

Let $S(n)$ be the sum of the squares of the decimal digits of $n$. Call $n$ happy if some iterate of $S$ reaches $1$. Consider consecutive primes $p$ and $p+6$ such that both are happy and $S(p)$ and $S(p+6)$ are both prime.

Are there infinitely many such pairs? Equivalently, can their smaller members $p$ be arbitrarily large?

For example, $2333\to31\to10\to1$ and $2339\to103\to10\to1$.

## Source or original work

Harry E. Neel proposed the conjecture in A396234. Sean A. Irvine edited its wording. Amiram Eldar noted the shift to the companion list. The Open Math Agents contributors gblacher2 and mradon1337 recorded the two equivalent statements.

## Definitions and assumptions

No prime may lie strictly between the endpoints. The two iteration counts may differ. Only the first images must be prime among the iterates after the starting values.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Consecutive happy primes six apart with prime first iterates

https://raw.githubusercontent.com/oeis/oeisdata/9b59c758280f870fb681f548fc4827e5ee2fc91c/seq/A396/A396234.seq

Paper 6b2bc1f548baa47a9b8b4aec / 3 / root

SHA-256: 70943bd89cf0ebddb6c1a2046bc6c96cb69ec294bb24d9aeacef622fd3ce28c4

Harry E. Neel, OEIS A396234, revision thirty one, lines five through seven, infinitude of the smaller members of the specified pairs.

%N A396234 Smaller term of pairs of consecutive primes of the form p, p+6 where both primes eventually reach a value of 1 under iteration of the sums of the squares of their digits and the first iteration of both terms are also prime.
%C A396234 Equivalently, consecutive happy sexy primes where both primes produce a second prime.
%C A396234 Conjecture: this sequence has an infinite number of terms.
