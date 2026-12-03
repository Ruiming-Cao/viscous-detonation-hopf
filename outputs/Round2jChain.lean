import Round2iMixedBudget
import Round2hPhysicalStep

noncomputable section
open Set
namespace HopfSpec.Round2jChain
open PhysicalMatching PhysicalFlow Round2hTaylor

def index4 (i : Fin 4) : Fin 256 := ⟨48+i.val,by have := i.isLt; omega⟩
def global (i : Fin 256) : Fin 672 := ⟨416+i.val,by have := i.isLt; omega⟩

theorem source_center (i : Fin 256) : TransitionMatching.archivedCenters (src i)=
    TransitionNodes.center (arc i).castSucc := by
  convert TransitionMatching.archived_new (arc i).castSucc using 2
  apply Fin.ext
  change 416+i.val=352+(64+i.val)
  omega

theorem target_center (i : Fin 256) : TransitionMatching.archivedCenters (dst i)=
    TransitionNodes.center (arc i).succ := by
  convert TransitionMatching.archived_new (arc i).succ using 2
  apply Fin.ext
  change 417+i.val=352+(64+i.val+1)
  omega

theorem radius_eq (i : Fin 256) : FrozenMatching.nodeWeight (src i)=TransitionNodes.radius (arc i).castSucc := by
  unfold TransitionNodes.radius
  congr 1
  apply Fin.ext
  change 416+i.val=352+(64+i.val)
  omega

private theorem centerBox (i : Fin 256) : wholeBox i (TransitionMatching.archivedCenters (src i)) := by
  unfold wholeBox
  simp only [sub_self,norm_zero]
  exact (Rat.cast_nonneg.mpr (FrozenMatching.nodeWeight_pos _).le)

private theorem time_stop {N : ℕ} {h : ℝ} (hh : 0<h) (width : ((N:ℝ)+1)*h=1/4) (s : Fin (N+1)) :
    (s.val:ℝ)*h+h≤1/4 := by
  have hs : (s.val:ℝ)≤N := by exact_mod_cast Nat.le_of_lt_succ s.isLt
  linarith only [mul_le_mul_of_nonneg_right hs hh.le,width]

private theorem carry {N : ℕ} (P Q : Fin (N+1)→Prop) (start : P 0) (step : ∀ s,P s→Q s)
    (link : ∀ s : Fin N, Q s.castSucc→P s.succ) : Q (Fin.last N) := by
  have out (s : Fin (N+1)) : Q s := by
    induction s using Fin.induction with
    | zero => exact step 0 start
    | succ s ih => exact step s.succ (link s ih)
  exact out _

/-- Transfer a certified state-only passage to the particular genuine trajectory
translated to the substep. Uniqueness compares trajectories on the closed substep. -/
private theorem trueCenterStep (i : Fin 256) {h a : ℝ} (hh : 0<h) (ha : 0≤a) (endT : a+h≤1/4)
    {A O : Box} (pa : CoarseEuler.passage h (boxSet A) (boxSet O)) {x : ProfilePoint}
    (hx : wholeBox i x) (ent : trajectory a x∈boxSet A) : trajectory (a+h) x∈boxSet O := by
  obtain ⟨w,wi,dw,aw,fin⟩ := pa _ ent
  have admiss (s : ℝ) (hs : s∈Icc 0 h) : s+a∈Icc 0 (1/4:ℝ) := by
    constructor <;> linarith only [ha,endT,hs.1,hs.2]
  obtain ⟨near,_⟩ := all_quarters_derivative (global i) hx
  have tr := near.self_of_nhds
  have du : solvesOn (fun _=>baseField) (fun s => trajectory (s+a) x) 0 h := by
    intro s hs
    simpa only [Function.comp_def,id_eq,one_smul] using (tr.2.1 _ (admiss s hs)).scomp s
      (((hasDerivAt_id s).add_const a).hasDerivWithinAt (s:=Icc 0 h)) (fun t ht=>admiss t ht)
  have same := CoarseEuler.physical_unique hh.le du dw (fun t ht=>tr.2.2 _ (admiss t ht)) aw
    (by simpa only [zero_add] using wi.symm) (right_mem_Icc.mpr hh.le)
  change trajectory (h+a) x=w h at same
  simpa only [add_comm a h,same] using fin

