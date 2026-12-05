import Round2uBatch2408P0
import Round2uBatch2408P1
import Round2uBatch2408P2
import Round2uBatch2408P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2408S0N1536 : Budget r2408Packed 2408 r2408Den 0 1536 96 := @join r2408Packed 2408 r2408Den 0 768 768 48 48 r2408Part0 r2408Part1
private theorem r2408S1536N1172 : Budget r2408Packed 2408 r2408Den 1536 1172 626 := @join r2408Packed 2408 r2408Den 1536 768 404 48 578 r2408Part2 r2408Part3
private theorem r2408S0N2708 : Budget r2408Packed 2408 r2408Den 0 2708 722 := @join r2408Packed 2408 r2408Den 0 1536 1172 96 626 r2408S0N1536 r2408S1536N1172
theorem r2408 : (∑ j : Row, |coeff 2408 j|) ≤ 8/10^11 :=
  close_row 2408 (p:=r2408Packed) (d:=r2408Den) (b:=722) r2408Bits r2408Scale (by decide) r2408S0N2708
#print axioms r2408
end HopfSpec.MixedReport.FrozenRows.RowBatch
