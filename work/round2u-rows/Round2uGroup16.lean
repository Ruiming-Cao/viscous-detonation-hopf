import Round2uBatch0512
import Round2uBatch0513
import Round2uBatch0514
import Round2uBatch0515
import Round2uBatch0516
import Round2uBatch0517
import Round2uBatch0518
import Round2uBatch0519
import Round2uBatch0520
import Round2uBatch0521
import Round2uBatch0522
import Round2uBatch0523
import Round2uBatch0524
import Round2uBatch0525
import Round2uBatch0526
import Round2uBatch0527
import Round2uBatch0528
import Round2uBatch0529
import Round2uBatch0530
import Round2uBatch0531
import Round2uBatch0532
import Round2uBatch0533
import Round2uBatch0534
import Round2uBatch0535
import Round2uBatch0536
import Round2uBatch0537
import Round2uBatch0538
import Round2uBatch0539
import Round2uBatch0540
import Round2uBatch0541
import Round2uBatch0542
import Round2uBatch0543
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch
theorem group16 (t : Fin 32) : (∑ j : Row, |coeff (⟨(32*16+t.val)%2708,Nat.mod_lt _ (by decide)⟩:Row) j|) ≤ 8/10^11 := by
  fin_cases t
  · exact r0512
  · exact r0513
  · exact r0514
  · exact r0515
  · exact r0516
  · exact r0517
  · exact r0518
  · exact r0519
  · exact r0520
  · exact r0521
  · exact r0522
  · exact r0523
  · exact r0524
  · exact r0525
  · exact r0526
  · exact r0527
  · exact r0528
  · exact r0529
  · exact r0530
  · exact r0531
  · exact r0532
  · exact r0533
  · exact r0534
  · exact r0535
  · exact r0536
  · exact r0537
  · exact r0538
  · exact r0539
  · exact r0540
  · exact r0541
  · exact r0542
  · exact r0543
end HopfSpec.MixedReport.FrozenRows.RowBatch
