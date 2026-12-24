# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are there infinitely many pairs of consecutive happy primes six apart whose first iterates are prime?

## Original statement

    Let $S(n)$ be the sum of the squares of the decimal digits of $n$. Call $n$ happy if some iterate of $S$ reaches $1$. Consider consecutive primes $p$ and $p+6$ such that both are happy and $S(p)$ and $S(p+6)$ are both prime.
    
    Are there infinitely many such pairs? Equivalently, can their smaller members $p$ be arbitrarily large?
    
    For example, $2333\to31\to10\to1$ and $2339\to103\to10\to1$.

## Source or original work

    Harry E. Neel proposed the conjecture in A396234. Sean A. Irvine edited its wording. Amiram Eldar noted the shift to the companion list. The Open Math Agents contributors gblacher2 and mradon1337 recorded the two equivalent statements.

## Definitions and assumptions

    No prime may lie strictly between the endpoints. The two iteration counts may differ. Only the first images must be prime among the iterates after the starting values.
