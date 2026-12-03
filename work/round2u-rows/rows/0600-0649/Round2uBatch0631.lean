import Round2uBatch0631P0
import Round2uBatch0631P1
import Round2uBatch0631P2
import Round2uBatch0631P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0631S0N1536 : Budget r0631Packed 631 r0631Den 0 1536 983 := @join r0631Packed 631 r0631Den 0 768 768 211 772 r0631Part0 r0631Part1
private theorem r0631S1536N1172 : Budget r0631Packed 631 r0631Den 1536 1172 813 := @join r0631Packed 631 r0631Den 1536 768 404 788 25 r0631Part2 r0631Part3
private theorem r0631S0N2708 : Budget r0631Packed 631 r0631Den 0 2708 1796 := @join r0631Packed 631 r0631Den 0 1536 1172 983 813 r0631S0N1536 r0631S1536N1172
theorem r0631 : (∑ j : Row, |coeff 631 j|) ≤ 8/10^11 :=
  close_row 631 (p:=r0631Packed) (d:=r0631Den) (b:=1796) r0631Bits r0631Scale (by decide) r0631S0N2708
#print axioms r0631
end HopfSpec.MixedReport.FrozenRows.RowBatch
