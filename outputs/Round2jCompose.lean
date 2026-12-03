import Round2jArcLinks
import Round2jArcBounds
import Round2jChain

noncomputable section
namespace HopfSpec.Round2jCertified
open Round2jChain Round2jArc Round2hTaylor PhysicalMatching

theorem center_of_checks (i : Fin 4)
    (point : ∀ s,check physical (cTable i s 0) (1/32) 16 64 13=true)
    (tube : ∀ s,check physical (cTable i s 1) (1/32) 16 64 14=true) : MixedReport.centerAt (index4 i) := by
  apply center_report (N:=7) (h:=1/32) (index4 i) (by norm_num) (by norm_num)
    (fun s=>cState i s 0) (fun s=>cState i s 3)
  · intro k
    obtain ⟨a,b⟩ := cStart i k
    exact ⟨(Rat.cast_le (K:=ℝ)).mpr a,(Rat.cast_le (K:=ℝ)).mpr b⟩
  · intro s x hx k
    rw [←cLink i s k]
    exact hx k
  · intro s
    have p := certified_passage physical_valid (by norm_num : 0<(↑(1/32:ℚ):ℝ))
      (point s) (tube s) (cTube i s) (cEnd i s)
    simpa only [cInlet,Rat.cast_div,Rat.cast_one,Rat.cast_ofNat] using p
  · exact cReport i

theorem derivative_of_checks (i : Fin 4)
    (point : ∀ s,dualCheck physical (table i s 0) (dir i s 0) (1/32) 16 64 11=true)
    (tube : ∀ s,dualCheck physical (table i s 1) (dir i s 1) (1/32) 16 64 12=true) :
    MixedReport.derivativeAt (index4 i) := by
  apply derivative_report (N:=7) (h:=1/32) (index4 i) (by norm_num)
    (fun s=>state i s 0) (fun s=>state i s 3) (fun s=>columns i s 0) (fun s=>columns i s 3)
  · exact vStart i
  · exact idStart i
  · intro s x hx k
    rw [←vLink i s k]
    exact hx k
  · intro s j x hx k
    rw [←dLink i s j k]
    exact hx k
  · intro s
    have p := jetPass_of_tables (N:=7) (index4 i) s (by norm_num : 0<(↑(1/32:ℚ):ℝ))
      (by norm_num) physical_valid (point s) (tube s) (strict i s) (end_state i s) (end_columns i s)
    simpa only [inlet_state,inlet_columns,Rat.cast_div,Rat.cast_one,Rat.cast_ofNat] using p
  · exact dReport i

#print axioms center_of_checks
#print axioms derivative_of_checks
end HopfSpec.Round2jCertified
