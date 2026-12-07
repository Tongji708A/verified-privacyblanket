import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Basic

namespace VerifiedPrivacyBlanket.HistogramShuffleInvariance

theorem permuting_reports_preserves_exact_aggregated_sum
    {ι R : Type*} [Fintype ι] [AddCommMonoid R]
    (y : ι → R) (π : Equiv.Perm ι) :
    Finset.univ.sum (fun i => y (π i)) = Finset.univ.sum y :=
  Equiv.Perm.sum_comp π Finset.univ y (by simp)

theorem identity_shuffle_preserves_exact_aggregated_sum
    {ι R : Type*} [Fintype ι] [AddCommMonoid R]
    (y : ι → R) :
    Finset.univ.sum (fun i => y ((Equiv.refl ι) i)) = Finset.univ.sum y :=
  permuting_reports_preserves_exact_aggregated_sum y (Equiv.refl ι)

theorem inverse_shuffle_preserves_exact_aggregated_sum
    {ι R : Type*} [Fintype ι] [AddCommMonoid R]
    (y : ι → R) (π : Equiv.Perm ι) :
    Finset.univ.sum (fun i => y (π.symm i)) = Finset.univ.sum y :=
  permuting_reports_preserves_exact_aggregated_sum y π.symm

end VerifiedPrivacyBlanket.HistogramShuffleInvariance
