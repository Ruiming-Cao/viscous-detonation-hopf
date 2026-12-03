import Round2hTaylorArc
import Round2hTaylorPassage
import Round2hPhysicalMatching

noncomputable section
open Set
namespace HopfSpec.Round2hArcChain
open Round2hTrace Round2hTaylor Round2hTaylor.Arc671 PhysicalMatching
set_option maxRecDepth 32768
set_option maxHeartbeats 0

private theorem entry_check : ∀ s : Fin 32, ∀ k : Fin 4,
    containedCheck (saved s 0 k) (inlet (table s 0) k)=true := by decide +kernel
private theorem last_order : ∀ k : Fin 4,
    endpointQ centerRows 31 3 k.val 0 ≤ endpointQ centerRows 31 3 k.val 1 := by decide +kernel

private def cut (n : ℕ) : Set ProfilePoint :=
  if hn : n<32 then boxSet (saved ⟨n,hn⟩ 0) else boxSet (out 31)

private theorem next_cut (s : Fin 32) : boxSet (out s)=cut (s.val+1) := by
  unfold cut
  split_ifs with h
  · let i : Fin 31 := ⟨s.val,by omega⟩
    have he := center_chain i
    change code centerRows s.val 3=code centerRows (s.val+1) 0 at he
    funext k
    unfold out saved endpointQ endpointTick
    simp only [he]
  · have hs : s=31 := Fin.ext (by have := s.isLt; omega)
    simp [hs]

/-- The only assumptions are the actual thirty-two short physical passages.
    Their domains and codomains are the specific certified Taylor-table boxes. -/
theorem last_center_jump (pass : ∀ s : Fin 32,
    CoarseEuler.passage (1/128) (boxSet (inlet (table s 0))) (boxSet (out s))) :
    ∀ k : Fin 4, tailJumps PhysicalMatching.endpoint TransitionMatching.archivedCenters 255 k ∈
      Icc (QuadraticReport.cLo 255 k:ℝ) (QuadraticReport.cHi 255 k:ℝ) := by
  have step (n : ℕ) (hn : n<32) : CoarseEuler.passage (1/128) (cut n) (cut (n+1)) := by
    let s : Fin 32 := ⟨n,hn⟩
    rw [←next_cut s]
    intro x hx
    have mem : x∈boxSet (saved s 0) := by simpa [cut,hn,s] using hx
    exact pass s x (fun k => containedCheck_sound (entry_check s k) (mem k))
  have chain := CoarseEuler.chain (1/128) (by norm_num) cut 32 (by decide) step
  have initial : TransitionNodes.center 319∈cut 0 := by
    change ∀ k : Fin 4, encloses (saved 0 0 k) (TransitionNodes.center 319 k)
    intro k
    obtain ⟨a,b,_⟩ := frozen_entrance k
    simp only [saved,show (0:Fin 32).val=0 from rfl,a,b,hull,min_self,max_self,encloses,
      TransitionNodes.center,le_refl,and_self]
  obtain ⟨u,ui,ode,domain,fin⟩ := chain _ initial
  rw [show ((32:ℕ):ℝ)*(1/128)=1/4 by norm_num] at ode domain fin
  have same := PhysicalFlow.trajectory_of_solution (show PhysicalFlow.Valid _ u from ⟨ui,ode,domain⟩)
    (show (1/4:ℝ) ∈ Icc 0 (1/4) from ⟨by norm_num,le_rfl⟩)
  have src671 : TransitionMatching.archivedCenters (src 255)=TransitionNodes.center 319 :=
    TransitionMatching.archived_new 319
  have dst672 : TransitionMatching.archivedCenters (dst 255)=TransitionNodes.center 320 :=
    TransitionMatching.archived_new 320
  intro k
  change PhysicalFlow.trajectory (1/4) (TransitionMatching.archivedCenters (src 255)) k -
    TransitionMatching.archivedCenters (dst 255) k ∈ _
  rw [src671,dst672,same]
  apply center_report
  have last : encloses (saved 31 3 k) (u (1/4) k) := fin k
  simpa only [saved,show (31:Fin 32).val=31 from rfl,hull,min_eq_left (last_order k),
    max_eq_right (last_order k),encloses,Set.mem_Icc] using last
#print axioms last_center_jump
end HopfSpec.Round2hArcChain
