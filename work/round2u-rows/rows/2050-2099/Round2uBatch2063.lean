import Round2uBatch2063P0
import Round2uBatch2063P1
import Round2uBatch2063P2
import Round2uBatch2063P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2063S0N1536 : Budget r2063Packed 2063 r2063Den 0 1536 96 := @join r2063Packed 2063 r2063Den 0 768 768 48 48 r2063Part0 r2063Part1
private theorem r2063S1536N1172 : Budget r2063Packed 2063 r2063Den 1536 1172 264 := @join r2063Packed 2063 r2063Den 1536 768 404 239 25 r2063Part2 r2063Part3
private theorem r2063S0N2708 : Budget r2063Packed 2063 r2063Den 0 2708 360 := @join r2063Packed 2063 r2063Den 0 1536 1172 96 264 r2063S0N1536 r2063S1536N1172
theorem r2063 : (∑ j : Row, |coeff 2063 j|) ≤ 8/10^11 :=
  close_row 2063 (p:=r2063Packed) (d:=r2063Den) (b:=360) r2063Bits r2063Scale (by decide) r2063S0N2708
#print axioms r2063
end HopfSpec.MixedReport.FrozenRows.RowBatch