/-- An arbitrary positive number of equal substeps, with any orders accepted by each
local passage. Only the first input and last output are used for the signed report. -/
theorem center_report (i : Fin 256) {N : ℕ} {h : ℝ} (hh : 0<h) (width : ((N:ℝ)+1)*h=1/4)
    (A O : Fin (N+1)→Box)
    (ini : ∀ k, encloses (A 0 k) (TransitionNodes.raw (arc i).castSucc k:ℝ))
    (link : ∀ s : Fin N, boxSet (O s.castSucc) ⊆ boxSet (A s.succ))
    (step : ∀ s, CoarseEuler.passage h (boxSet (A s)) (boxSet (O s)))
    (bound : ∀ k, MixedReport.central i k false≤(O (Fin.last N) k).fst-TransitionNodes.raw (arc i).succ k ∧
      (O (Fin.last N) k).snd-TransitionNodes.raw (arc i).succ k≤MixedReport.central i k true) :
    MixedReport.centerAt i := by
  let x := TransitionMatching.archivedCenters (src i)
  let t (s : Fin (N+1)) := (s.val:ℝ)*h
  have start : trajectory (t 0) x∈boxSet (A 0) := by
    have j := (physical_jet (global i) (centerBox i)).1
    have init := congrArg Prod.fst j
    change trajectory 0 x=x at init
    have t0 : t 0=0 := by simp [t]
    rw [t0,init]
    change TransitionMatching.archivedCenters (src i)∈_
    rw [source_center]
    exact ini
  have fin := carry (fun s=>trajectory (t s) x∈boxSet (A s)) (fun s=>trajectory (t s+h) x∈boxSet (O s))
    start (fun s=>trueCenterStep i hh (show 0≤t s from mul_nonneg (Nat.cast_nonneg _) hh.le) (time_stop hh width s) (step s) (centerBox i))
    (fun s p=>link s (by simpa [t,add_mul] using p))
  have et : t (Fin.last N)+h=1/4 := by simpa [t,add_mul] using width
  dsimp only at fin
  rw [et] at fin
  intro k
  have oh := fin k
  obtain ⟨lo,hi⟩ := bound k
  have l := (Rat.cast_le (K:=ℝ)).mpr lo
  have u := (Rat.cast_le (K:=ℝ)).mpr hi
  push_cast at l u
  change trajectory (1/4) x k-TransitionMatching.archivedCenters (dst i) k∈_
  rw [target_center]
  exact ⟨l.trans (sub_le_sub_right oh.1 _),(sub_le_sub_right oh.2 _).trans u⟩

/-- Single physical 20-dimensional passage used by any selected Taylor order. -/
def JetPass (i : Fin 256) (h : ℝ) (s : ℕ) (A O : Box) (D E : Fin 4→Box) : Prop :=
  ∀ x, wholeBox i x → jetBox A D (jetCurve x (s*h)) → jetBox O E (jetCurve x (s*h+h))

theorem jetPass_of_tables (i : Fin 256) {N : ℕ} (s : Fin (N+1)) {h : ℚ} (hh : 0<(h:ℝ))
    (width : ((N:ℝ)+1)*(h:ℝ)=1/4) {p : Parameters} (hp : Round2hTaylor.Valid p) {a b : Table}
    {ad bd : Fin 4→Table} {O : Box} {E : Fin 4→Box} {m k n : ℕ}
    (ca : dualCheck p a ad h m k n=true) (cb : dualCheck p b bd h m k (n+1)=true)
    (ct : strictJetCheck a b ad bd=true) (ec : endCheck a b O n=true) (ed : ∀ j,endCheck (ad j) (bd j) (E j) n=true) :
    JetPass i h s.val (inlet a) O (fun j=>inlet (ad j)) E := by
  intro x hx inp
  exact actual_jet_endpoint (global i) hx hp hh (by positivity) (time_stop hh width s) ca cb ct ec ed inp


