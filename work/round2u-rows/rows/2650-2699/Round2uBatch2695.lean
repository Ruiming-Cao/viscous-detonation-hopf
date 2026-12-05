import Round2uBatch2695P0
import Round2uBatch2695P1
import Round2uBatch2695P2
import Round2uBatch2695P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2695S0N1536 : Budget r2695Packed 2695 r2695Den 0 1536 96 := @join r2695Packed 2695 r2695Den 0 768 768 48 48 r2695Part0 r2695Part1
private theorem r2695S1536N1172 : Budget r2695Packed 2695 r2695Den 1536 1172 2177 := @join r2695Packed 2695 r2695Den 1536 768 404 48 2129 r2695Part2 r2695Part3
private theorem r2695S0N2708 : Budget r2695Packed 2695 r2695Den 0 2708 2273 := @join r2695Packed 2695 r2695Den 0 1536 1172 96 2177 r2695S0N1536 r2695S1536N1172
theorem r2695 : (∑ j : Row, |coeff 2695 j|) ≤ 8/10^11 :=
  close_row 2695 (p:=r2695Packed) (d:=r2695Den) (b:=2273) r2695Bits r2695Scale (by decide) r2695S0N2708
#print axioms r2695
end HopfSpec.MixedReport.FrozenRows.RowBatch
