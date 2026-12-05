import Round2uBatch2285P0
import Round2uBatch2285P1
import Round2uBatch2285P2
import Round2uBatch2285P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2285S0N1536 : Budget r2285Packed 2285 r2285Den 0 1536 96 := @join r2285Packed 2285 r2285Den 0 768 768 48 48 r2285Part0 r2285Part1
private theorem r2285S1536N1172 : Budget r2285Packed 2285 r2285Den 1536 1172 207 := @join r2285Packed 2285 r2285Den 1536 768 404 103 104 r2285Part2 r2285Part3
private theorem r2285S0N2708 : Budget r2285Packed 2285 r2285Den 0 2708 303 := @join r2285Packed 2285 r2285Den 0 1536 1172 96 207 r2285S0N1536 r2285S1536N1172
theorem r2285 : (∑ j : Row, |coeff 2285 j|) ≤ 8/10^11 :=
  close_row 2285 (p:=r2285Packed) (d:=r2285Den) (b:=303) r2285Bits r2285Scale (by decide) r2285S0N2708
#print axioms r2285
end HopfSpec.MixedReport.FrozenRows.RowBatch
