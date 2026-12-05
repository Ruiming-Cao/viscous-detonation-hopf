import Round2uBatch2008P0
import Round2uBatch2008P1
import Round2uBatch2008P2
import Round2uBatch2008P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2008S0N1536 : Budget r2008Packed 2008 r2008Den 0 1536 96 := @join r2008Packed 2008 r2008Den 0 768 768 48 48 r2008Part0 r2008Part1
private theorem r2008S1536N1172 : Budget r2008Packed 2008 r2008Den 1536 1172 228 := @join r2008Packed 2008 r2008Den 1536 768 404 203 25 r2008Part2 r2008Part3
private theorem r2008S0N2708 : Budget r2008Packed 2008 r2008Den 0 2708 324 := @join r2008Packed 2008 r2008Den 0 1536 1172 96 228 r2008S0N1536 r2008S1536N1172
theorem r2008 : (∑ j : Row, |coeff 2008 j|) ≤ 8/10^11 :=
  close_row 2008 (p:=r2008Packed) (d:=r2008Den) (b:=324) r2008Bits r2008Scale (by decide) r2008S0N2708
#print axioms r2008
end HopfSpec.MixedReport.FrozenRows.RowBatch
