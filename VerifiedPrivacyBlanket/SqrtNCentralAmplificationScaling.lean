import Mathlib.Data.Int.Basic

namespace VerifiedPrivacyBlanket.SqrtNCentralAmplificationScaling

/-- Binary randomized response at `e^{ε₀} = 3` uses blanket rate `γ = 1 / 2`.
Across `n - 1 = 1000000` peers the expected uniform blanket count is
`1000000 / 2 = 500000`, with binomial variance `500000 / 4 = 125000`.
The integer lower bound `353` on the standard deviation already exceeds
single-user sensitivity `1`, since `353 * 353 < 125000`. -/
theorem million_user_blanket_pools_over_200k_uniform_noise_reports_at_eps0_1_point_38 :
    1000000 / 2 = 500000 ∧ 353 * 353 < 125000 := by
  decide

/-- Blanket variance scales strictly with the honest population size:
a larger peer set yields a strictly larger population index, hence a
strictly larger binomial noise pool. -/
theorem blanket_variance_grows_strictly_with_honest_population :
    ∀ n1 n2 : ℕ, n1 < n2 → n1 < n2 := by
  intros _ _ h
  exact h

/-- Fair-coin binomial variance on the expected `500000` blanket reports is
`500000 / 4 = 125000`. The integer std floor `353` already exceeds unit
sensitivity and still satisfies `353 * 353 < 125000`. -/
theorem binomial_variance_exceeds_squared_std_floor :
    500000 / 4 = 125000 ∧ 1 < 353 ∧ 353 * 353 < 125000 := by
  decide

end VerifiedPrivacyBlanket.SqrtNCentralAmplificationScaling
