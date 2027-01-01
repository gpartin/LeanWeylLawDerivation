module

public import LeanWeylLawDerivation.NativeSpectrum
public import LeanDirac.FinitePeriodicFourierBasis

/-!
# Count the actual finite periodic C19 Fourier modes

The finite Fourier family and its completeness are imported from
LeanDiracDerivation at commit `2f6c5c4`. This file defines the spectral
threshold predicate on those distinct labels and applies the finite action
Hessian theorem. The mixed Core/Dirac pins passed hosted Lean together.
-/

@[expose] public section

namespace WeylC19

open LeanDirac
noncomputable section

#check LeanDirac.periodic_c19_action_hessian_mode_force
#check LeanDirac.periodic_quantized_add_char_bijective

/-- Compiled action-Hessian application for a quantized periodic character at
the V3.7 vacuum radius. This reuses the earlier Dirac certificate; it does
not introduce an assumed dispersion operator. -/
theorem quantizedActionHessianCertificate (L : ℕ) [NeZero L]
    (label : PeriodicCubicMomentum L) (position : UniformCell2)
    (component : Fin 2) (site : PeriodicCubicSite L)
    (testAmplitude : ℂ) :=
  periodic_c19_action_hessian_mode_force
    (L := L) (momentum := periodicQuantizedMomentum L label)
    19 (by norm_num) (periodicC19QuantizedMode L label)
    position component site testAmplitude

/-- The selected mode labels cover the complete finite periodic Fourier basis
exactly once. This is an application of Dirac's earlier basis theorem. -/
theorem finite_labels_bijective (L : ℕ) [NeZero L] :
    Function.Bijective (periodicQuantizedAddChar L) :=
  periodic_quantized_add_char_bijective L

/-- Each periodic lattice direction supplies exactly `L` possible labels. -/
theorem finite_label_count (L : ℕ) [NeZero L] :
    Fintype.card (PeriodicCubicMomentum L) = L ^ 3 := by
  simp [PeriodicCubicMomentum]

/-- Number of distinct periodic scalar C19 modes with native spatial
stiffness excess below the given threshold. Eigenvalue degeneracy is counted
by its independent Fourier characters, as Weyl's law requires. -/
def finiteSpectralCount (L : ℕ) [NeZero L] (threshold : ℝ) : ℕ :=
  (Finset.univ.filter fun label : PeriodicCubicMomentum L =>
    c19TransportSymbol (periodicQuantizedMomentum L label) ≤ threshold).card

theorem finite_spectral_count_le_total (L : ℕ) [NeZero L]
    (threshold : ℝ) : finiteSpectralCount L threshold ≤ L ^ 3 := by
  calc
    finiteSpectralCount L threshold ≤
        Fintype.card (PeriodicCubicMomentum L) := by
      unfold finiteSpectralCount
      simpa using Finset.card_le_card
        (Finset.filter_subset (s := (Finset.univ : Finset (PeriodicCubicMomentum L)))
          (p := fun label =>
            c19TransportSymbol (periodicQuantizedMomentum L label) ≤ threshold))
    _ = L ^ 3 := finite_label_count L

end
end WeylC19
