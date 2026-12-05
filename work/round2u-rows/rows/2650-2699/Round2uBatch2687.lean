import Round2uBatch2687P0
import Round2uBatch2687P1
import Round2uBatch2687P2
import Round2uBatch2687P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2687S0N1536 : Budget r2687Packed 2687 r2687Den 0 1536 96 := @join r2687Packed 2687 r2687Den 0 768 768 48 48 r2687Part0 r2687Part1
private theorem r2687S1536N1172 : Budget r2687Packed 2687 r2687Den 1536 1172 1019 := @join r2687Packed 2687 r2687Den 1536 768 404 48 971 r2687Part2 r2687Part3
private theorem r2687S0N2708 : Budget r2687Packed 2687 r2687Den 0 2708 1115 := @join r2687Packed 2687 r2687Den 0 1536 1172 96 1019 r2687S0N1536 r2687S1536N1172
theorem r2687 : (∑ j : Row, |coeff 2687 j|) ≤ 8/10^11 :=
  close_row 2687 (p:=r2687Packed) (d:=r2687Den) (b:=1115) r2687Bits r2687Scale (by decide) r2687S0N2708
#print axioms r2687
end HopfSpec.MixedReport.FrozenRows.RowBatch
