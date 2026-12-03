import Round2nTaylor
import Round2nChecks
import Round2nArcBounds
import Round2nArcLinks

noncomputable section
namespace HopfSpec.Round2nCertified
open Round2nArc

private def data (i : Fin 2) : TaylorArc.Data 7 :=
  ⟨fun _ => 13,fun _ => 9,cTable i,table i,dir i,cState i,state i,columns i⟩

/-- The quarter beginning at each of the global nodes 505 and 506. -/
theorem two (i : Fin 2) : MixedReport.centerAt (index2 i) ∧ MixedReport.derivativeAt (index2 i) :=
  TaylorArc.report (N := 7) (index2 i) (h := 1/32) (by norm_num) (by norm_num) (data i)
    ⟨cStart i,vStart i,idStart i,cLink i,vLink i,dLink i,cReport i,dReport i,cInlet i,
      cTube i,cEnd i,inlet_state i,inlet_columns i,strict i,end_state i,end_columns i⟩
    ⟨center_point i,center_tube i,variation_point i,variation_tube i⟩

#print axioms two
end HopfSpec.Round2nCertified
