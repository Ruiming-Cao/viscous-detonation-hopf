import Round2uBatch1631P0
import Round2uBatch1631P1
import Round2uBatch1631P2
import Round2uBatch1631P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1631S0N1536 : Budget r1631Packed 1631 r1631Den 0 1536 96 := @join r1631Packed 1631 r1631Den 0 768 768 48 48 r1631Part0 r1631Part1
private theorem r1631S1536N1172 : Budget r1631Packed 1631 r1631Den 1536 1172 777 := @join r1631Packed 1631 r1631Den 1536 768 404 752 25 r1631Part2 r1631Part3
private theorem r1631S0N2708 : Budget r1631Packed 1631 r1631Den 0 2708 873 := @join r1631Packed 1631 r1631Den 0 1536 1172 96 777 r1631S0N1536 r1631S1536N1172
theorem r1631 : (∑ j : Row, |coeff 1631 j|) ≤ 8/10^11 :=
  close_row 1631 (p:=r1631Packed) (d:=r1631Den) (b:=873) r1631Bits r1631Scale (by decide) r1631S0N2708
#print axioms r1631
end HopfSpec.MixedReport.FrozenRows.RowBatch
