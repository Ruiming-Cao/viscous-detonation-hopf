import Round2uBatch0724P0
import Round2uBatch0724P1
import Round2uBatch0724P2
import Round2uBatch0724P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0724S0N1536 : Budget r0724Packed 724 r0724Den 0 1536 668 := @join r0724Packed 724 r0724Den 0 768 768 84 584 r0724Part0 r0724Part1
private theorem r0724S1536N1172 : Budget r0724Packed 724 r0724Den 1536 1172 576 := @join r0724Packed 724 r0724Den 1536 768 404 551 25 r0724Part2 r0724Part3
private theorem r0724S0N2708 : Budget r0724Packed 724 r0724Den 0 2708 1244 := @join r0724Packed 724 r0724Den 0 1536 1172 668 576 r0724S0N1536 r0724S1536N1172
theorem r0724 : (∑ j : Row, |coeff 724 j|) ≤ 8/10^11 :=
  close_row 724 (p:=r0724Packed) (d:=r0724Den) (b:=1244) r0724Bits r0724Scale (by decide) r0724S0N2708
#print axioms r0724
end HopfSpec.MixedReport.FrozenRows.RowBatch
