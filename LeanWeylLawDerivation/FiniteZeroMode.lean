module

public import LeanWeylLawDerivation.FiniteModeCount
public import LeanWeylLawDerivation.LowEnergyExclusion
public import LeanDirac.BrillouinZoneAudit

/-!
# The finite periodic C19 zero has one Fourier label

The principal-chart result alone does not establish a statement about
quantized labels, because the provider represents them in `[0, 2π)`. We use
the finite character and the action-derived positive bond sum instead. This
avoids assuming a continuum momentum chart or a cutoff exclusion theorem.
-/

@[expose] public section

namespace WeylC19

open LeanDirac
noncomputable section

/-- The positive face step from the origin is exactly one periodic lattice
unit in the selected axis. -/
theorem positive_face_is_axis_unit (L : ℕ) (axis : Fin 3) :
    periodicC19Neighbor L (0 : PeriodicCubicSite L) (positiveFace axis) =
      periodicCubicAxisUnit L axis := by
  funext component
  fin_cases axis <;> fin_cases component <;>
    simp [periodicC19Neighbor, periodicCubicAxisUnit, positiveFace, c19Coord]

/-- A zero of the exact finite C19 symbol is the zero character label.
The positive face bonds alone separate all three cyclic coordinates. -/
theorem finite_symbol_zero_label (L : ℕ) [NeZero L]
    (label : PeriodicCubicMomentum L)
    (hzero : c19TransportSymbol (periodicQuantizedMomentum L label) = 0) :
    label = 0 := by
  funext axis
  have hface := c19_zero_forces_every_bond_character
    (periodicQuantizedMomentum L label) hzero (positiveFace axis)
  have hstep := periodic_quantized_character_neighbor L label
    (0 : PeriodicCubicSite L) (positiveFace axis)
  rw [positive_face_is_axis_unit] at hstep
  have horigin : periodicQuantizedCharacter L label
      (0 : PeriodicCubicSite L) = 1 := by
    simp [periodicQuantizedCharacter]
  rw [horigin, one_mul, hface] at hstep
  have haxis := periodic_quantized_add_char_axis_unit L label axis
  change periodicQuantizedCharacter L label (periodicCubicAxisUnit L axis) =
    ZMod.stdAddChar (label axis) at haxis
  have hstd : ZMod.stdAddChar (label axis) = 1 := haxis.symm.trans hstep
  apply ZMod.injective_stdAddChar
  simpa using hstd

end
end WeylC19
