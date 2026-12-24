import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Logic.Function.Iterate

def neelStep (n : ℕ) : ℕ := ((Nat.digits 10 n).map (fun x => x ^ 2)).sum

def neelHappy (n : ℕ) : Prop := ∃ k : ℕ, neelStep^[k] n = 1

def neelPair (p : ℕ) : Prop :=
  p.Prime ∧ (p + 6).Prime ∧ (∀ t : ℕ, p < t → t < p + 6 → ¬ t.Prime) ∧
  neelHappy p ∧ neelHappy (p + 6) ∧ (neelStep p).Prime ∧ (neelStep (p + 6)).Prime

def wishpool_target_prop : Prop :=
  ∀ B : ℕ, ∃ p : ℕ, B < p ∧ neelPair p
