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

This is research in progress. A fixed lattice has finitely many modes and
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

The next mathematical gate is to make the per-mode comparison uniform over
the bounded integer region and prove eventual equality of the finite and
continuum box counts at thresholds away from eigenvalues. The integer-lattice
ball asymptotic, the ordered Weyl limit, and operational clock/ruler
calibration remain open. Passing Lean compilation of the present modules
does not establish any of those conclusions.

See [proof plan](docs/PROOF_PLAN.md) for stages and pass gates.

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)
