import Round2uBatch2066P0
import Round2uBatch2066P1
import Round2uBatch2066P2
import Round2uBatch2066P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2066S0N1536 : Budget r2066Packed 2066 r2066Den 0 1536 96 := @join r2066Packed 2066 r2066Den 0 768 768 48 48 r2066Part0 r2066Part1
private theorem r2066S1536N1172 : Budget r2066Packed 2066 r2066Den 1536 1172 619 := @join r2066Packed 2066 r2066Den 1536 768 404 593 26 r2066Part2 r2066Part3
private theorem r2066S0N2708 : Budget r2066Packed 2066 r2066Den 0 2708 715 := @join r2066Packed 2066 r2066Den 0 1536 1172 96 619 r2066S0N1536 r2066S1536N1172
theorem r2066 : (∑ j : Row, |coeff 2066 j|) ≤ 8/10^11 :=
  close_row 2066 (p:=r2066Packed) (d:=r2066Den) (b:=715) r2066Bits r2066Scale (by decide) r2066S0N2708
#print axioms r2066
end HopfSpec.MixedReport.FrozenRows.RowBatch
