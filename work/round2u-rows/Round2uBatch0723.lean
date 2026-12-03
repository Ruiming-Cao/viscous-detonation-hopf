import Round2uBatch0723P0
import Round2uBatch0723P1
import Round2uBatch0723P2
import Round2uBatch0723P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0723S0N1536 : Budget r0723Packed 723 r0723Den 0 1536 907 := @join r0723Packed 723 r0723Den 0 768 768 139 768 r0723Part0 r0723Part1
private theorem r0723S1536N1172 : Budget r0723Packed 723 r0723Den 1536 1172 807 := @join r0723Packed 723 r0723Den 1536 768 404 782 25 r0723Part2 r0723Part3
private theorem r0723S0N2708 : Budget r0723Packed 723 r0723Den 0 2708 1714 := @join r0723Packed 723 r0723Den 0 1536 1172 907 807 r0723S0N1536 r0723S1536N1172
theorem r0723 : (∑ j : Row, |coeff 723 j|) ≤ 8/10^11 :=
  close_row 723 (p:=r0723Packed) (d:=r0723Den) (b:=1714) r0723Bits r0723Scale (by decide) r0723S0N2708
#print axioms r0723
end HopfSpec.MixedReport.FrozenRows.RowBatch
