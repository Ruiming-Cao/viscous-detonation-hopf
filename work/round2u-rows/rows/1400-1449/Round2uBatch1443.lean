import Round2uBatch1443P0
import Round2uBatch1443P1
import Round2uBatch1443P2
import Round2uBatch1443P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1443S0N1536 : Budget r1443Packed 1443 r1443Den 0 1536 242 := @join r1443Packed 1443 r1443Den 0 768 768 48 194 r1443Part0 r1443Part1
private theorem r1443S1536N1172 : Budget r1443Packed 1443 r1443Den 1536 1172 789 := @join r1443Packed 1443 r1443Den 1536 768 404 764 25 r1443Part2 r1443Part3
private theorem r1443S0N2708 : Budget r1443Packed 1443 r1443Den 0 2708 1031 := @join r1443Packed 1443 r1443Den 0 1536 1172 242 789 r1443S0N1536 r1443S1536N1172
theorem r1443 : (∑ j : Row, |coeff 1443 j|) ≤ 8/10^11 :=
  close_row 1443 (p:=r1443Packed) (d:=r1443Den) (b:=1031) r1443Bits r1443Scale (by decide) r1443S0N2708
#print axioms r1443
end HopfSpec.MixedReport.FrozenRows.RowBatch
