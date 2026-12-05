import Round2uBatch1830P0
import Round2uBatch1830P1
import Round2uBatch1830P2
import Round2uBatch1830P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1830S0N1536 : Budget r1830Packed 1830 r1830Den 0 1536 96 := @join r1830Packed 1830 r1830Den 0 768 768 48 48 r1830Part0 r1830Part1
private theorem r1830S1536N1172 : Budget r1830Packed 1830 r1830Den 1536 1172 1332 := @join r1830Packed 1830 r1830Den 1536 768 404 1307 25 r1830Part2 r1830Part3
private theorem r1830S0N2708 : Budget r1830Packed 1830 r1830Den 0 2708 1428 := @join r1830Packed 1830 r1830Den 0 1536 1172 96 1332 r1830S0N1536 r1830S1536N1172
theorem r1830 : (∑ j : Row, |coeff 1830 j|) ≤ 8/10^11 :=
  close_row 1830 (p:=r1830Packed) (d:=r1830Den) (b:=1428) r1830Bits r1830Scale (by decide) r1830S0N2708
#print axioms r1830
end HopfSpec.MixedReport.FrozenRows.RowBatch
