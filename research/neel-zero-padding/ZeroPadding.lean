import Mathlib.Data.Nat.Digits.Lemmas
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum.Prime
import Target

namespace Neel.ZeroPadding

def paddedPrefix (gap shift : ℕ) : ℕ := (2 * 10 ^ (gap + 1) + 3) * 10 ^ shift

def lower (gap shift : ℕ) : ℕ := 100 * paddedPrefix gap shift + 33

private theorem zero_sum (k : ℕ) :
    ((List.replicate k (0 : ℕ)).map (fun x => x ^ 2)).sum = 0 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [List.replicate_succ, List.map_cons, List.sum_cons, ih]
    decide

private theorem prefix_digits (gap shift : ℕ) :
    Nat.digits 10 (paddedPrefix gap shift) =
      List.replicate shift 0 ++ [3] ++ List.replicate gap 0 ++ [2] := by
  have shifted := Nat.digits_base_pow_mul (b := 10) (k := shift)
    (m := 2 * 10 ^ (gap + 1) + 3) (by decide) (by positivity)
  have appended := Nat.digits_append_zeroes_append_digits
    (b := 10) (k := gap) (m := 2) (n := 3) (by decide) (by decide)
  have three : Nat.digits 10 3 = [3] := by decide
  have two : Nat.digits 10 2 = [2] := by decide
  rw [three, two, show [3].length = 1 by rfl, Nat.add_comm 1 gap,
    show 3 + 10 ^ (gap + 1) * 2 = 2 * 10 ^ (gap + 1) + 3 by ring] at appended
  unfold paddedPrefix
  rw [Nat.mul_comm, shifted, ← appended]
  simp only [List.append_assoc]

private theorem prefix_step (gap shift : ℕ) : neelStep (paddedPrefix gap shift) = 13 := by
  rw [neelStep, prefix_digits]
  simp only [List.map_append, List.sum_append, zero_sum]
  decide

theorem lower_step (gap shift : ℕ) : neelStep (lower gap shift) = 31 := by
  have digits_eq := Nat.digits_append_digits
    (b := 10) (m := paddedPrefix gap shift) (n := 33) (by decide)
  have len : (Nat.digits 10 33).length = 2 := by decide
  rw [len, show 10 ^ (2 : ℕ) = 100 by decide,
    show 33 + 100 * paddedPrefix gap shift = lower gap shift by unfold lower; ring] at digits_eq
  rw [neelStep, ← digits_eq, List.map_append, List.sum_append]
  change 18 + neelStep (paddedPrefix gap shift) = 31
  rw [prefix_step]

theorem upper_step (gap shift : ℕ) : neelStep (lower gap shift + 6) = 103 := by
  have digits_eq := Nat.digits_append_digits
    (b := 10) (m := paddedPrefix gap shift) (n := 39) (by decide)
  have len : (Nat.digits 10 39).length = 2 := by decide
  rw [len, show 10 ^ (2 : ℕ) = 100 by decide,
    show 39 + 100 * paddedPrefix gap shift = lower gap shift + 6 by unfold lower; ring]
    at digits_eq
  rw [neelStep, ← digits_eq, List.map_append, List.sum_append]
  change 90 + neelStep (paddedPrefix gap shift) = 103
  rw [prefix_step]

private theorem power_mod_three (k : ℕ) : 10 ^ k % 3 = 1 := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [pow_succ, Nat.mul_mod, ih]

private theorem prefix_mod_three (gap shift : ℕ) : paddedPrefix gap shift % 3 = 2 := by
  have leading : (2 * 10 ^ (gap + 1)) % 3 = 2 := by
    calc
      _ = ((2 % 3) * (10 ^ (gap + 1) % 3)) % 3 := Nat.mul_mod _ _ _
      _ = 2 := by rw [power_mod_three]
  have core : (2 * 10 ^ (gap + 1) + 3) % 3 = 2 := by
    calc
      _ = (((2 * 10 ^ (gap + 1)) % 3) + 3 % 3) % 3 := Nat.add_mod _ _ _
      _ = 2 := by rw [leading]
  unfold paddedPrefix
  calc
    _ = (((2 * 10 ^ (gap + 1) + 3) % 3) * (10 ^ shift % 3)) % 3 := Nat.mul_mod _ _ _
    _ = 2 := by rw [core, power_mod_three]

private theorem composite {n d : ℕ} (hd : 2 ≤ d) (hlt : d < n)
    (hm : n % d = 0) : ¬ n.Prime := by
  intro hp
  exact (Nat.ne_of_lt hlt) ((Nat.dvd_prime_two_le hp hd).mp (Nat.dvd_of_mod_eq_zero hm))

theorem intervening_composite (gap shift t : ℕ) (hl : lower gap shift < t)
    (hr : t < lower gap shift + 6) : ¬ t.Prime := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hl.le
  have hj : 1 ≤ j := by omega
  have hj' : j ≤ 5 := by omega
  have h3 := prefix_mod_three gap shift
  interval_cases j <;> unfold lower
  · exact composite (d := 2) (by decide) (by omega) (by omega)
  · exact composite (d := 5) (by decide) (by omega) (by omega)
  · exact composite (d := 2) (by decide) (by omega) (by omega)
  · exact composite (d := 3) (by decide) (by omega) (by omega)
  · exact composite (d := 2) (by decide) (by omega) (by omega)

theorem pair_iff (gap shift : ℕ) : neelPair (lower gap shift) ↔
    (lower gap shift).Prime ∧ (lower gap shift + 6).Prime := by
  constructor
  · exact fun h => ⟨h.1, h.2.1⟩
  · rintro ⟨hp, hq⟩
    refine ⟨hp, hq, intervening_composite gap shift, ⟨3, ?_⟩, ⟨3, ?_⟩, ?_, ?_⟩
    · rw [Function.iterate_succ_apply, lower_step]
      decide
    · rw [Function.iterate_succ_apply, upper_step]
      decide
    · rw [lower_step]
      norm_num
    · rw [upper_step]
      norm_num

theorem conjecture_of_unbounded_prime_pairs
    (h : ∀ B : ℕ, ∃ gap shift : ℕ, B < lower gap shift ∧
      (lower gap shift).Prime ∧ (lower gap shift + 6).Prime) :
    wishpool_target_prop := by
  intro B
  obtain ⟨gap, shift, hB, hp, hq⟩ := h B
  exact ⟨lower gap shift, hB, (pair_iff gap shift).mpr ⟨hp, hq⟩⟩

end Neel.ZeroPadding
