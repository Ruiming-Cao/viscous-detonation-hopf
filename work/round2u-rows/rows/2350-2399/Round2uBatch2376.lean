import Round2uBatch2376P0
import Round2uBatch2376P1
import Round2uBatch2376P2
import Round2uBatch2376P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2376S0N1536 : Budget r2376Packed 2376 r2376Den 0 1536 96 := @join r2376Packed 2376 r2376Den 0 768 768 48 48 r2376Part0 r2376Part1
private theorem r2376S1536N1172 : Budget r2376Packed 2376 r2376Den 1536 1172 352 := @join r2376Packed 2376 r2376Den 1536 768 404 48 304 r2376Part2 r2376Part3
private theorem r2376S0N2708 : Budget r2376Packed 2376 r2376Den 0 2708 448 := @join r2376Packed 2376 r2376Den 0 1536 1172 96 352 r2376S0N1536 r2376S1536N1172
theorem r2376 : (∑ j : Row, |coeff 2376 j|) ≤ 8/10^11 :=
  close_row 2376 (p:=r2376Packed) (d:=r2376Den) (b:=448) r2376Bits r2376Scale (by decide) r2376S0N2708
#print axioms r2376
end HopfSpec.MixedReport.FrozenRows.RowBatch
