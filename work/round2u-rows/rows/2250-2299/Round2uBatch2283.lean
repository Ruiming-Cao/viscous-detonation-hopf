import Round2uBatch2283P0
import Round2uBatch2283P1
import Round2uBatch2283P2
import Round2uBatch2283P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2283S0N1536 : Budget r2283Packed 2283 r2283Den 0 1536 96 := @join r2283Packed 2283 r2283Den 0 768 768 48 48 r2283Part0 r2283Part1
private theorem r2283S1536N1172 : Budget r2283Packed 2283 r2283Den 1536 1172 183 := @join r2283Packed 2283 r2283Den 1536 768 404 116 67 r2283Part2 r2283Part3
private theorem r2283S0N2708 : Budget r2283Packed 2283 r2283Den 0 2708 279 := @join r2283Packed 2283 r2283Den 0 1536 1172 96 183 r2283S0N1536 r2283S1536N1172
theorem r2283 : (∑ j : Row, |coeff 2283 j|) ≤ 8/10^11 :=
  close_row 2283 (p:=r2283Packed) (d:=r2283Den) (b:=279) r2283Bits r2283Scale (by decide) r2283S0N2708
#print axioms r2283
end HopfSpec.MixedReport.FrozenRows.RowBatch
