import Round2uBatch0884P0
import Round2uBatch0884P1
import Round2uBatch0884P2
import Round2uBatch0884P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0884S0N1536 : Budget r0884Packed 884 r0884Den 0 1536 558 := @join r0884Packed 884 r0884Den 0 768 768 48 510 r0884Part0 r0884Part1
private theorem r0884S1536N1172 : Budget r0884Packed 884 r0884Den 1536 1172 633 := @join r0884Packed 884 r0884Den 1536 768 404 608 25 r0884Part2 r0884Part3
private theorem r0884S0N2708 : Budget r0884Packed 884 r0884Den 0 2708 1191 := @join r0884Packed 884 r0884Den 0 1536 1172 558 633 r0884S0N1536 r0884S1536N1172
theorem r0884 : (∑ j : Row, |coeff 884 j|) ≤ 8/10^11 :=
  close_row 884 (p:=r0884Packed) (d:=r0884Den) (b:=1191) r0884Bits r0884Scale (by decide) r0884S0N2708
#print axioms r0884
end HopfSpec.MixedReport.FrozenRows.RowBatch
