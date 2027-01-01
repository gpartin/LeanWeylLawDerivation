# C19 Weyl-law proof plan

## Target and gate design

Requested mathematical finish line: on the vacuum transverse tangent derived
from the V3.7 action, count the three-dimensional periodic-box modes of the
*spatial stiffness excess* over its native rest gap. The native squared rate
is `19^2 + c19TransportSymbol(k)`, so the refined spectral variable is
`c19TransportSymbol(h*k)/h^2`. At fixed box length, prove its fixed-threshold
count and then the high-threshold Weyl coefficient from the C19 second moment
and three-dimensional ball volume. State the order of limits or prove a
uniform low-energy window. A finite lattice alone cannot pass that limit.

This spatial spectral theorem is distinct from a law for measured physical
frequency. With native rest gap 19 fixed, dividing the whole rate by `h`
would make that gap diverge as `h -> 0`. A physical-frequency statement needs
a separately derived clock/ruler scaling or a specified massless occupied
branch. The prepared Huygens branch has its own positive `masslessCoupling`
factor multiplying the C19 symbol and cannot silently inherit the vacuum
coefficient. Do not insert a continuum Laplacian, polarization multiplicity,
target coefficient, or arbitrary cutoff.

## Provider map, exact scope

* C19Core `8a93eee2bf11813d8aabc2bec2dac035f96df7a2`,
  `LeanDirac.c19TransportSymbol`, `c19_second_moment_isotropic`,
  `c19_symbol_exact_quadratic_plus_remainder`, and
  `c19_spatial_remainder_bound`: import the native area-bond symbol and its
  derived quadratic coefficient 12. Check exact statements in the consumer.
* LeanDiracDerivation `2f6c5c4ba171ca7acf96c89e79a9ff3a8f90a2d2`,
  `LeanDirac.periodic_c19_action_hessian_mode_force`,
  `periodicC19QuantizedMode`, and
  `c19_complex_difference_is_transport_symbol`: the finite periodic
  action-to-eigenvalue argument already exists on the older Core pin
  `0604380407f4bf6806e378802ae226bcc0826383`. Compare it rather than
  claiming a new action handoff. A direct import would mix Core revisions;
  this owner imports Core `8a93...` and the older Dirac provider together;
  their compatibility passed hosted Lean. The reverse-bond identity in
  `LatticeEigenmode` is an attributed compatibility proof on the current pin.
  The finite action Hessian application now compiles in `FiniteModeCount`.
* The same Dirac revision's `FinitePeriodicFourierBasis.lean` already proves
  `periodic_quantized_add_char_injective`, `..._bijective`, and the complete
  complex Fourier basis on `(ZMod L)^3`. Stage 2 should reuse those exact
  declarations after pin reconciliation. The missing mathematical content is
  the low-energy count and its asymptotic, not Fourier completeness.

Current isolated `research/dirac-provider-import` check: a direct pinned
Dirac import while retaining Core `8a93...` passed hosted compilation at
`a7c97e25dc3c873f0428bb0d3c6558c5ffb19792`. `FiniteModeCount.lean`
applies the Dirac basis theorem and defines a threshold count on its distinct
labels. The explicit quantized application of the older finite action-Hessian
result passed hosted build and axiom audit at `258322c0561049e0e3fa25e428c26522d006d9db`;
only standard Lean axioms were reported. This bridge
reuses a proven provider and does not yet prove the Weyl counting limit.
The next owner theorem identifies the finite threshold count with the
action-derived squared-rate gap on every quantized Fourier label; it is a
finite algebraic identification, not the refinement or Weyl asymptotic.
* LeanHuygensDerivation `de0f7262b2c1aba79ab50e8687f7a076ecc31024`,
  `Huygens.fixed_scale_spatial_symbol` and
  `Huygens.occupied_fixed_scale_symbol`: comparison only. The prepared
  massless branch has a distinct coupling factor; its spectral count would
  require that factor in its leading coefficient. We can prove the vacuum
  spatial estimate directly from C19Core and avoid a second owner dependency.
* LeanMaxwellDerivation `9bd9bd764eb1b6edd9339b5c1c73b6f474fdb491`,
  `LeanEinstein.Wave.symbol_limit`: comparison only; its massless readout has
  a specified prepared branch, not an automatic photon interpretation.
