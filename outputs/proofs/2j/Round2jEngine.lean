import Round2iCache
namespace HopfSpec.Round2jEngine
open Round2iFast Round2hTaylor Round2hTaylor.FractionBox

def sq (u : FT) := prod (u.x 0) (u.x 0)
def dsq (u v : FT) := (jmF (u.x 0,v.x 0) (u.x 0,v.x 0)).2
def lookup (N : ℕ) (w fallback : FS) : FS := fun n=>if n<N then w n else fallback n
theorem lookup_eq {N w f} (h : ∀ i : Fin N,w i.val=f i.val) : lookup N w f=f := by
  funext k
  unfold lookup
  split
  · rename_i hk; exact h ⟨k,hk⟩
  · rfl

def bc (p : Parameters) (u : FT) (w : FS) (h : ℚ) (limit n : ℕ) :=
  Round2iArc.baseWith p u (lookup limit w (sq u)) h n

def dc (p : Parameters) (u v : FT) (w z : FS) (h : ℚ) (limit n : ℕ) :=
  Round2iArc.tangentWith p u v (lookup limit w (sq u)) (lookup limit z (dsq u v)) h n

theorem bc_eq {p u w h limit n} (hc : ∀ i : Fin limit,w i.val = sq u i.val) :
    bc p u w h limit n = Round2hTaylor.stepCheck p u.view h n := by
  have eqn : Round2iArc.rhsWith p u (sq u) n=FractionBox.rhs p u.x u.b n := by
    funext i; fin_cases i <;> rfl
  rw [bc,lookup_eq hc,←baseStep_view]
  simp only [Round2iArc.baseWith,baseStep,eqn]

theorem dc_eq {p u v w z h limit n} (hc : ∀ i : Fin limit,w i.val=sq u i.val)
    (hd : ∀ i : Fin limit,z i.val=dsq u v i.val) :
    dc p u v w z h limit n = dirStepCheck p u.view v.view h n := by
  rw [dc,lookup_eq hc,lookup_eq hd,←tangentStep_view]
  rfl

theorem base_verified {p u w h limit m k N}
    (sqw : ∀ i : Fin limit,w i.val=sq u i.val) (init : initialCheck p u.view m k=true)
    (steps : ∀ i : Fin N,bc p u w h limit i.val=true) : Round2hTaylor.check p u.view h m k N=true := by
  simp only [Round2hTaylor.check,Bool.and_eq_true,decide_eq_true_eq]
  exact ⟨init,fun i=>(bc_eq sqw).symm ▸ steps i⟩

theorem dual_verified {p : Parameters} {u : FT} {v : Fin 4 → FT} {w : FS} {z : Fin 4 → FS} {h limit m k N}
    (sqw : ∀ i : Fin limit,w i.val=sq u i.val)
    (dsqw : ∀ j,∀ i : Fin limit,z j i.val=dsq u (v j) i.val)
    (base : Round2hTaylor.check p u.view h m k N=true)
    (init : ∀ j,dirInitialCheck u.view (v j).view=true)
    (steps : ∀ i : Fin N,∀ j,dc p u (v j) w (z j) h limit i.val=true) :
    dualCheck p u.view (fun j=>(v j).view) h m k N=true := by
  simp only [dualCheck,Bool.and_eq_true,decide_eq_true_eq]
  exact ⟨base,fun j=>⟨init j,fun i=>(dc_eq sqw (dsqw j)).symm ▸ steps i j⟩⟩

#print axioms base_verified
#print axioms dual_verified
end HopfSpec.Round2jEngine
