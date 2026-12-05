import Round2uBatch1976P0
import Round2uBatch1976P1
import Round2uBatch1976P2
import Round2uBatch1976P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1976S0N1536 : Budget r1976Packed 1976 r1976Den 0 1536 96 := @join r1976Packed 1976 r1976Den 0 768 768 48 48 r1976Part0 r1976Part1
private theorem r1976S1536N1172 : Budget r1976Packed 1976 r1976Den 1536 1172 249 := @join r1976Packed 1976 r1976Den 1536 768 404 224 25 r1976Part2 r1976Part3
private theorem r1976S0N2708 : Budget r1976Packed 1976 r1976Den 0 2708 345 := @join r1976Packed 1976 r1976Den 0 1536 1172 96 249 r1976S0N1536 r1976S1536N1172
theorem r1976 : (∑ j : Row, |coeff 1976 j|) ≤ 8/10^11 :=
  close_row 1976 (p:=r1976Packed) (d:=r1976Den) (b:=345) r1976Bits r1976Scale (by decide) r1976S0N2708
#print axioms r1976
end HopfSpec.MixedReport.FrozenRows.RowBatch
