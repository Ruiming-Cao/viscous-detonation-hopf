import Round2uBatch2027P0
import Round2uBatch2027P1
import Round2uBatch2027P2
import Round2uBatch2027P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2027S0N1536 : Budget r2027Packed 2027 r2027Den 0 1536 96 := @join r2027Packed 2027 r2027Den 0 768 768 48 48 r2027Part0 r2027Part1
private theorem r2027S1536N1172 : Budget r2027Packed 2027 r2027Den 1536 1172 323 := @join r2027Packed 2027 r2027Den 1536 768 404 298 25 r2027Part2 r2027Part3
private theorem r2027S0N2708 : Budget r2027Packed 2027 r2027Den 0 2708 419 := @join r2027Packed 2027 r2027Den 0 1536 1172 96 323 r2027S0N1536 r2027S1536N1172
theorem r2027 : (∑ j : Row, |coeff 2027 j|) ≤ 8/10^11 :=
  close_row 2027 (p:=r2027Packed) (d:=r2027Den) (b:=419) r2027Bits r2027Scale (by decide) r2027S0N2708
#print axioms r2027
end HopfSpec.MixedReport.FrozenRows.RowBatch
