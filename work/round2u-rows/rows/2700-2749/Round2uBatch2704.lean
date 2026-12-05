import Round2uBatch2704P0
import Round2uBatch2704P1
import Round2uBatch2704P2
import Round2uBatch2704P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2704S0N1536 : Budget r2704Packed 2704 r2704Den 0 1536 96 := @join r2704Packed 2704 r2704Den 0 768 768 48 48 r2704Part0 r2704Part1
private theorem r2704S1536N1172 : Budget r2704Packed 2704 r2704Den 1536 1172 84033 := @join r2704Packed 2704 r2704Den 1536 768 404 48 83985 r2704Part2 r2704Part3
private theorem r2704S0N2708 : Budget r2704Packed 2704 r2704Den 0 2708 84129 := @join r2704Packed 2704 r2704Den 0 1536 1172 96 84033 r2704S0N1536 r2704S1536N1172
theorem r2704 : (∑ j : Row, |coeff 2704 j|) ≤ 8/10^11 :=
  close_row 2704 (p:=r2704Packed) (d:=r2704Den) (b:=84129) r2704Bits r2704Scale (by decide) r2704S0N2708
#print axioms r2704
end HopfSpec.MixedReport.FrozenRows.RowBatch
