module

public import LeanWeylLawDerivation.PeriodicSymbol
public import Mathlib.Data.ZMod.ValMinAbs

/-!
# Principal momentum coordinates for finite periodic Fourier labels

Mathlib's `ZMod.valMinAbs` selects a signed integer representative of each
cyclic label. The bound here is uniform in the torus size and puts every
coordinate in the principal Brillouin chart. Equality of its native C19
symbol to the nonnegative-residue chart is a separate required theorem.
-/

@[expose] public section

namespace WeylC19

open LeanDirac
noncomputable section

/-- The signed real momentum chart of a finite periodic Fourier label. -/
def signedPeriodicMomentum (L : ℕ) [NeZero L]
    (label : PeriodicCubicMomentum L) : LatticeMomentum :=
  fun axis => 2 * Real.pi * ((label axis).valMinAbs : ℝ) / L

#check ZMod.coe_valMinAbs
#check ZMod.valMinAbs_mem_Ioc
#check ZMod.natAbs_valMinAbs_le

/-- Every signed representative lies in the principal momentum chart,
including the possible Nyquist boundary. -/
theorem signed_periodic_principal (L : ℕ) [NeZero L]
    (label : PeriodicCubicMomentum L) (axis : Fin 3) :
    |signedPeriodicMomentum L label axis| ≤ Real.pi := by
  have hbounds := (label axis).valMinAbs_mem_Ioc
  have hlo : -(L : ℝ) ≤ ((label axis).valMinAbs : ℝ) * 2 := by
    exact_mod_cast hbounds.1.le
  have hhi : ((label axis).valMinAbs : ℝ) * 2 ≤ (L : ℝ) := by
    exact_mod_cast hbounds.2
  have habs : |((label axis).valMinAbs : ℝ)| ≤ (L : ℝ) / 2 :=
    abs_le.mpr ⟨by nlinarith, by nlinarith⟩
  have hL : (0 : ℝ) < L := by exact_mod_cast (NeZero.pos L)
  have htwoPi : 0 < 2 * Real.pi := by positivity
  unfold signedPeriodicMomentum
  rw [abs_div, abs_mul, abs_of_pos htwoPi, abs_of_pos hL]
  apply (div_le_iff₀ hL).mpr
  calc
    2 * Real.pi * |((label axis).valMinAbs : ℝ)| ≤
        2 * Real.pi * ((L : ℝ) / 2) :=
      mul_le_mul_of_nonneg_left habs htwoPi.le
    _ = Real.pi * L := by ring

end
end WeylC19
