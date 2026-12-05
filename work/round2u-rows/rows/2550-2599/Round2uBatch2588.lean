import Round2uBatch2588P0
import Round2uBatch2588P1
import Round2uBatch2588P2
import Round2uBatch2588P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2588S0N1536 : Budget r2588Packed 2588 r2588Den 0 1536 96 := @join r2588Packed 2588 r2588Den 0 768 768 48 48 r2588Part0 r2588Part1
private theorem r2588S1536N1172 : Budget r2588Packed 2588 r2588Den 1536 1172 615 := @join r2588Packed 2588 r2588Den 1536 768 404 48 567 r2588Part2 r2588Part3
private theorem r2588S0N2708 : Budget r2588Packed 2588 r2588Den 0 2708 711 := @join r2588Packed 2588 r2588Den 0 1536 1172 96 615 r2588S0N1536 r2588S1536N1172
theorem r2588 : (∑ j : Row, |coeff 2588 j|) ≤ 8/10^11 :=
  close_row 2588 (p:=r2588Packed) (d:=r2588Den) (b:=711) r2588Bits r2588Scale (by decide) r2588S0N2708
#print axioms r2588
end HopfSpec.MixedReport.FrozenRows.RowBatch
