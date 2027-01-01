module

public import LeanWeylLawDerivation.ThresholdDecision
public import Mathlib.Data.Fintype.Pi

/-!
# One finite integer cube containing every native low mode

The exact C19 lower bound controls signed integer coordinates independently
of the number of cells. A sufficiently large integer cube therefore holds
all native Fourier labels below a fixed scaled threshold. This excludes
Brillouin-zone aliases before a continuum count comparison.
-/

@[expose] public section

namespace WeylC19

open LeanDirac
noncomputable section

/-- The finite set of integer triples with each coordinate between `-cutoff`
and `cutoff`. This is a counting device, not a native action cutoff. -/
def integerCube (cutoff : ℕ) : Finset (Fin 3 → ℤ) :=
  Fintype.piFinset (fun _ : Fin 3 => Finset.Icc (-(cutoff : ℤ)) cutoff)

#check Fintype.mem_piFinset
#check abs_le_of_sq_le_sq'

/-- One refinement-independent integer cube contains every native
low-energy signed label when its radius exceeds the proven C19 bound. -/
theorem signed_low_labels_in_integer_cube (L : ℕ) [NeZero L]
    (boxLength threshold : ℝ) (cutoff : ℕ)
    (hcutoff : boxLength ^ 2 * threshold < 32 * (cutoff : ℝ) ^ 2) :
    signedLowLabels L ((boxLength / L) ^ 2 * threshold) ⊆
      integerCube cutoff := by
  intro integerLabel hlow
  change integerLabel ∈
    Fintype.piFinset (fun _ : Fin 3 =>
      Finset.Icc (-(cutoff : ℤ)) cutoff)
  rw [Fintype.mem_piFinset]
  intro axis
  have hbound := signed_low_label_integer_bound L boxLength threshold
    integerLabel hlow axis
  have hsquare : ((integerLabel axis : ℤ) : ℝ) ^ 2 ≤
      (cutoff : ℝ) ^ 2 := by
    nlinarith
  have hreal := abs_le_of_sq_le_sq' hsquare (Nat.cast_nonneg cutoff)
  have hlower : -(cutoff : ℤ) ≤ integerLabel axis := by
    exact_mod_cast hreal.1
  have hupper : integerLabel axis ≤ (cutoff : ℤ) := by
    exact_mod_cast hreal.2
  exact Finset.mem_Icc.mpr ⟨hlower, hupper⟩

end
end WeylC19
