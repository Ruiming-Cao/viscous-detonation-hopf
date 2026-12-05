import Round2uBatch2287P0
import Round2uBatch2287P1
import Round2uBatch2287P2
import Round2uBatch2287P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2287S0N1536 : Budget r2287Packed 2287 r2287Den 0 1536 96 := @join r2287Packed 2287 r2287Den 0 768 768 48 48 r2287Part0 r2287Part1
private theorem r2287S1536N1172 : Budget r2287Packed 2287 r2287Den 1536 1172 176 := @join r2287Packed 2287 r2287Den 1536 768 404 112 64 r2287Part2 r2287Part3
private theorem r2287S0N2708 : Budget r2287Packed 2287 r2287Den 0 2708 272 := @join r2287Packed 2287 r2287Den 0 1536 1172 96 176 r2287S0N1536 r2287S1536N1172
theorem r2287 : (∑ j : Row, |coeff 2287 j|) ≤ 8/10^11 :=
  close_row 2287 (p:=r2287Packed) (d:=r2287Den) (b:=272) r2287Bits r2287Scale (by decide) r2287S0N2708
#print axioms r2287
end HopfSpec.MixedReport.FrozenRows.RowBatch
