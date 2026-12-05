import Round2uBatch2533P0
import Round2uBatch2533P1
import Round2uBatch2533P2
import Round2uBatch2533P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2533S0N1536 : Budget r2533Packed 2533 r2533Den 0 1536 96 := @join r2533Packed 2533 r2533Den 0 768 768 48 48 r2533Part0 r2533Part1
private theorem r2533S1536N1172 : Budget r2533Packed 2533 r2533Den 1536 1172 3583 := @join r2533Packed 2533 r2533Den 1536 768 404 48 3535 r2533Part2 r2533Part3
private theorem r2533S0N2708 : Budget r2533Packed 2533 r2533Den 0 2708 3679 := @join r2533Packed 2533 r2533Den 0 1536 1172 96 3583 r2533S0N1536 r2533S1536N1172
theorem r2533 : (∑ j : Row, |coeff 2533 j|) ≤ 8/10^11 :=
  close_row 2533 (p:=r2533Packed) (d:=r2533Den) (b:=3679) r2533Bits r2533Scale (by decide) r2533S0N2708
#print axioms r2533
end HopfSpec.MixedReport.FrozenRows.RowBatch
