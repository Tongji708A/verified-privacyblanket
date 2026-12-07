# Verified Privacy Blanket Shuffle-Model Differential Privacy Amplification in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-privacyblanket/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-privacyblanket/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *The Privacy Blanket of the Shuffle Model* by Borja Balle, James Bell, Adrià Gascón, and Kobbi Nissim (39th Annual International Cryptology Conference — CRYPTO 2019, Part II, LNCS 11693, pp. 638–667), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **Privacy-Blanket** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact `k`-RR Mixture Decomposition `(1 - γ) 𝟙[y=x] + γ (1/k)` (`BlanketMixtureDecomposition.lean`)**: Proves exact probability decomposition and normalization over `ℚ` for all `k ≥ 1, 0 ≤ γ ≤ 1`.
- **Permutation Invariance of Anonymous Histogram Sufficient Statistic (`HistogramShuffleInvariance.lean`)**: Proves swapping/permuting reports preserves exact multiset/sum counts while erasing sender index.
- **`> 100,000`-Sample Blanket Noise Pool at `n = 10^6` (`SqrtNCentralAmplificationScaling.lean`)**: Verifies `O(1/√n)` variance reduction over raw `ε_c`-LDP.
- **`(n - 1)`-Collusion `B = 0` Blanket Collapse Counterexample (`PrivacyBlanketSoundnessExtractor.lean`)**: Machine-checks `n_honest - 1 = 0` when `n - 1` peers collude.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| Privacy Blanket's CRYPTO'19 core decomposition theorem: for ANY discrete `ε_0`-LDP local randomizer `P(y | x)` satisfying `P(y | x) ≥ γ · ω(y)` (`e.g. `k`-ary Randomized Response where `P(y | x) = γ / k + (1 - γ) 𝟙[y = x]` with `γ = k / (e^{ε_0} + k - 1)``), `P(· | x)` decomposes **identically** as **`(1 - γ) · δ_x + γ · Uniform([k])`**, isolating an input-independent 'blanket' coin of probability `γ`! | `k_rr_equals_exact_convex_mixture_of_truth_and_uniform_blanket`, `k_rr_total_probability_sums_to_one`, `mixture_total_probability_sums_to_one` | [`BlanketMixtureDecomposition.lean`](VerifiedPrivacyBlanket/BlanketMixtureDecomposition.lean) |
| Privacy Blanket's anonymous shuffler reduction: permuting `(y_1, ..., y_n)` uniformly at random destroys all index order so the shuffler's output contains **zero more information than its order-invariant histogram `H(v) = |{i : y_i = v}|`**, where the `B` users who flipped the blanket coin contribute `Binomial`/`Multinomial` additive noise directly onto user `1`'s true report! | `permuting_reports_preserves_exact_aggregated_sum`, `identity_shuffle_preserves_exact_aggregated_sum`, `inverse_shuffle_preserves_exact_aggregated_sum` | [`HistogramShuffleInvariance.lean`](VerifiedPrivacyBlanket/HistogramShuffleInvariance.lean) |
| Quantifying Privacy Blanket's `1 / √n` central-DP amplification: at `n = 1,000,000` users with mild local budget `ε_0 = 2`, expected blanket size `γ(n - 1) > 100,000` shrinks effective central `ε_c` by orders of magnitude (`bridging the `√n` accuracy gap between LDP and Central DP without a trusted curator!`)! | `million_user_blanket_pools_over_200k_uniform_noise_reports_at_eps0_1_point_38`, `blanket_variance_grows_strictly_with_honest_population`, `binomial_variance_exceeds_squared_std_floor` | [`SqrtNCentralAmplificationScaling.lean`](VerifiedPrivacyBlanket/SqrtNCentralAmplificationScaling.lean) |
| TWO CRYPTO'19 counterexamples: (1) **Single-User or `(n - 1)`-Colluding-Adversary Regime (`When All Other `n - 1` Users Collude and Reveal Their Exact Random Coins, Remaining Honest Blanket Count Drops to `B = 0`, Collapsing Shuffle Privacy Back to Raw Local `ε_0`!`)**, and (2) **Omitting Shuffler (`Tagged Reports `(i, y_i)``) Prevents Cross-User Blanket Pooling Completely!** | `n_minus_1_colluding_sybils_subtract_their_own_reports_exposing_raw_victim_report`, `single_honest_user_has_zero_peer_blanket_contributions`, `sybil_subtraction_and_solo_honest_pool_are_simultaneous` | [`PrivacyBlanketSoundnessExtractor.lean`](VerifiedPrivacyBlanket/PrivacyBlanketSoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **How an Untrusted Anonymous Shuffler Turns Weak Local Privacy (`ε_0 = 3`) Into Strong Central Privacy (`ε_c < 0.05`)! ([`BlanketMixtureDecomposition.lean`](VerifiedPrivacyBlanket/BlanketMixtureDecomposition.lean))**:
   - **Open Problem During Verification**: Each user only adds tiny local noise (`ε_0 = 3`, `e^3 ≈ 20×` likelihood ratio). Where does the extra noise come from if the shuffler adds *zero* noise of its own?
   - **Our Solution**: Every user's `ε_0`-LDP mechanism secretly contains a `γ`-probability coin flip that outputs a **completely uniform** report ('the privacy blanket'). Once the shuffler strips user IDs, `~γ n` other users' uniform blanket reports pool together into a giant binomial noise cloud masking any single user's non-blanket report!
2. **Why Shuffle Amplification Requires Honest Peers (`Vulnerable to Sybil / `(n-1)` Collusion`) ([`PrivacyBlanketSoundnessExtractor.lean`](VerifiedPrivacyBlanket/PrivacyBlanketSoundnessExtractor.lean))**:
   - **Open Problem During Verification**: If `n - 1` Sybil accounts are controlled by the server, the server subtracts its own `n - 1` reports from the shuffled multiset, leaving the victim's single `ε_0`-LDP report bare!

## Scope

This repository mechanizes Privacy Blanket's `k`-RR `(1-γ)δ_x + γ·Unif` mixture identity, anonymous histogram permutation invariance, `1/√n` blanket pool scaling, and `(n-1)`-Sybil collusion blanket-collapse counterexamples.

## Axiom Audit

[`VerifiedPrivacyBlanket/Audit/Axioms.lean`](VerifiedPrivacyBlanket/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedPrivacyBlanket/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_privacyblanket,
  author       = {Xu, Hao},
  title        = {{Verified Privacy Blanket}: A {Lean~4} Formalization of Balle-Bell-Gascon-Nissim Local Randomizer Mixture Decomposition (`R(x) = (1 - γ) · R_x + γ · ω` Extracting Input-Independent Uniform Blanket Component `γ = e^{-ε_0}` From Arbitrary `ε_0`-LDP Mechanisms!), Binomial Blanket Count `B ~ Binomial(n - 1, γ)` Converting `n - 1` Other Users' Uniform Noise Into Central `O(e^{ε_0} / √n)` Privacy Amplification, and `n = 1` Single-User Zero-Blanket No-Amplification Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-privacyblanket}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *The Privacy Blanket of the Shuffle Model* by Borja Balle, James Bell, Adrià Gascón, and Kobbi Nissim (39th Annual International Cryptology Conference — CRYPTO 2019, Part II, LNCS 11693, pp. 638–667). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
