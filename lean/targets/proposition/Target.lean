import Mathlib

/-- For each distinct prime divisor of `n`, sum its largest power at most `n`. -/
def erdos878PrimePowerSum (n : ℕ) : ℕ :=
  n.primeFactors.sum (fun p => p ^ Nat.log p n)

/-- The largest sum of pairwise coprime terms in `[2, n]` whose prime divisors divide `n`. -/
noncomputable def erdos878CoprimeSum (n : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 2 n).powerset.filter fun S =>
    (S : Set ℕ).Pairwise Nat.Coprime ∧
      ∀ a ∈ S, ∀ p : ℕ, p.Prime → p ∣ a → p ∣ n).sup (fun S => S.sum id)

/-- Natural density one, measured by counting positive integers up to `N`. -/
def erdos878HasDensityOne (A : Set ℕ) : Prop := by
  classical
  exact Filter.Tendsto
    (fun N : ℕ => (((Finset.Icc 1 N).filter (fun n => n ∈ A)).card : ℝ) / (N : ℝ))
    Filter.atTop (nhds (1 : ℝ))

/-- Erdős's equation (1) on printed page 113. -/
def wishpool_target_prop : Prop :=
  ∃ A : Set ℕ, A ⊆ {n : ℕ | 0 < n} ∧ erdos878HasDensityOne A ∧
    ∀ B : ℝ, ∃ N : ℕ, ∀ n ∈ A, N ≤ n →
      B ≤ ((erdos878CoprimeSum n : ℝ) - (erdos878PrimePowerSum n : ℝ)) / (n : ℝ)
