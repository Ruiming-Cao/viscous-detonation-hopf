import Round2uBatch1924P0
import Round2uBatch1924P1
import Round2uBatch1924P2
import Round2uBatch1924P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1924S0N1536 : Budget r1924Packed 1924 r1924Den 0 1536 96 := @join r1924Packed 1924 r1924Den 0 768 768 48 48 r1924Part0 r1924Part1
private theorem r1924S1536N1172 : Budget r1924Packed 1924 r1924Den 1536 1172 278 := @join r1924Packed 1924 r1924Den 1536 768 404 253 25 r1924Part2 r1924Part3
private theorem r1924S0N2708 : Budget r1924Packed 1924 r1924Den 0 2708 374 := @join r1924Packed 1924 r1924Den 0 1536 1172 96 278 r1924S0N1536 r1924S1536N1172
theorem r1924 : (∑ j : Row, |coeff 1924 j|) ≤ 8/10^11 :=
  close_row 1924 (p:=r1924Packed) (d:=r1924Den) (b:=374) r1924Bits r1924Scale (by decide) r1924S0N2708
#print axioms r1924
end HopfSpec.MixedReport.FrozenRows.RowBatch
