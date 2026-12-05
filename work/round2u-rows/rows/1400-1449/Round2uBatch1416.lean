import Round2uBatch1416P0
import Round2uBatch1416P1
import Round2uBatch1416P2
import Round2uBatch1416P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1416S0N1536 : Budget r1416Packed 1416 r1416Den 0 1536 191 := @join r1416Packed 1416 r1416Den 0 768 768 48 143 r1416Part0 r1416Part1
private theorem r1416S1536N1172 : Budget r1416Packed 1416 r1416Den 1536 1172 610 := @join r1416Packed 1416 r1416Den 1536 768 404 585 25 r1416Part2 r1416Part3
private theorem r1416S0N2708 : Budget r1416Packed 1416 r1416Den 0 2708 801 := @join r1416Packed 1416 r1416Den 0 1536 1172 191 610 r1416S0N1536 r1416S1536N1172
theorem r1416 : (∑ j : Row, |coeff 1416 j|) ≤ 8/10^11 :=
  close_row 1416 (p:=r1416Packed) (d:=r1416Den) (b:=801) r1416Bits r1416Scale (by decide) r1416S0N2708
#print axioms r1416
end HopfSpec.MixedReport.FrozenRows.RowBatch
