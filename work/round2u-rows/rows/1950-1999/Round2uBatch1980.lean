import Round2uBatch1980P0
import Round2uBatch1980P1
import Round2uBatch1980P2
import Round2uBatch1980P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1980S0N1536 : Budget r1980Packed 1980 r1980Den 0 1536 96 := @join r1980Packed 1980 r1980Den 0 768 768 48 48 r1980Part0 r1980Part1
private theorem r1980S1536N1172 : Budget r1980Packed 1980 r1980Den 1536 1172 236 := @join r1980Packed 1980 r1980Den 1536 768 404 211 25 r1980Part2 r1980Part3
private theorem r1980S0N2708 : Budget r1980Packed 1980 r1980Den 0 2708 332 := @join r1980Packed 1980 r1980Den 0 1536 1172 96 236 r1980S0N1536 r1980S1536N1172
theorem r1980 : (∑ j : Row, |coeff 1980 j|) ≤ 8/10^11 :=
  close_row 1980 (p:=r1980Packed) (d:=r1980Den) (b:=332) r1980Bits r1980Scale (by decide) r1980S0N2708
#print axioms r1980
end HopfSpec.MixedReport.FrozenRows.RowBatch
