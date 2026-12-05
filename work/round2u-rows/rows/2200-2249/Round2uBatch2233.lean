import Round2uBatch2233P0
import Round2uBatch2233P1
import Round2uBatch2233P2
import Round2uBatch2233P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2233S0N1536 : Budget r2233Packed 2233 r2233Den 0 1536 96 := @join r2233Packed 2233 r2233Den 0 768 768 48 48 r2233Part0 r2233Part1
private theorem r2233S1536N1172 : Budget r2233Packed 2233 r2233Den 1536 1172 170 := @join r2233Packed 2233 r2233Den 1536 768 404 132 38 r2233Part2 r2233Part3
private theorem r2233S0N2708 : Budget r2233Packed 2233 r2233Den 0 2708 266 := @join r2233Packed 2233 r2233Den 0 1536 1172 96 170 r2233S0N1536 r2233S1536N1172
theorem r2233 : (∑ j : Row, |coeff 2233 j|) ≤ 8/10^11 :=
  close_row 2233 (p:=r2233Packed) (d:=r2233Den) (b:=266) r2233Bits r2233Scale (by decide) r2233S0N2708
#print axioms r2233
end HopfSpec.MixedReport.FrozenRows.RowBatch
