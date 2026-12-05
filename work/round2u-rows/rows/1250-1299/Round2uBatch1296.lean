import Round2uBatch1296P0
import Round2uBatch1296P1
import Round2uBatch1296P2
import Round2uBatch1296P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1296S0N1536 : Budget r1296Packed 1296 r1296Den 0 1536 277 := @join r1296Packed 1296 r1296Den 0 768 768 48 229 r1296Part0 r1296Part1
private theorem r1296S1536N1172 : Budget r1296Packed 1296 r1296Den 1536 1172 613 := @join r1296Packed 1296 r1296Den 1536 768 404 588 25 r1296Part2 r1296Part3
private theorem r1296S0N2708 : Budget r1296Packed 1296 r1296Den 0 2708 890 := @join r1296Packed 1296 r1296Den 0 1536 1172 277 613 r1296S0N1536 r1296S1536N1172
theorem r1296 : (∑ j : Row, |coeff 1296 j|) ≤ 8/10^11 :=
  close_row 1296 (p:=r1296Packed) (d:=r1296Den) (b:=890) r1296Bits r1296Scale (by decide) r1296S0N2708
#print axioms r1296
end HopfSpec.MixedReport.FrozenRows.RowBatch
