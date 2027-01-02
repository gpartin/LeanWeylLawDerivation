# LeanWeylLawDerivation

Lean formalization of the low-energy mode-counting limit of the canonical
V3.7 C19 action. The intended endpoint is Weyl's three-dimensional leading
law for the vacuum transverse branch's gap-subtracted spatial stiffness in
a periodic box with an explicitly fixed length convention.

The project starts from `C19Core.Extensions.Stencil`, which imports the
canonical area and geometry. The C19 face and edge weights determine the
spatial symbol and its quadratic limit. The counting coefficient and the
three-dimensional exponent must follow from that symbol and the actual
Fourier-mode index set; neither is an input to the proof.

Broader physical and limit questions remain in progress. A fixed lattice has finitely many modes and
does **not** satisfy an unbounded-frequency Weyl law. The proof must refine
the lattice at fixed measured box size before taking the high-frequency
counting limit. It does not assert a photon count or a nonlinear interacting
sector. The vacuum branch has native rest gap 19; a measured-frequency Weyl
law needs a separate clock/ruler conversion and does not follow merely by
dividing the whole native frequency by lattice spacing.

Verified so far: the exact action-derived finite Fourier stiffness, reuse of
Dirac's complete finite periodic Fourier basis, the unique zero mode, and a
uniform bound that keeps every fixed-threshold low mode in a bounded signed
integer region as the grid is refined. The exact finite mode count is
unchanged when expressed through signed integer triples. For each resolved
mode, the finite-box error bound also proves agreement with the continuum
quadratic box spectrum on either side of a separated threshold. The
three-dimensional quadratic coefficient comes from C19 geometry.

The fixed-threshold counting gate now passes: for any fixed box length and
threshold away from the continuum box spectrum, the **complete** native
C19 count eventually equals the **complete** continuum integer-box count as
the grid is refined. The auxiliary finite cutoff is proved to exist and
does not truncate either count. The hosted Lean 4.37.0 build and public
theorem-axiom audit passed at `3fd7a51ebd8e04fa95a2f07584c60c350ba0755a`.

The three-dimensional integer-lattice ball gate now passes as well. The
complete continuum comparison count, at thresholds
`12 * (2 * pi / boxLength)^2 * N^2`, divided by `N^3`, tends to `4*pi/3`.
The proof identifies every integer triple with exactly one point of
Mathlib's canonical scaled grid, proves that the C19 quadratic threshold
selects precisely the unit ball, and uses the verified ball-volume theorem.
The hosted Lean 4.37.0 build and public theorem-axiom audit passed at
`30db5c0b95dbd950664778657ec8663c23b9594d`.

The ordered native spatial Weyl gate now passes. Write
`q = 12 * (2*pi/boxLength)^2`. For every accuracy, sufficiently large real
radius `r`, and threshold `q*r^2` outside the continuum box spectrum,
the full action-derived finite Fourier count at native threshold
`(boxLength/L)^2 * q*r^2`, divided by `r^3`, approaches `4*pi/3` as
the torus size `L` grows. A separate theorem proves that such off-spectrum
radii occur arbitrarily far out. The real-radius comparison count and the
ordered native statement passed hosted Lean 4.37.0 build and axiom audit at
`edbb1f1b86d10fdf29eccb48c99e689d43892e3a`.

This counts one scalar spatial Fourier character per integer label. It does
not add polarization or internal-state multiplicity. The order of limits
matters: lattice refinement is taken for each fixed radius before the
high-radius comparison. A simultaneous high-energy/refinement window,
an observer-built clock and ruler, and a measured-frequency Weyl law remain
open. A single finite torus still has only finitely many modes.

See [proof plan](docs/PROOF_PLAN.md) for stages and pass gates.

The ordered spatial result is now accepted into [LeanPool #1829](https://github.com/LeanPool/lean-pool/pull/1829), merged January 1, 2027 (UTC), at the [immutable accepted revision](https://github.com/LeanPool/lean-pool/tree/4d9cba1b7e6f082ce5ce293294c238dc36e7ff8e/LeanPool/C19WeylLaw). The exact owner main [13063629](https://github.com/gpartin/LeanWeylLawDerivation/tree/13063629696e6d0a0c5f9f018037ecb3d1456572) passed its [hosted Lean verification](https://github.com/gpartin/LeanWeylLawDerivation/actions/runs/53206750577). The accepted formalization uses the existing ordered proof: choose a sufficiently large off-spectrum radius, then refine at that fixed radius and box length. It is not a simultaneous or fixed-grid frequency law, photon count, physical validation, or journal peer review.

## Research preprint

- [Published preprint v1.0](https://doi.org/10.5281/zenodo.25885357) and [concept DOI](https://doi.org/10.5281/zenodo.25885356).
- [Manuscript archive](paper/README.md): exact PDF, LaTeX, public record receipt, and manuscript license.
- The preprint documents the accepted mathematical scope of the ordered spatial count and its arbitrarily large off-spectrum radius witness.

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)