/-- For any number of equal substeps, propagate all four columns of the same
ambient derivative from the identity. The step can use a different order at each index. -/
theorem derivative_report (i : Fin 256) {N : ℕ} {h : ℝ} (width : ((N:ℝ)+1)*h=1/4)
    (A O : Fin (N+1)→Box) (D E : Fin (N+1)→Fin 4→Box)
    (start : ∀ k, (A 0 k).fst ≤ TransitionNodes.raw (arc i).castSucc k-TransitionNodes.radius (arc i).castSucc ∧
      TransitionNodes.raw (arc i).castSucc k+TransitionNodes.radius (arc i).castSucc ≤ (A 0 k).snd)
    (unit : ∀ j k, (D 0 j k).fst ≤ (if j=k then 1 else 0) ∧ (if j=k then 1 else 0) ≤ (D 0 j k).snd)
    (link : ∀ s : Fin N, boxSet (O s.castSucc) ⊆ boxSet (A s.succ))
    (dlink : ∀ (s : Fin N) j, boxSet (E s.castSucc j) ⊆ boxSet (D s.succ j))
    (step : ∀ s : Fin (N+1), JetPass i h s.val (A s) (O s) (D s) (E s))
    (bound : ∀ k j, MixedReport.tangent i k j false ≤ (E (Fin.last N) j k).fst-TransitionNodes.rawBlock (arc i) k j ∧
      (E (Fin.last N) j k).snd-TransitionNodes.rawBlock (arc i) k j ≤ MixedReport.tangent i k j true) :
    MixedReport.derivativeAt i := by
  intro x hx
  let t (s : Fin (N+1)) := (s.val:ℝ)*h
  have ini : jetBox (A 0) (D 0) (jetCurve x (t 0)) := by
    have j := (physical_jet (global i) hx).1
    have t0 : t 0=0 := by simp [t]
    rw [t0,j]
    unfold wholeBox at hx
    rw [source_center,radius_eq] at hx
    constructor
    · intro k
      have delta := (norm_le_pi_norm (x-TransitionNodes.center (arc i).castSucc) k).trans hx
      change |x k-(TransitionNodes.raw (arc i).castSucc k:ℝ)|≤_ at delta
      have lo := (Rat.cast_le (K:=ℝ)).mpr (start k).1
      have hi := (Rat.cast_le (K:=ℝ)).mpr (start k).2
      push_cast at lo hi
      constructor <;> linarith only [lo,hi,(abs_le.mp delta).1,(abs_le.mp delta).2]
    · intro j k
      obtain ⟨lo,hi⟩ := unit j k
      have l := (Rat.cast_le (K:=ℝ)).mpr lo
      have u := (Rat.cast_le (K:=ℝ)).mpr hi
      by_cases eq : j=k <;> simp [PhysicalMatching.axis,eq,encloses] at l u ⊢ <;> exact ⟨l,u⟩
  have fin := carry (fun s=>jetBox (A s) (D s) (jetCurve x (t s)))
    (fun s=>jetBox (O s) (E s) (jetCurve x (t s+h))) ini (fun s=>step s x hx)
    (fun s prev=>by
      have glue : t s.succ=t s.castSucc+h := by simp [t,add_mul]
      dsimp only
      rw [glue]
      exact ⟨link s prev.1,fun j=>dlink s j (prev.2 j)⟩)
  have et : t (Fin.last N)+h=1/4 := by simpa [t,add_mul] using width
  dsimp only at fin
  rw [et] at fin
  intro k j
  have oh := fin.2 j k
  obtain ⟨lo,hi⟩ := bound k j
  have l := (Rat.cast_le (K:=ℝ)).mpr lo
  have u := (Rat.cast_le (K:=ℝ)).mpr hi
  push_cast at l u
  exact ⟨l.trans (sub_le_sub_right oh.1 _),(sub_le_sub_right oh.2 _).trans u⟩

#print axioms derivative_report
#print axioms center_report
#print axioms jetPass_of_tables
end HopfSpec.Round2jChain


