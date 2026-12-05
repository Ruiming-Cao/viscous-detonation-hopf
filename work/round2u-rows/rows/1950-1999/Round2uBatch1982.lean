import Round2uBatch1982P0
import Round2uBatch1982P1
import Round2uBatch1982P2
import Round2uBatch1982P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1982S0N1536 : Budget r1982Packed 1982 r1982Den 0 1536 96 := @join r1982Packed 1982 r1982Den 0 768 768 48 48 r1982Part0 r1982Part1
private theorem r1982S1536N1172 : Budget r1982Packed 1982 r1982Den 1536 1172 840 := @join r1982Packed 1982 r1982Den 1536 768 404 814 26 r1982Part2 r1982Part3
private theorem r1982S0N2708 : Budget r1982Packed 1982 r1982Den 0 2708 936 := @join r1982Packed 1982 r1982Den 0 1536 1172 96 840 r1982S0N1536 r1982S1536N1172
theorem r1982 : (∑ j : Row, |coeff 1982 j|) ≤ 8/10^11 :=
  close_row 1982 (p:=r1982Packed) (d:=r1982Den) (b:=936) r1982Bits r1982Scale (by decide) r1982S0N2708
#print axioms r1982
end HopfSpec.MixedReport.FrozenRows.RowBatch
