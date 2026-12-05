import Round2uBatch2115P0
import Round2uBatch2115P1
import Round2uBatch2115P2
import Round2uBatch2115P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2115S0N1536 : Budget r2115Packed 2115 r2115Den 0 1536 96 := @join r2115Packed 2115 r2115Den 0 768 768 48 48 r2115Part0 r2115Part1
private theorem r2115S1536N1172 : Budget r2115Packed 2115 r2115Den 1536 1172 196 := @join r2115Packed 2115 r2115Den 1536 768 404 171 25 r2115Part2 r2115Part3
private theorem r2115S0N2708 : Budget r2115Packed 2115 r2115Den 0 2708 292 := @join r2115Packed 2115 r2115Den 0 1536 1172 96 196 r2115S0N1536 r2115S1536N1172
theorem r2115 : (∑ j : Row, |coeff 2115 j|) ≤ 8/10^11 :=
  close_row 2115 (p:=r2115Packed) (d:=r2115Den) (b:=292) r2115Bits r2115Scale (by decide) r2115S0N2708
#print axioms r2115
end HopfSpec.MixedReport.FrozenRows.RowBatch
