import Round2uBatch2614P0
import Round2uBatch2614P1
import Round2uBatch2614P2
import Round2uBatch2614P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2614S0N1536 : Budget r2614Packed 2614 r2614Den 0 1536 96 := @join r2614Packed 2614 r2614Den 0 768 768 48 48 r2614Part0 r2614Part1
private theorem r2614S1536N1172 : Budget r2614Packed 2614 r2614Den 1536 1172 3451 := @join r2614Packed 2614 r2614Den 1536 768 404 48 3403 r2614Part2 r2614Part3
private theorem r2614S0N2708 : Budget r2614Packed 2614 r2614Den 0 2708 3547 := @join r2614Packed 2614 r2614Den 0 1536 1172 96 3451 r2614S0N1536 r2614S1536N1172
theorem r2614 : (∑ j : Row, |coeff 2614 j|) ≤ 8/10^11 :=
  close_row 2614 (p:=r2614Packed) (d:=r2614Den) (b:=3547) r2614Bits r2614Scale (by decide) r2614S0N2708
#print axioms r2614
end HopfSpec.MixedReport.FrozenRows.RowBatch
