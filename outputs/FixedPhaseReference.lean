import HopfSpec.MatrixBounds
import HopfSpec.ShootingCertificate
import Mathlib.LinearAlgebra.Matrix.ToLin

noncomputable section
open scoped BigOperators
namespace HopfSpec.FixedPhaseReference

abbrev Vec := Fin 5 → ℝ
abbrev Mat (K : Type) := Matrix (Fin 5) (Fin 5) K

/-- Reference in the two left and three right tangent coordinates used by the numerical probe. -/
def reference : Mat ℚ := fun i j => (!![(-86137), (-28914), 61045, (-3285), 79137;
    47884, (-27225), 78259, 17900, (-59625);
    (-11770), 91314, (-8635), 69529, 9547;
    12207, (-9192), 8629, (-69531), (-9542);
    (-86137), (-28914), 0, 0, 0] : Mat ℚ) i j / 100000

private def pre : Mat ℚ := fun i j => (!![0, (-3), (-40950), (-40950), (-116304);
    (-1), 9, 121993, 121993, 625;
    61045, 78263, 44136, 61400, (-14868);
    (-3284), 17894, (-13093), (-152152), (-6542);
    79137, (-59628), (-34590), (-53678), (-115166)] : Mat ℚ) i j / 100000

private def band (i j : Fin 5) : QInterval :=
  ⟨(reference i j-1/64,reference i j+1/64),by linarith⟩
private def rBox (i j : Fin 5) : QInterval := NonemptyInterval.pure (pre i j)
private def realPre : Mat ℝ := fun i j => pre i j
private theorem rmem (i j : Fin 5) : encloses (rBox i j) (realPre i j) := ⟨le_rfl,le_rfl⟩

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
private theorem checks :
    rowErrorCheck rBox (0 : Mat ℚ) (7/2)=true ∧
    rowErrorCheck (productBox rBox band) (1 : Mat ℚ) (3/10)=true := by decide +kernel

/-- A target for validated tangent frames. No placement of the actual tangent spaces
in this box is assumed elsewhere or asserted by this certificate. -/
theorem invertible_of_entry_error (M : Mat ℝ) (inside : ∀ i j, |M i j-(reference i j:ℝ)|≤1/64) :
    Function.Bijective M.mulVec ∧ ∀ v : Vec, ‖v‖≤5*‖M.mulVec v‖ := by
  have mm i j : encloses (band i j) (M i j) := by
    change ((reference i j-1/64:ℚ):ℝ)≤M i j ∧ M i j≤((reference i j+1/64:ℚ):ℝ)
    push_cast; exact ⟨by linarith only [(abs_le.mp (inside i j)).1],by linarith only [(abs_le.mp (inside i j)).2]⟩
  have pm i j : encloses (productBox rBox band i j) ((realPre*M) i j) :=
    sumBox_sound _ _ (fun k => boxMul_sound (rmem i k) (mm k j))
  have preB (v : Vec) : ‖realPre.mulVec v‖≤(7/2)*‖v‖ := by
    apply (pi_norm_le_iff_of_nonneg (by positivity)).2
    intro i
    have a := rowErrorCheck_sound checks.1 rmem v (norm_nonneg v) (norm_le_pi_norm v) i
    simpa [Matrix.mulVec,dotProduct] using a
  have idcast : (fun i j : Fin 5 => (((1 : Mat ℚ) i j):ℝ))=(1 : Mat ℝ) := by
    ext i j; by_cases h : i=j <;> simp [Matrix.one_apply,h]
  have low (v : Vec) : ‖v‖≤5*‖M.mulVec v‖ := by
    have err : ‖(realPre*M).mulVec v-v‖≤(3/10)*‖v‖ := by
      apply (pi_norm_le_iff_of_nonneg (by positivity)).2
      intro i
      have a := rowErrorCheck_sound checks.2 pm v (norm_nonneg v) (norm_le_pi_norm v) i
      rw [idcast,Matrix.one_mulVec] at a
      change |(realPre*M).mulVec v i-v i| ≤ (3/10:ℝ)*‖v‖
      simpa only [Rat.cast_div,Rat.cast_ofNat] using a
    rw [←Matrix.mulVec_mulVec] at err
    have t := norm_sub_norm_le v (realPre.mulVec (M.mulVec v))
    rw [norm_sub_rev] at t
    linarith only [t,err,preB (M.mulVec v)]
  have inj : Function.Injective M.mulVec := by
    intro v w eqn
    have h := low (v-w)
    rw [Matrix.mulVec_sub,eqn,sub_self,norm_zero,mul_zero] at h
    exact sub_eq_zero.mp (norm_le_zero_iff.mp h)
  exact ⟨⟨inj,(LinearMap.injective_iff_surjective (f := M.mulVecLin)).mp inj⟩,low⟩

#print axioms invertible_of_entry_error
end HopfSpec.FixedPhaseReference