* LeanPool `FunctionSpaces/MeasureSpaces/Spectral/LocalWeyl.lean` at indexed
  main `e17b20495593b6877267a3fdd9856c17959b4e30` proves a torus local
  Weyl **upper bound**, not the C19 leading asymptotic. Reuse only if the
  actual statement and dependency graph fit. The Workspace external scan
  could not refresh Mathlib/TauCeti/LeanPool over local Git; coverage is
  incomplete.
* Mathlib at pinned revision `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`,
  `Real.cos_le_one_sub_mul_cos_sq` in
  `Analysis/SpecialFunctions/Trigonometric/Bounds.lean`:
  apply to each principal coordinate after proving its positive C19 face
  bond is part of the exact symbol. `ZMod.valMinAbs_mem_Ioc` supplies the
  signed principal representative. `EuclideanSpace.volume_ball_fin_three`
  supplies the sphere-volume formula. A further source audit found
  `ZLattice.covolume.tendsto_card_div_pow` in pinned Mathlib's
  `Algebra/Module/ZLattice/Covolume.lean`: this generic lattice-point
  asymptotic is a candidate for Stage 5, pending `#check`, an actual
  three-dimensional compiled application and normalization verification.

The state is a free linearized wave branch on a specified background, not a
live nonlinear source. Native site coordinates and lattice ticks are external
diagnostics. The mathematical theorem fixes the physical box length as an
explicit scale convention, not a claimed wave-built ruler. Frequency and
volume need one operational clock/ruler convention before a physical claim.

## Stages

1. **Action-to-symbol handoff.** Prove the normalized C19 bond quadratic
   form of a Fourier character equals the inherited symbol (passed in owner
   CI). The current-Core scalar difference eigenrelation passed hosted Lean at
   `484c4b543ce5b4212a4230008c60b6ff4a3d8133`. Reuse the already established Dirac finite periodic
   action-to-force result after reconciling its older Core pin; do not count
   the same proof as new mathematical content. The current owner-level
   finite action Hessian application passed hosted build and axiom audit.
2. **Finite mode set.** Reuse and apply the Dirac finite Fourier basis after
   reconciling its Core pin. Prove the Weyl count is a predicate on those
   unique labels; do not re-prove completeness or count aliases twice.
3. **Low-energy comparison.** Derive the scaled quadratic symbol and a
   uniform error on bounded physical momenta. Prove a global lower bound that
   excludes high Brillouin-zone modes from a fixed low-frequency count.
   Public main now contains hosted-compiled positive-face, principal-coordinate
   and unique-principal-zero bounds from PR #2. Their axiom audit reports only
   standard Lean axioms. The next isolated proof applies the Dirac positive
   bond result to the complete finite Fourier basis to rule out aliases at
   zero without assuming a principal chart. `finite_symbol_zero_label`
   passed hosted Lean and axiom audit at `1e06783430c47d2bf91d6fcabb1e41527ab15a42`.
   The exact zero-gap count passed at `fd9c3eb7f03cb6404bcf922b9b6f5734b263aba6`.
   Reciprocal-lattice periodicity of the exact C19 symbol passed hosted Lean
   at `a12e0e65d14c186e00d507b8e09ed5547e01ae69`. A new isolated stage
   uses Mathlib's `ZMod.valMinAbs` to put each finite label in the principal
   momentum chart; the principal-chart bound passed hosted Lean at
   `f3bc006707909bf8d5fe1df80f51c9f1407b20c8`. The same research branch
   proves exact equality of each finite label's signed and nonnegative-chart
   symbols, the finite low-energy axis bound, and a fixed-box integer-label
   bound independent of lattice refinement. The complete branch passed hosted
   build and axiom audit at `624fdf45cf18ef4af23174844c8e78a81851e52a`.
   A common finite set of possible low labels is now bounded, but the exact
   fixed-threshold count comparison remains open.
