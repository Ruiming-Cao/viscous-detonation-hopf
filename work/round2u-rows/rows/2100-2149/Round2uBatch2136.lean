import Round2uBatch2136P0
import Round2uBatch2136P1
import Round2uBatch2136P2
import Round2uBatch2136P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2136S0N1536 : Budget r2136Packed 2136 r2136Den 0 1536 96 := @join r2136Packed 2136 r2136Den 0 768 768 48 48 r2136Part0 r2136Part1
private theorem r2136S1536N1172 : Budget r2136Packed 2136 r2136Den 1536 1172 128 := @join r2136Packed 2136 r2136Den 1536 768 404 103 25 r2136Part2 r2136Part3
private theorem r2136S0N2708 : Budget r2136Packed 2136 r2136Den 0 2708 224 := @join r2136Packed 2136 r2136Den 0 1536 1172 96 128 r2136S0N1536 r2136S1536N1172
theorem r2136 : (∑ j : Row, |coeff 2136 j|) ≤ 8/10^11 :=
  close_row 2136 (p:=r2136Packed) (d:=r2136Den) (b:=224) r2136Bits r2136Scale (by decide) r2136S0N2708
#print axioms r2136
end HopfSpec.MixedReport.FrozenRows.RowBatch
