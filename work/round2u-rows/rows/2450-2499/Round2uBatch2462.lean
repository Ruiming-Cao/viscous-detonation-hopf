import Round2uBatch2462P0
import Round2uBatch2462P1
import Round2uBatch2462P2
import Round2uBatch2462P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2462S0N1536 : Budget r2462Packed 2462 r2462Den 0 1536 96 := @join r2462Packed 2462 r2462Den 0 768 768 48 48 r2462Part0 r2462Part1
private theorem r2462S1536N1172 : Budget r2462Packed 2462 r2462Den 1536 1172 4844 := @join r2462Packed 2462 r2462Den 1536 768 404 48 4796 r2462Part2 r2462Part3
private theorem r2462S0N2708 : Budget r2462Packed 2462 r2462Den 0 2708 4940 := @join r2462Packed 2462 r2462Den 0 1536 1172 96 4844 r2462S0N1536 r2462S1536N1172
theorem r2462 : (∑ j : Row, |coeff 2462 j|) ≤ 8/10^11 :=
  close_row 2462 (p:=r2462Packed) (d:=r2462Den) (b:=4940) r2462Bits r2462Scale (by decide) r2462S0N2708
#print axioms r2462
end HopfSpec.MixedReport.FrozenRows.RowBatch