4. **Fixed-threshold refinement.** For thresholds away from continuum
   eigenvalues, this stage now passes at research head
   `3fd7a51ebd8e04fa95a2f07584c60c350ba0755a`: the complete native and
   continuum counts are eventually equal. `CutoffExistence.lean` proves that
   one finite cube contains both low-mode supports, `ThresholdMargin.lean`
   supplies a common gap, and `RefinementScale.lean` discharges the spacing
   conditions. The hosted Lean 4.37.0 build and axiom audit passed with only
   the standard Lean axioms. One-sided bounds at exact eigenvalues remain
   open. The following dated notes record earlier research states.
   Earlier gate: apply the owner main `b29bc4fef8ef6d5d105045787161dfe967ef53db`
   declarations `signed_low_label_integer_bound`, `finite_mode_threshold_agrees`,
   and `embedded_integer_label_signed` to the entire finite low-mode set.
   Pinned Mathlib supplies `Fintype.piFinset`, `Fintype.mem_piFinset`, and
   `abs_le_of_sq_le_sq'`. First prove that a finite integer cube contains
   every native low label uniformly in the grid size. Then prove the same
   for the continuum comparison count, establish a positive separation
   margin for off-spectrum thresholds on that cube, and derive eventual
   equality of the two counts. No physical clock/ruler calibration is used.
   The native uniform-support lemma passed hosted Lean and axiom audit at
   `2dfe011bf3fe5bf5cc4331cfd2dbce02a30a3ebb`; the continuum support
   lemma is the next research check. Passing either support lemma alone
   does not establish the eventual count equality.
   The continuum-support and finite positive-margin lemmas passed hosted
   Lean with standard-axiom audit at `27a754d692c97ba2296edc505b958d48f66655bb`.
   Next compile both inverse signed-label maps and the full comparison
   `Set.ncard` bridge, then connect the native and comparison predicates
   uniformly on this common finite cube.
   The inverse-label maps and full continuum comparison count passed hosted
   Lean and axiom audit at `ae94b0370d50be33a538c7dc6a37bffdb5ddad9d`.
   That build exposed one deprecated simp name, removed before the next
   research check. The explicit resolved-count theorem is now under test;
   its resolution hypotheses still require an eventual-refinement proof.
   The first complete-count hosted attempt found only two multiplication-order
   mismatches in converting `symbol ≤ h² · threshold` to `symbol / h² ≤ threshold`;
   those proof-script steps were made explicit without changing the theorem.
   The new refinement-scale theorem uses the pinned Mathlib constant-over-`L`
   limit to discharge the resolved-wave and error inequalities eventually.
   The next missing implication is stabilization of each fixed integer label
   as a signed `ZMod L` representative when `L` grows. Reuse pinned Mathlib
   `ZMod.valMinAbs_spec` (`b19a33db3379b26e9dd8e640ee93c4f0548fca0a`),
   and the owner `finite_fixed_box_integer_bound` plus
   `finite_fixed_box_continuum_error` (main `0bc1da34363d7bae6a2c47da21431d2b8d2dfcec`).
   The former bounds all low native labels; the latter controls each
   resolved label. Prove the signed representative application in the
   consumer before the finite-set/count step. The owner-specific Workspace
   discovery is currently blocked by three unrelated unregistered local
   checkouts; the `before NEW` fallback succeeded and this is a coverage gap.
   The integer-label stabilization and its box-stiffness application passed
   hosted Lean 4.37.0 at `9526330da3c81c1f603e0828cac6f56a0dafa3c4`;
   this is a label bridge, not yet the threshold-count theorem. The audit
   must explicitly include these new declarations before promotion.
   Next count bridge: reuse pinned Mathlib `ZMod.injective_valMinAbs` and
   `Finset.card_image_of_injective` to express the complete finite Fourier
   count as a signed-integer image with no lost degeneracies. Apply the
   owner uniform integer bound to every member of that image. These
   declarations still do not prove eventual equality with the continuum
   count at a fixed threshold.
   The signed-count image and its uniform bound passed hosted Lean and axiom
   audit at `ed136fb49577fe4ea5c844dd95284e40b6a2a19c` and merged as
   owner main `1e2efb4d804cdd68204ce586115b56333f311ecc`. Next apply
   the already compiled `finite_fixed_box_continuum_error` to a threshold
   separated from each comparison eigenvalue by more than the error. This
   proves one-mode predicate agreement; uniformizing it over the bounded
   integer triples remains the count-limit obligation.
   That per-mode threshold theorem passed hosted Lean and explicit axiom
   audit at `334abe99a010502838a7a8c5aaf6371f4d6b306a` and merged as
   owner main `c4121edac1a210737eed9d2136191e49f9988ab6`. Its first
   hosted attempt failed on a missing algebraic rewrite; the corrected head
   passed without changing the mathematical statement. The whole-count
   conclusion is still open.
   The first isolated research step specializes the existing C19 fourth-order
   remainder to each actual signed finite Fourier label at fixed box length;
   that step passed hosted build and axiom audit at
   `74609d3a5dfcbee53a3bee4412d21f912da50672`. A linter cleanup and the
   explicit three-dimensional box-stiffness form are pending hosted audit.
   A per-label error estimate alone does not establish equality of the
   entire threshold count.
