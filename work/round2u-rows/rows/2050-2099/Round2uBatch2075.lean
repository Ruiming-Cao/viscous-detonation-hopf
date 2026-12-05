import Round2uBatch2075P0
import Round2uBatch2075P1
import Round2uBatch2075P2
import Round2uBatch2075P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2075S0N1536 : Budget r2075Packed 2075 r2075Den 0 1536 96 := @join r2075Packed 2075 r2075Den 0 768 768 48 48 r2075Part0 r2075Part1
private theorem r2075S1536N1172 : Budget r2075Packed 2075 r2075Den 1536 1172 263 := @join r2075Packed 2075 r2075Den 1536 768 404 238 25 r2075Part2 r2075Part3
private theorem r2075S0N2708 : Budget r2075Packed 2075 r2075Den 0 2708 359 := @join r2075Packed 2075 r2075Den 0 1536 1172 96 263 r2075S0N1536 r2075S1536N1172
theorem r2075 : (∑ j : Row, |coeff 2075 j|) ≤ 8/10^11 :=
  close_row 2075 (p:=r2075Packed) (d:=r2075Den) (b:=359) r2075Bits r2075Scale (by decide) r2075S0N2708
#print axioms r2075
end HopfSpec.MixedReport.FrozenRows.RowBatch
