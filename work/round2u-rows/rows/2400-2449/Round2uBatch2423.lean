import Round2uBatch2423P0
import Round2uBatch2423P1
import Round2uBatch2423P2
import Round2uBatch2423P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2423S0N1536 : Budget r2423Packed 2423 r2423Den 0 1536 96 := @join r2423Packed 2423 r2423Den 0 768 768 48 48 r2423Part0 r2423Part1
private theorem r2423S1536N1172 : Budget r2423Packed 2423 r2423Den 1536 1172 886 := @join r2423Packed 2423 r2423Den 1536 768 404 48 838 r2423Part2 r2423Part3
private theorem r2423S0N2708 : Budget r2423Packed 2423 r2423Den 0 2708 982 := @join r2423Packed 2423 r2423Den 0 1536 1172 96 886 r2423S0N1536 r2423S1536N1172
theorem r2423 : (∑ j : Row, |coeff 2423 j|) ≤ 8/10^11 :=
  close_row 2423 (p:=r2423Packed) (d:=r2423Den) (b:=982) r2423Bits r2423Scale (by decide) r2423S0N2708
#print axioms r2423
end HopfSpec.MixedReport.FrozenRows.RowBatch
