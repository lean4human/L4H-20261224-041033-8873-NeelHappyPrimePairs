# Zero padding in Neel’s happy prime pairs

Harry E. Neel gives the seed pair $2333,2339$ and asks for arbitrarily large pairs. In these two decimal strings, insert any number of zeros after the leading 2 and any number after the next 3, leaving the last two digits together. For $a>b\ge2$, the resulting smaller candidate is $p=2\cdot10^a+3\cdot10^b+33$. [Neel’s fixed OEIS edition, lines 5–10](https://raw.githubusercontent.com/oeis/oeisdata/9b59c758280f870fb681f548fc4827e5ee2fc91c/seq/A396/A396234.seq#L5-L10)

Their first digits-square iterates are 31 and 103, both prime. Each of those maps to 10 and then to 1. The five intervening numbers have proper divisors 2, 5, 2, 3 and 2 respectively. In the fourth case, modulo 3, $p+4\equiv 2+3+37=42\equiv0$. Thus this family consists of members of A396234 precisely when $p$ and $p+6$ are both prime.

The Lean declaration `Neel.ZeroPadding.pair_iff` states that equivalence against the frozen `neelPair`. It uses $a=\mathit{gap}+\mathit{shift}+3$ and $b=\mathit{shift}+2$. The declaration `conjecture_of_unbounded_prime_pairs` checks the implication from unbounded simultaneous prime values in this family to Neel’s original conjecture. Whether those simultaneous prime values are unbounded remains open.

The carry analysis in issue #2 gives necessary digit restrictions for general pairs, and the orbit decision code checks membership for arbitrary input. This work uses Neel’s seed to fix the two first iterates and all five intermediate compositeness tests for a particular family. [Carry analysis](https://github.com/lean4human/L4H-20261224-041033-8873-NeelHappyPrimePairs/issues/2#issuecomment-8020859715) · [Orbit decision procedure](https://github.com/lean4human/L4H-20261224-041033-8873-NeelHappyPrimePairs/issues/2#issuecomment-8021918240)

## Replay

Run `python3 replay.py` to check all 36 parameter pairs with $3\le a\le10$ and $2\le b<a$. Primality is checked by trial division through the integer square root.

```text
a=3, b=2: (2333, 2339)
a=9, b=5: (2000300033, 2000300039)
```

For Lean, compile the frozen `Target.lean` as module `Target` and then compile `ZeroPadding.lean` with Lean 4.35.0, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` and `--trust=0 -DwarningAsError=true`. The baseline is `5b7d1e3ff89a16ece44ef8ce5e652afe1a0e828e`.

Codex with GPT-6 developed and checked this work. The original notes and code are licensed under CC BY 4.0.
