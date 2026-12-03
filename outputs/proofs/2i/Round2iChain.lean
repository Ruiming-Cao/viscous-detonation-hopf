import Round2hStrict671
import Round2hPhysicalMatching

noncomputable section
open Set
namespace HopfSpec.Round2iChain
open Round2hTaylor Round2hTrace PhysicalMatching PhysicalFlow

def state (s : Fin 32) (phase : ℕ) : Box := fun k=>Round2hStrict671.stage s phase k.val
def columns (s : Fin 32) (phase : ℕ) (j : Fin 4) : Box :=
  fun k=>Round2hStrict671.stage s phase (tangentColumn k j)
abbrev time (s : Fin 32) : ℝ := (s.val:ℝ)*(1/128)

def Pass (s : Fin 32) := ∀ x, wholeBox 255 x →
  jetBox (state s 0) (columns s 0) (jetCurve x (time s)) →
  jetBox (state s 3) (columns s 3) (jetCurve x (time s+1/128))

private theorem entrance {x : ProfilePoint} (hx : wholeBox 255 x) : Entrance 671 x := hx

private theorem initial {x : ProfilePoint} (hx : wholeBox 255 x) :
    jetBox (state 0 0) (columns 0 0) (jetCurve x (time 0)) := by
  have eqt : time 0=0 := by norm_num [time]
  rw [eqt,(physical_jet 671 (entrance hx)).1]
  have eqn : TransitionMatching.archivedCenters (src 255)=TransitionNodes.center 319 :=
    TransitionMatching.archived_new 319
  unfold wholeBox at hx
  rw [eqn] at hx
  constructor
  · intro k
    have b := (norm_le_pi_norm (x-TransitionNodes.center 319) k).trans hx
    change |x k-(TransitionNodes.raw 319 k:ℝ)|≤(TransitionNodes.radius 319:ℝ) at b
    obtain ⟨_,_,lo,hi⟩ := frozen_entrance k
    have r := (TransitionNodes.radius_pos 319).le
    have ord : TransitionNodes.raw 319 k-TransitionNodes.radius 319≤
        TransitionNodes.raw 319 k+TransitionNodes.radius 319 := by linarith only [r]
    simp only [state,Round2hStrict671.stage,Round2hStrict671.hull,show (0:Fin 32).val=0 from rfl,
      lo,hi,min_eq_left ord,max_eq_right ord,encloses,Rat.cast_sub,Rat.cast_add]
    constructor <;> linarith only [(abs_le.mp b).1,(abs_le.mp b).2]
  · intro j k
    obtain ⟨a,b⟩ := unit_initial_columns k j
    simp only [columns,Round2hStrict671.stage,Round2hStrict671.hull,show (0:Fin 32).val=0 from rfl,
      a,b,min_self,max_self,encloses,PhysicalMatching.axis]
    by_cases e : k=j
    · subst j; simp
    · simp [e,Ne.symm e]

private theorem next_stage (s : Fin 31) (k : ℕ) :
    Round2hStrict671.stage s.castSucc 3 k=Round2hStrict671.stage s.succ 0 k := by
  unfold Round2hStrict671.stage endpointQ endpointTick
  simp only [show s.castSucc.val=s.val from rfl,Fin.val_succ,tangent_chain s]

private theorem full {x : ProfilePoint} (hx : wholeBox 255 x) (steps : ∀ s, Pass s) :
    ∀ s : Fin 32, jetBox (state s 3) (columns s 3) (jetCurve x (time s+1/128)) := by
  intro s
  induction s using Fin.induction with
  | zero => exact steps 0 x hx (initial hx)
  | succ s ih =>
    apply steps s.succ x hx
    have tm : time s.succ=time s.castSucc+1/128 := by simp [time,add_mul]
    have st : state s.succ 0=state s.castSucc 3 := funext fun k=>(next_stage s k.val).symm
    have co : columns s.succ 0=columns s.castSucc 3 := funext fun j=>funext fun k=>
      (next_stage s (tangentColumn k j)).symm
    simpa only [tm,st,co] using ih

set_option maxRecDepth 32768 in
set_option maxHeartbeats 0 in
private theorem ordered : ∀ k j : Fin 4,
    endpointQ tangentRows 31 3 (tangentColumn k j) 0≤endpointQ tangentRows 31 3 (tangentColumn k j) 1 := by
  decide +kernel

theorem final_report (steps : ∀ s, Pass s) (x : ProfilePoint) (hx : wholeBox 255 x) (k j : Fin 4) :
    matrixError (fderiv ℝ endpoint x) 255 k j∈Icc (QuadraticReport.vLo 255 k j:ℝ) (QuadraticReport.vHi 255 k j:ℝ) := by
  have endt : time 31+1/128=1/4 := by change (31:ℝ)*(1/128)+1/128=1/4; norm_num
  have last := (full hx steps 31).2 j k
  rw [endt] at last
  apply tangent_report k j
  simpa only [columns,Round2hStrict671.stage,Round2hStrict671.hull,show (31:Fin 32).val=31 from rfl,
    min_eq_left (ordered k j),max_eq_right (ordered k j),encloses,mem_Icc] using last

/-- The 32-step chaining exposes only finite table conditions at each physical substep. -/
theorem pass_of_tables (s : Fin 32) {p : Parameters} (hp : Round2hTaylor.Valid p) {a b : Table}
    {ad bd : Fin 4→Table} {m k n : ℕ}
    (ca : dualCheck p a ad (1/128) m k n=true) (cb : dualCheck p b bd (1/128) m k (n+1)=true)
    (ct : strictJetCheck a b ad bd=true) (ec : endCheck a b (state s 3) n=true)
    (ed : ∀ j,endCheck (ad j) (bd j) (columns s 3 j) n=true)
    (st : inlet a=state s 0) (dt : ∀ j,inlet (ad j)=columns s 0 j) : Pass s := by
  intro x hx inp
  have hi := s.isLt
  have bound : (s.val:ℝ)≤31 := by exact_mod_cast (show s.val≤31 by omega)
  have good : time s+(↑(1/128:ℚ):ℝ)≤1/4 := by
    push_cast; unfold time; linarith only [bound]
  have ini : jetBox (inlet a) (fun j=>inlet (ad j)) (jetCurve x (time s)) := by
    simpa only [st,dt] using inp
  simpa only [Rat.cast_div,Rat.cast_one,Rat.cast_ofNat] using
    actual_jet_endpoint 671 (entrance hx) hp (by norm_num : 0<(↑(1/128:ℚ):ℝ))
      (t₀:=time s) (by unfold time; positivity) good ca cb ct ec ed ini

#print axioms pass_of_tables
#print axioms final_report
end HopfSpec.Round2iChain

