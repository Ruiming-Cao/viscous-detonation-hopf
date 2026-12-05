import Round2uBatch1450P0
import Round2uBatch1450P1
import Round2uBatch1450P2
import Round2uBatch1450P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1450S0N1536 : Budget r1450Packed 1450 r1450Den 0 1536 375 := @join r1450Packed 1450 r1450Den 0 768 768 48 327 r1450Part0 r1450Part1
private theorem r1450S1536N1172 : Budget r1450Packed 1450 r1450Den 1536 1172 2226 := @join r1450Packed 1450 r1450Den 1536 768 404 2200 26 r1450Part2 r1450Part3
private theorem r1450S0N2708 : Budget r1450Packed 1450 r1450Den 0 2708 2601 := @join r1450Packed 1450 r1450Den 0 1536 1172 375 2226 r1450S0N1536 r1450S1536N1172
theorem r1450 : (∑ j : Row, |coeff 1450 j|) ≤ 8/10^11 :=
  close_row 1450 (p:=r1450Packed) (d:=r1450Den) (b:=2601) r1450Bits r1450Scale (by decide) r1450S0N2708
#print axioms r1450
end HopfSpec.MixedReport.FrozenRows.RowBatch
