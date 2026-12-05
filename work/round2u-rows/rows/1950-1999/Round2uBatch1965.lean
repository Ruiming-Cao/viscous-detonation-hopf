import Round2uBatch1965P0
import Round2uBatch1965P1
import Round2uBatch1965P2
import Round2uBatch1965P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1965S0N1536 : Budget r1965Packed 1965 r1965Den 0 1536 96 := @join r1965Packed 1965 r1965Den 0 768 768 48 48 r1965Part0 r1965Part1
private theorem r1965S1536N1172 : Budget r1965Packed 1965 r1965Den 1536 1172 603 := @join r1965Packed 1965 r1965Den 1536 768 404 578 25 r1965Part2 r1965Part3
private theorem r1965S0N2708 : Budget r1965Packed 1965 r1965Den 0 2708 699 := @join r1965Packed 1965 r1965Den 0 1536 1172 96 603 r1965S0N1536 r1965S1536N1172
theorem r1965 : (∑ j : Row, |coeff 1965 j|) ≤ 8/10^11 :=
  close_row 1965 (p:=r1965Packed) (d:=r1965Den) (b:=699) r1965Bits r1965Scale (by decide) r1965S0N2708
#print axioms r1965
end HopfSpec.MixedReport.FrozenRows.RowBatch
