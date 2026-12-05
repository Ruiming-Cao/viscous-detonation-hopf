import Round2uBatch2585P0
import Round2uBatch2585P1
import Round2uBatch2585P2
import Round2uBatch2585P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2585S0N1536 : Budget r2585Packed 2585 r2585Den 0 1536 96 := @join r2585Packed 2585 r2585Den 0 768 768 48 48 r2585Part0 r2585Part1
private theorem r2585S1536N1172 : Budget r2585Packed 2585 r2585Den 1536 1172 2568 := @join r2585Packed 2585 r2585Den 1536 768 404 48 2520 r2585Part2 r2585Part3
private theorem r2585S0N2708 : Budget r2585Packed 2585 r2585Den 0 2708 2664 := @join r2585Packed 2585 r2585Den 0 1536 1172 96 2568 r2585S0N1536 r2585S1536N1172
theorem r2585 : (∑ j : Row, |coeff 2585 j|) ≤ 8/10^11 :=
  close_row 2585 (p:=r2585Packed) (d:=r2585Den) (b:=2664) r2585Bits r2585Scale (by decide) r2585S0N2708
#print axioms r2585
end HopfSpec.MixedReport.FrozenRows.RowBatch
