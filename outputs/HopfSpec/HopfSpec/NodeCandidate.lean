import HopfSpec.TailBlock
noncomputable section
open Set Metric
namespace HopfSpec

/-- Physical increments of the right shooting node, relative to the burned
state at spatial coordinate -182. -/
def nodeCenter : ProfilePoint := ![-5551,-13298,22635,7374] / (fun _ => 10^36)
def nodeWidth : ℝ := 1/10^13
def nodeBox := closedBall nodeCenter nodeWidth

/-- Horner evaluation of left polynomial cell 290 in the archived 9a file.
Its four rows give the cubic, quadratic, linear and constant coefficients. -/
def nodePolynomial (t : ℝ) : ProfilePoint :=
  let s := t-6455159465897711/2^56
  let a : ProfilePoint := ![-6316466290638459/2^143,-7564965080253401/2^142,1609659082020863/2^139,8390469409087113/2^143]
  let b : ProfilePoint := ![-3486365150929157/2^147,-4175472393786541/2^146,444224592503371/2^142,4631108407963055/2^147]
  let c : ProfilePoint := ![-2612491731913225/2^152,-6257742166049079/2^152,5326042567719811/2^151,3470299839985769/2^152]
  let d : ProfilePoint := ![-3914896658431603/2^159,-2344353246742233/2^157,1995308348379045/2^156,5200347653298241/2^159]
  fun i => ((a i*s+b i)*s+c i)*s+d i

theorem node_center_rounding :
    (9/100 : ℝ) ∈ Icc (6455159465897711/2^56) (6485183463413515/2^56) ∧
    ‖nodePolynomial (9/100)-nodeCenter‖ ≤ 1/(2*10^36) := by
  constructor
  · constructor <;> norm_num
  · apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ) ≤ 1/(2*10^36))).mpr
    intro i
    fin_cases i <;> norm_num [nodePolynomial,nodeCenter,Real.norm_eq_abs]

theorem node_center_size : ‖nodeCenter‖ ≤ 3/10^32 := by
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ) ≤ 3/10^32)).mpr
  intro i
  fin_cases i <;> norm_num [nodeCenter,Real.norm_eq_abs]

theorem node_inner {x : ProfilePoint} (hx : ‖x‖ ≤ 9/10^14) : x ∈ ball nodeCenter nodeWidth := by
  rw [mem_ball,dist_eq_norm]
  exact (norm_sub_le _ _).trans_lt ((add_le_add hx node_center_size).trans_lt (by norm_num [nodeWidth]))

theorem node_outer {x : ProfilePoint} (hx : x ∈ nodeBox) : ‖x‖ ≤ 2/10^13 := by
  have h := mem_closedBall.mp hx
  rw [dist_eq_norm] at h
  have d := norm_add_le (x-nodeCenter) nodeCenter
  rw [sub_add_cancel] at d
  exact d.trans ((add_le_add h node_center_size).trans (by norm_num [nodeWidth]))

end HopfSpec
