# Stage 6 claim audit

The verified theorem is `WeylC19.ordered_native_spatial_weyl`. Its spectral
variable is the action-derived C19 spatial stiffness excess for one scalar
Fourier character at each integer triple. The factor 12 is inherited from
the pinned C19 second-moment proof, and the factor `4*pi/3` is obtained from
Mathlib's three-dimensional unit-ball volume and lattice-point limit.

Checks:

* The finite mode count uses the complete periodic Fourier basis. The
  integer-label bridges prove injectivity, so degeneracies are counted by
  distinct characters without duplicating or dropping a label.
* `fixed_threshold_count_eventually` covers the full native and continuum
  counts, not a manually truncated mode set. Its off-spectrum assumption is
  discharged for a half-integer family; `arbitrarily_large_off_spectrum_radius`
  proves that family reaches arbitrarily high radii.
* The theorem explicitly orders the limits. Its lattice-refinement threshold
  may depend on the spectral radius. No simultaneous scaling law follows.
* The spatial box length is an explicit coordinate convention. The theorem
  does not derive an inhabitant's physical clock, ruler, measured frequency,
  photon count, polarization multiplicity, or interacting matter spectrum.
* A fixed lattice has finitely many Fourier labels and cannot itself satisfy
  an unbounded-frequency Weyl law.
* The owner CI uses Lean 4.37.0, builds the complete public module, and
  runs `#print axioms` on the final statements. The audit reported only
  Lean's standard `propext`, `Classical.choice`, and `Quot.sound` axioms.

Remaining research: a uniform simultaneous refinement/high-energy window,
an operational physical-scale readout, and any extension to a prepared
massless branch with its own action-derived coupling.
