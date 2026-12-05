import Round2uBatch1766P0
import Round2uBatch1766P1
import Round2uBatch1766P2
import Round2uBatch1766P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1766S0N1536 : Budget r1766Packed 1766 r1766Den 0 1536 96 := @join r1766Packed 1766 r1766Den 0 768 768 48 48 r1766Part0 r1766Part1
private theorem r1766S1536N1172 : Budget r1766Packed 1766 r1766Den 1536 1172 1533 := @join r1766Packed 1766 r1766Den 1536 768 404 1507 26 r1766Part2 r1766Part3
private theorem r1766S0N2708 : Budget r1766Packed 1766 r1766Den 0 2708 1629 := @join r1766Packed 1766 r1766Den 0 1536 1172 96 1533 r1766S0N1536 r1766S1536N1172
theorem r1766 : (∑ j : Row, |coeff 1766 j|) ≤ 8/10^11 :=
  close_row 1766 (p:=r1766Packed) (d:=r1766Den) (b:=1629) r1766Bits r1766Scale (by decide) r1766S0N2708
#print axioms r1766
end HopfSpec.MixedReport.FrozenRows.RowBatch
