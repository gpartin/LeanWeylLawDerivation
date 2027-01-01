module

public import LeanWeylLawDerivation.CutoffExistence
public import Mathlib.Analysis.BoxIntegral.UnitPartition
public import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls

/-!
# The three-dimensional unit ball used by the Weyl count

The full continuum box spectrum is indexed by integer triples. The unit
Euclidean ball is represented in the same coordinate space, with its volume
transported from Mathlib's Euclidean-space measure. No action coefficient
or spectral multiplicity is selected here.
-/

@[expose] public section

namespace WeylC19

open MeasureTheory Metric
noncomputable section

#check tendsto_card_div_pow_atTop_volume
#check PiLp.volume_preserving_toLp
#check EuclideanSpace.volume_closedBall_fin_three

/-- The Euclidean unit ball in the coordinate space used by integer triples. -/
def unitIntegerBall : Set (Fin 3 → ℝ) :=
  (PiLp.toLp 2) ⁻¹' (closedBall (0 : EuclideanSpace ℝ (Fin 3)) 1)

/-- The coordinate ball has the ordinary three-dimensional Euclidean volume. -/
theorem unit_integer_ball_volume :
    volume.real unitIntegerBall = Real.pi * 4 / 3 := by
  have hmeasure :
      volume unitIntegerBall =
        volume (closedBall (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
    exact (PiLp.volume_preserving_toLp (Fin 3)).measure_preimage
      measurableSet_closedBall.nullMeasurableSet
  change (volume unitIntegerBall).toReal = _
  rw [hmeasure]
  simp only [EuclideanSpace.volume_closedBall_fin_three, ENNReal.ofReal_one,
    one_pow, one_mul]
  rw [ENNReal.toReal_ofReal (by positivity : 0 ≤ Real.pi * 4 / 3)]

end
end WeylC19
