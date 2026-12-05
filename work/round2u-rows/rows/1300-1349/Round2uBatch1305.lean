import Round2uBatch1305P0
import Round2uBatch1305P1
import Round2uBatch1305P2
import Round2uBatch1305P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1305S0N1536 : Budget r1305Packed 1305 r1305Den 0 1536 584 := @join r1305Packed 1305 r1305Den 0 768 768 48 536 r1305Part0 r1305Part1
private theorem r1305S1536N1172 : Budget r1305Packed 1305 r1305Den 1536 1172 1398 := @join r1305Packed 1305 r1305Den 1536 768 404 1373 25 r1305Part2 r1305Part3
private theorem r1305S0N2708 : Budget r1305Packed 1305 r1305Den 0 2708 1982 := @join r1305Packed 1305 r1305Den 0 1536 1172 584 1398 r1305S0N1536 r1305S1536N1172
theorem r1305 : (∑ j : Row, |coeff 1305 j|) ≤ 8/10^11 :=
  close_row 1305 (p:=r1305Packed) (d:=r1305Den) (b:=1982) r1305Bits r1305Scale (by decide) r1305S0N2708
#print axioms r1305
end HopfSpec.MixedReport.FrozenRows.RowBatch
