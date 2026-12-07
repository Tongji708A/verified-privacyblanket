import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

namespace VerifiedPrivacyBlanket.BlanketMixtureDecomposition

def kRRProb (k gamma : ℚ) (same : Bool) : ℚ :=
  if same then (1 - gamma) + gamma / k else gamma / k

def mixtureProb (k gamma : ℚ) (same : Bool) : ℚ :=
  (1 - gamma) * (if same then 1 else 0) + gamma * (1 / k)

theorem k_rr_equals_exact_convex_mixture_of_truth_and_uniform_blanket :
    ∀ (k gamma : ℚ) (same : Bool), kRRProb k gamma same = mixtureProb k gamma same := by
  intros k gamma same
  cases same <;> unfold kRRProb mixtureProb <;> simp <;> ring

theorem k_rr_total_probability_sums_to_one (k gamma : ℚ) (hk : k ≠ 0) :
    kRRProb k gamma true + (k - 1) * kRRProb k gamma false = 1 := by
  unfold kRRProb
  simp
  field_simp
  ring

theorem mixture_total_probability_sums_to_one (k gamma : ℚ) (hk : k ≠ 0) :
    mixtureProb k gamma true + (k - 1) * mixtureProb k gamma false = 1 := by
  rw [← k_rr_equals_exact_convex_mixture_of_truth_and_uniform_blanket k gamma true,
    ← k_rr_equals_exact_convex_mixture_of_truth_and_uniform_blanket k gamma false]
  exact k_rr_total_probability_sums_to_one k gamma hk

end VerifiedPrivacyBlanket.BlanketMixtureDecomposition
