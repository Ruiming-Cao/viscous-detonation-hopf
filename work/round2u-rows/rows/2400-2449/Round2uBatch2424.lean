import Round2uBatch2424P0
import Round2uBatch2424P1
import Round2uBatch2424P2
import Round2uBatch2424P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2424S0N1536 : Budget r2424Packed 2424 r2424Den 0 1536 96 := @join r2424Packed 2424 r2424Den 0 768 768 48 48 r2424Part0 r2424Part1
private theorem r2424S1536N1172 : Budget r2424Packed 2424 r2424Den 1536 1172 581 := @join r2424Packed 2424 r2424Den 1536 768 404 48 533 r2424Part2 r2424Part3
private theorem r2424S0N2708 : Budget r2424Packed 2424 r2424Den 0 2708 677 := @join r2424Packed 2424 r2424Den 0 1536 1172 96 581 r2424S0N1536 r2424S1536N1172
theorem r2424 : (∑ j : Row, |coeff 2424 j|) ≤ 8/10^11 :=
  close_row 2424 (p:=r2424Packed) (d:=r2424Den) (b:=677) r2424Bits r2424Scale (by decide) r2424S0N2708
#print axioms r2424
end HopfSpec.MixedReport.FrozenRows.RowBatch
