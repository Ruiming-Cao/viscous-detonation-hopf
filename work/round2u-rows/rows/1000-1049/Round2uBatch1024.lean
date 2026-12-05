import Round2uBatch1024P0
import Round2uBatch1024P1
import Round2uBatch1024P2
import Round2uBatch1024P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1024S0N1536 : Budget r1024Packed 1024 r1024Den 0 1536 502 := @join r1024Packed 1024 r1024Den 0 768 768 48 454 r1024Part0 r1024Part1
private theorem r1024S1536N1172 : Budget r1024Packed 1024 r1024Den 1536 1172 601 := @join r1024Packed 1024 r1024Den 1536 768 404 576 25 r1024Part2 r1024Part3
private theorem r1024S0N2708 : Budget r1024Packed 1024 r1024Den 0 2708 1103 := @join r1024Packed 1024 r1024Den 0 1536 1172 502 601 r1024S0N1536 r1024S1536N1172
theorem r1024 : (∑ j : Row, |coeff 1024 j|) ≤ 8/10^11 :=
  close_row 1024 (p:=r1024Packed) (d:=r1024Den) (b:=1103) r1024Bits r1024Scale (by decide) r1024S0N2708
#print axioms r1024
end HopfSpec.MixedReport.FrozenRows.RowBatch
