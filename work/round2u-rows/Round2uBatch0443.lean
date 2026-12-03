import Round2uBatch0443P0
import Round2uBatch0443P1
import Round2uBatch0443P2
import Round2uBatch0443P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0443S0N1536 : Budget r0443Packed 443 r0443Den 0 1536 1173 := @join r0443Packed 443 r0443Den 0 768 768 391 782 r0443Part0 r0443Part1
private theorem r0443S1536N1172 : Budget r0443Packed 443 r0443Den 1536 1172 791 := @join r0443Packed 443 r0443Den 1536 768 404 766 25 r0443Part2 r0443Part3
private theorem r0443S0N2708 : Budget r0443Packed 443 r0443Den 0 2708 1964 := @join r0443Packed 443 r0443Den 0 1536 1172 1173 791 r0443S0N1536 r0443S1536N1172
theorem r0443 : (∑ j : Row, |coeff 443 j|) ≤ 8/10^11 :=
  close_row 443 (p:=r0443Packed) (d:=r0443Den) (b:=1964) r0443Bits r0443Scale (by decide) r0443S0N2708
#print axioms r0443
end HopfSpec.MixedReport.FrozenRows.RowBatch
