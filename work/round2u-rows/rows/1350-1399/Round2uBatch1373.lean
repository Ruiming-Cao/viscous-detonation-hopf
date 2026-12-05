import Round2uBatch1373P0
import Round2uBatch1373P1
import Round2uBatch1373P2
import Round2uBatch1373P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1373S0N1536 : Budget r1373Packed 1373 r1373Den 0 1536 424 := @join r1373Packed 1373 r1373Den 0 768 768 48 376 r1373Part0 r1373Part1
private theorem r1373S1536N1172 : Budget r1373Packed 1373 r1373Den 1536 1172 1417 := @join r1373Packed 1373 r1373Den 1536 768 404 1392 25 r1373Part2 r1373Part3
private theorem r1373S0N2708 : Budget r1373Packed 1373 r1373Den 0 2708 1841 := @join r1373Packed 1373 r1373Den 0 1536 1172 424 1417 r1373S0N1536 r1373S1536N1172
theorem r1373 : (∑ j : Row, |coeff 1373 j|) ≤ 8/10^11 :=
  close_row 1373 (p:=r1373Packed) (d:=r1373Den) (b:=1841) r1373Bits r1373Scale (by decide) r1373S0N2708
#print axioms r1373
end HopfSpec.MixedReport.FrozenRows.RowBatch
