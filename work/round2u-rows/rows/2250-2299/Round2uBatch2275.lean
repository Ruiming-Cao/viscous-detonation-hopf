import Round2uBatch2275P0
import Round2uBatch2275P1
import Round2uBatch2275P2
import Round2uBatch2275P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2275S0N1536 : Budget r2275Packed 2275 r2275Den 0 1536 96 := @join r2275Packed 2275 r2275Den 0 768 768 48 48 r2275Part0 r2275Part1
private theorem r2275S1536N1172 : Budget r2275Packed 2275 r2275Den 1536 1172 189 := @join r2275Packed 2275 r2275Den 1536 768 404 133 56 r2275Part2 r2275Part3
private theorem r2275S0N2708 : Budget r2275Packed 2275 r2275Den 0 2708 285 := @join r2275Packed 2275 r2275Den 0 1536 1172 96 189 r2275S0N1536 r2275S1536N1172
theorem r2275 : (∑ j : Row, |coeff 2275 j|) ≤ 8/10^11 :=
  close_row 2275 (p:=r2275Packed) (d:=r2275Den) (b:=285) r2275Bits r2275Scale (by decide) r2275S0N2708
#print axioms r2275
end HopfSpec.MixedReport.FrozenRows.RowBatch
