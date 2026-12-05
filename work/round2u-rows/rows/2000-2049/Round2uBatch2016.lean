import Round2uBatch2016P0
import Round2uBatch2016P1
import Round2uBatch2016P2
import Round2uBatch2016P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2016S0N1536 : Budget r2016Packed 2016 r2016Den 0 1536 96 := @join r2016Packed 2016 r2016Den 0 768 768 48 48 r2016Part0 r2016Part1
private theorem r2016S1536N1172 : Budget r2016Packed 2016 r2016Den 1536 1172 225 := @join r2016Packed 2016 r2016Den 1536 768 404 200 25 r2016Part2 r2016Part3
private theorem r2016S0N2708 : Budget r2016Packed 2016 r2016Den 0 2708 321 := @join r2016Packed 2016 r2016Den 0 1536 1172 96 225 r2016S0N1536 r2016S1536N1172
theorem r2016 : (∑ j : Row, |coeff 2016 j|) ≤ 8/10^11 :=
  close_row 2016 (p:=r2016Packed) (d:=r2016Den) (b:=321) r2016Bits r2016Scale (by decide) r2016S0N2708
#print axioms r2016
end HopfSpec.MixedReport.FrozenRows.RowBatch
