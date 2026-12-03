import Round2qDataRows00
import Round2qDataRows42
namespace HopfSpec.MixedReport.LastRow
theorem first_last_pair (t : Fin 64) : good (FrozenMatching.leftGroupRow 0 t) ∧ good (FrozenMatching.leftGroupRow 42 t) :=
  ⟨batch00 t,batch42 t⟩
#print axioms first_last_pair
end HopfSpec.MixedReport.LastRow
