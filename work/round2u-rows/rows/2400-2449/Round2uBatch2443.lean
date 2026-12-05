import Round2uBatch2443P0
import Round2uBatch2443P1
import Round2uBatch2443P2
import Round2uBatch2443P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2443S0N1536 : Budget r2443Packed 2443 r2443Den 0 1536 96 := @join r2443Packed 2443 r2443Den 0 768 768 48 48 r2443Part0 r2443Part1
private theorem r2443S1536N1172 : Budget r2443Packed 2443 r2443Den 1536 1172 1445 := @join r2443Packed 2443 r2443Den 1536 768 404 48 1397 r2443Part2 r2443Part3
private theorem r2443S0N2708 : Budget r2443Packed 2443 r2443Den 0 2708 1541 := @join r2443Packed 2443 r2443Den 0 1536 1172 96 1445 r2443S0N1536 r2443S1536N1172
theorem r2443 : (∑ j : Row, |coeff 2443 j|) ≤ 8/10^11 :=
  close_row 2443 (p:=r2443Packed) (d:=r2443Den) (b:=1541) r2443Bits r2443Scale (by decide) r2443S0N2708
#print axioms r2443
end HopfSpec.MixedReport.FrozenRows.RowBatch
