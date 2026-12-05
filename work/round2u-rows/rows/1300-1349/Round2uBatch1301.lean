import Round2uBatch1301P0
import Round2uBatch1301P1
import Round2uBatch1301P2
import Round2uBatch1301P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1301S0N1536 : Budget r1301Packed 1301 r1301Den 0 1536 549 := @join r1301Packed 1301 r1301Den 0 768 768 48 501 r1301Part0 r1301Part1
private theorem r1301S1536N1172 : Budget r1301Packed 1301 r1301Den 1536 1172 1406 := @join r1301Packed 1301 r1301Den 1536 768 404 1381 25 r1301Part2 r1301Part3
private theorem r1301S0N2708 : Budget r1301Packed 1301 r1301Den 0 2708 1955 := @join r1301Packed 1301 r1301Den 0 1536 1172 549 1406 r1301S0N1536 r1301S1536N1172
theorem r1301 : (∑ j : Row, |coeff 1301 j|) ≤ 8/10^11 :=
  close_row 1301 (p:=r1301Packed) (d:=r1301Den) (b:=1955) r1301Bits r1301Scale (by decide) r1301S0N2708
#print axioms r1301
end HopfSpec.MixedReport.FrozenRows.RowBatch
