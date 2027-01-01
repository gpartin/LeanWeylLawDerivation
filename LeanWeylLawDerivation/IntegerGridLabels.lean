module

public import LeanWeylLawDerivation.ThreeDimensionalBall

/-!
# Integer labels and the scaled unit grid

The C19 continuum box count indexes actual integer triples. Mathlib's
lattice-point theorem counts their embedded points in a scaled real grid.
The map below preserves one label per point at every positive scale.
-/

@[expose] public section

namespace WeylC19

noncomputable section

#check BoxIntegral.unitPartition.mem_smul_span_iff

/-- Put an integer triple in the real coordinate grid at scale `N`. -/
def integerGridPoint (N : ℕ) (label : Fin 3 → ℤ) : Fin 3 → ℝ :=
  fun axis => (label axis : ℝ) / (N : ℝ)

/-- Two integer labels cannot produce the same scaled point when `N > 0`. -/
theorem integer_grid_point_injective (N : ℕ) (hN : N ≠ 0) :
    Function.Injective (integerGridPoint N) := by
  intro first second heq
  have hNR : (N : ℝ) ≠ 0 := by exact_mod_cast hN
  funext axis
  have hcoord := congrFun heq axis
  have hcast : ((first axis : ℤ) : ℝ) = ((second axis : ℤ) : ℝ) := by
    exact (div_left_inj₀ hNR).mp hcoord
  exact_mod_cast hcast

/-- Every integer triple has a point in Mathlib's scaled canonical grid. -/
theorem integer_grid_point_mem (N : ℕ) [NeZero N] (label : Fin 3 → ℤ) :
    integerGridPoint N label ∈
      (N : ℝ)⁻¹ • (↑(Submodule.span ℤ
        (Set.range (Pi.basisFun ℝ (Fin 3)))) : Set (Fin 3 → ℝ)) := by
  apply BoxIntegral.unitPartition.mem_smul_span_iff.mpr
  intro axis
  refine ⟨label axis, ?_⟩
  dsimp [integerGridPoint]
  simp [NeZero.ne N]

end
end WeylC19
