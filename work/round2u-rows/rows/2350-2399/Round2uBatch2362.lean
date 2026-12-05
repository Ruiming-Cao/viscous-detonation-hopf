import Round2uBatch2362P0
import Round2uBatch2362P1
import Round2uBatch2362P2
import Round2uBatch2362P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2362S0N1536 : Budget r2362Packed 2362 r2362Den 0 1536 96 := @join r2362Packed 2362 r2362Den 0 768 768 48 48 r2362Part0 r2362Part1
private theorem r2362S1536N1172 : Budget r2362Packed 2362 r2362Den 1536 1172 848 := @join r2362Packed 2362 r2362Den 1536 768 404 48 800 r2362Part2 r2362Part3
private theorem r2362S0N2708 : Budget r2362Packed 2362 r2362Den 0 2708 944 := @join r2362Packed 2362 r2362Den 0 1536 1172 96 848 r2362S0N1536 r2362S1536N1172
theorem r2362 : (∑ j : Row, |coeff 2362 j|) ≤ 8/10^11 :=
  close_row 2362 (p:=r2362Packed) (d:=r2362Den) (b:=944) r2362Bits r2362Scale (by decide) r2362S0N2708
#print axioms r2362
end HopfSpec.MixedReport.FrozenRows.RowBatch
