import Round2sCold
noncomputable section
open Set Metric
open scoped BigOperators
namespace HopfSpec.VolumeFlow.Cold.Calc

def field (x : ProfilePoint) : ProfilePoint :=
  ![20*gasMomentum (x 0) (x 1),20*x 0*gasEnergy (x 0) (x 1) (x 2) 0,0,-20*(x 0)^2*x 3]

def a (x : ProfilePoint) := x 0-1
def c : ℝ := 623/50000
def m00 (x : ProfilePoint) := 20*c-40*a x
def m10 (x : ProfilePoint) := 20*(3/2*(a x)^2+(1-2*c)*a x-(x 1-freshEnergy)-c-31/50*(x 2-1))
def m11 (x : ProfilePoint) := -20*a x
def m12 (x : ProfilePoint) := -(62/5)*(x 0)
def m30 (x : ProfilePoint) := -40*x 0*x 3
def m33 (x : ProfilePoint) := 20*(1-(x 0)^2)
def S (x : ProfilePoint) : Matrix (Fin 4) (Fin 4) ℝ :=
  ![![m00 x,-4,0,0],![m10 x,m11 x,m12 x,0],![0,0,20,0],![m30 x,0,0,m33 x]]

theorem smooth (x : ProfilePoint) : DifferentiableAt ℝ field x := by
  apply differentiableAt_pi.mpr
  intro i; fin_cases i <;> simp [field,gasMomentum,gasEnergy] <;> fun_prop

theorem shifted (x h : ProfilePoint) : fderiv ℝ field x h + 20 • h = (S x).mulVec h := by
  let u := fun t : ℝ => x+t • h
  have du : HasDerivAt u h 0 := by
    simpa [u] using (hasDerivAt_const (0:ℝ) x).add ((hasDerivAt_id (0:ℝ)).smul_const h)
  have d := hasDerivAt_pi.mp du
  have dx : HasDerivAt (fun t => field (u t)) (fderiv ℝ field x h) 0 :=
    (show HasFDerivAt field (fderiv ℝ field x) (u 0) by simpa [u] using (smooth x).hasFDerivAt).comp_hasDerivAt 0 du
  have dd := hasDerivAt_pi.mp dx
  have f0 := ((((d 0).mul ((d 0).sub_const 1)).add (((d 1).sub ((d 0).const_mul freshEnergy)).const_mul gammaG)).neg).const_mul 20
  have eng := ((((((d 0).sub_const 1).pow 2).div_const 2).sub ((d 1).sub_const freshEnergy)).sub
    (((d 0).sub_const 1).const_mul (gammaG*freshEnergy))).sub (((d 2).sub_const 1).const_mul heat)
  have f1 := (((d 0).const_mul 20).mul eng)
  have f3 := ((((d 0).pow 2).const_mul (-20)).mul (d 3))
  funext i
  fin_cases i
  · have e := (dd 0).unique f0
    simp only [u,zero_smul,add_zero,Pi.add_apply,Pi.smul_apply,smul_eq_mul] at e
    simp [S,Matrix.mulVec,dotProduct,Fin.sum_univ_four,m00,a,c,e, gammaG,freshEnergy]
    ring
  · have e := (dd 1).unique (by simpa only [field,gasEnergy,Matrix.cons_val_one,Matrix.cons_val_zero,add_zero] using f1)
    simp only [u,zero_smul,add_zero,Pi.add_apply,Pi.smul_apply,smul_eq_mul] at e
    simp [S,Matrix.mulVec,dotProduct,Fin.sum_univ_four,m10,m11,m12,a,c,e,heat,gammaG,freshEnergy]
    ring
  · have e := (dd 2).unique (hasDerivAt_const (0:ℝ) (0:ℝ))
    simp [S,Matrix.mulVec,dotProduct,Fin.sum_univ_four,e]
  · have e := (dd 3).unique f3
    simp only [u,zero_smul,add_zero,Pi.add_apply,Pi.smul_apply,smul_eq_mul] at e
    simp [S,Matrix.mulVec,dotProduct,Fin.sum_univ_four,m30,m33,e]
    ring
end HopfSpec.VolumeFlow.Cold.Calc
