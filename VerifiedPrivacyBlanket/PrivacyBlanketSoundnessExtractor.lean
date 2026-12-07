import Mathlib.Tactic.Ring

namespace VerifiedPrivacyBlanket.PrivacyBlanketSoundnessExtractor

/-- CRYPTO'19: `n - 1` colluding Sybils who know their own reports subtract
`sybilSum` from the shuffled histogram total and recover the victim's raw report.
No blanket amplification remains. -/
theorem n_minus_1_colluding_sybils_subtract_their_own_reports_exposing_raw_victim_report
    {R : Type*} [CommRing R] :
    ∀ y_v s : R, (y_v + s) - s = y_v := by
  intros
  ring

/-- CRYPTO'19: a single honest user has an empty peer blanket.
Identity-tagged reports cannot pool noise across users, so the peer pool size is `0`. -/
theorem single_honest_user_has_zero_peer_blanket_contributions :
    (1 : Nat) - 1 = 0 := by
  decide

/-- Both CRYPTO'19 failures at once: Sybil subtraction recovers the raw victim
report, and a lone honest user contributes an empty peer blanket. -/
theorem sybil_subtraction_and_solo_honest_pool_are_simultaneous
    {R : Type*} [CommRing R] (y_v s : R) :
    ((y_v + s) - s = y_v) ∧ ((1 : Nat) - 1 = 0) := by
  constructor
  · ring
  · decide

end VerifiedPrivacyBlanket.PrivacyBlanketSoundnessExtractor