5. **Three-dimensional count.** Prove the integer-lattice-point asymptotic
   with the sphere-volume coefficient. An imported geometric theorem is fine
   if its dimension, multiplicity, and normalization are verified in Lean.
   Candidate providers at pinned Mathlib `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`:
   `tendsto_card_div_pow_atTop_volume` for the canonical integer grid,
   `PiLp.volume_preserving_toLp` for the coordinate/Euclidean transfer, and
   `EuclideanSpace.volume_closedBall_fin_three` for the exact `4π/3` volume.
   The missing implication is a compiled specialization to the entire
   C19 integer-label sublevel set. Check boundedness, null frontier,
   multiplicity one, and the factor `12 * (2π/boxLength)^2` before a Weyl
   coefficient claim. No new action coefficient is permitted.
   The direct provider also exposes
   `BoxIntegral.unitPartition.mem_smul_span_iff` for the canonical scaled
   integer grid. Use it to prove a bijection between grid points in the ball
   and the integer triples in `continuumSpectralCount`; the exact signed
   multiplicity must stay one. `EuclideanSpace.norm_eq` converts ball
   membership to the sum-of-three-squares predicate.
   This gate passed hosted Lean build and axiom audit at
   `30db5c0b95dbd950664778657ec8663c23b9594d`.
   `scaled_grid_count_eq_integer_labels` establishes multiplicity one;
   `box_stiffness_ball_iff` keeps the action-derived factor 12;
   `continuum_integer_radius_asymptotic` proves the full continuum
   comparison count divided by `N^3` tends to `4*pi/3` at thresholds
   `12 * (2*pi/boxLength)^2 * N^2`. This is not yet a native-lattice
   high-energy law.
6. **Spatial Weyl law.** Combine the two limits and state the formula for the
   gap-subtracted spatial stiffness. If possible, strengthen to a simultaneous
   window where lattice spacing times square-root threshold tends to zero.
   Derive an observer-clock conversion separately before claiming measured
   frequency or applying the formula to the prepared massless branch.
   First bridge the exact-eigenvalue mismatch: Stage 4 excludes continuum
   eigenvalues, whereas Stage 5 uses integer-radius thresholds. Candidate:
   use thresholds strictly between integer squared radii and monotonic
   count bounds, with an explicit quantifier order. Do not infer a diagonal
   refinement/high-energy limit from fixed-threshold convergence alone.
   The ordered limit now passes hosted Lean build and axiom audit at
   `edbb1f1b86d10fdf29eccb48c99e689d43892e3a`.
   `RealRadiusCount.lean` applies pinned Mathlib's real-radius grid theorem
   after proving positive scaling of the unit ball. `RealGridLabels.lean`
   verifies the one-to-one integer-label bridge at arbitrary nonzero real
   scale. `RealQuadraticCount.lean` proves the full comparison count divided
   by `r^3` tends to `4*pi/3` as real `r` grows. `OrderedWeyl.lean` combines
   this with the prior fixed-threshold native theorem, explicitly choosing
   radius first and refinement second, and proves off-spectrum radii are
   unbounded. No simultaneous window or observer calibration is asserted.
7. **Red team and publication.** Check a zero-mode witness, boundary modes,
   degeneracies, ordering of limits, action pin, and any unproved observer
   calibration. Run owner proof audit and Workspace guarded build. Only then
   prepare the downstream LeanPool card, challenge/submission pair, 1,000
   substantive qualifying lines if required for a new card, and its strict
   current-main precheck.

## Stop conditions

If the C19 operator admits another low-energy zero, or the only route to the
target formula inserts the continuum spectrum, stop and record the exact
counterexample. If operational frequency/volume is not yet derived, publish
only a coordinate-lattice spectral theorem with that limitation explicit.
