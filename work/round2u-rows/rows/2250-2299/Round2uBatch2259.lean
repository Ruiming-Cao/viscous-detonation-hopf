import Round2uBatch2259P0
import Round2uBatch2259P1
import Round2uBatch2259P2
import Round2uBatch2259P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2259S0N1536 : Budget r2259Packed 2259 r2259Den 0 1536 96 := @join r2259Packed 2259 r2259Den 0 768 768 48 48 r2259Part0 r2259Part1
private theorem r2259S1536N1172 : Budget r2259Packed 2259 r2259Den 1536 1172 152 := @join r2259Packed 2259 r2259Den 1536 768 404 110 42 r2259Part2 r2259Part3
private theorem r2259S0N2708 : Budget r2259Packed 2259 r2259Den 0 2708 248 := @join r2259Packed 2259 r2259Den 0 1536 1172 96 152 r2259S0N1536 r2259S1536N1172
theorem r2259 : (∑ j : Row, |coeff 2259 j|) ≤ 8/10^11 :=
  close_row 2259 (p:=r2259Packed) (d:=r2259Den) (b:=248) r2259Bits r2259Scale (by decide) r2259S0N2708
#print axioms r2259
end HopfSpec.MixedReport.FrozenRows.RowBatch
