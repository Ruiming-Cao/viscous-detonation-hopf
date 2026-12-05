import Round2uBatch2680P0
import Round2uBatch2680P1
import Round2uBatch2680P2
import Round2uBatch2680P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2680S0N1536 : Budget r2680Packed 2680 r2680Den 0 1536 96 := @join r2680Packed 2680 r2680Den 0 768 768 48 48 r2680Part0 r2680Part1
private theorem r2680S1536N1172 : Budget r2680Packed 2680 r2680Den 1536 1172 337 := @join r2680Packed 2680 r2680Den 1536 768 404 48 289 r2680Part2 r2680Part3
private theorem r2680S0N2708 : Budget r2680Packed 2680 r2680Den 0 2708 433 := @join r2680Packed 2680 r2680Den 0 1536 1172 96 337 r2680S0N1536 r2680S1536N1172
theorem r2680 : (∑ j : Row, |coeff 2680 j|) ≤ 8/10^11 :=
  close_row 2680 (p:=r2680Packed) (d:=r2680Den) (b:=433) r2680Bits r2680Scale (by decide) r2680S0N2708
#print axioms r2680
end HopfSpec.MixedReport.FrozenRows.RowBatch
