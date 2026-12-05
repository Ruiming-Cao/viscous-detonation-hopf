import Round2uBatch1709P0
import Round2uBatch1709P1
import Round2uBatch1709P2
import Round2uBatch1709P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1709S0N1536 : Budget r1709Packed 1709 r1709Den 0 1536 96 := @join r1709Packed 1709 r1709Den 0 768 768 48 48 r1709Part0 r1709Part1
private theorem r1709S1536N1172 : Budget r1709Packed 1709 r1709Den 1536 1172 955 := @join r1709Packed 1709 r1709Den 1536 768 404 930 25 r1709Part2 r1709Part3
private theorem r1709S0N2708 : Budget r1709Packed 1709 r1709Den 0 2708 1051 := @join r1709Packed 1709 r1709Den 0 1536 1172 96 955 r1709S0N1536 r1709S1536N1172
theorem r1709 : (∑ j : Row, |coeff 1709 j|) ≤ 8/10^11 :=
  close_row 1709 (p:=r1709Packed) (d:=r1709Den) (b:=1051) r1709Bits r1709Scale (by decide) r1709S0N2708
#print axioms r1709
end HopfSpec.MixedReport.FrozenRows.RowBatch
