import Round2oAssembly
import TailArc524Geometry
import TailArc524Checks

namespace HopfSpec.TailArc524
open TailAssembly

private def cInput : CenterData 7 := ⟨fun _ => 13,cTable,cState⟩
private def vInput : VariationData 7 := ⟨fun _ => 9,table,dir,state,columns⟩

theorem physical : MixedReport.centerAt arcIdx ∧ MixedReport.derivativeAt arcIdx :=
  ⟨TailAssembly.center (N:=7) arcIdx (h:=1/32) (by norm_num) (by norm_num) cInput
    ⟨cStart,cLink,cReport,cInlet,cTube,cEnd,center_point,center_tube⟩,
   TailAssembly.variation (N:=7) arcIdx (h:=1/32) (by norm_num) (by norm_num) vInput
    ⟨vStart,idStart,vLink,dLink,dReport,inlet_state,inlet_columns,strict,end_state,end_columns,
      variation_point,variation_tube⟩⟩

#print axioms physical
end HopfSpec.TailArc524
