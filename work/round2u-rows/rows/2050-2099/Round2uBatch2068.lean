import Round2uBatch2068P0
import Round2uBatch2068P1
import Round2uBatch2068P2
import Round2uBatch2068P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2068S0N1536 : Budget r2068Packed 2068 r2068Den 0 1536 96 := @join r2068Packed 2068 r2068Den 0 768 768 48 48 r2068Part0 r2068Part1
private theorem r2068S1536N1172 : Budget r2068Packed 2068 r2068Den 1536 1172 190 := @join r2068Packed 2068 r2068Den 1536 768 404 165 25 r2068Part2 r2068Part3
private theorem r2068S0N2708 : Budget r2068Packed 2068 r2068Den 0 2708 286 := @join r2068Packed 2068 r2068Den 0 1536 1172 96 190 r2068S0N1536 r2068S1536N1172
theorem r2068 : (∑ j : Row, |coeff 2068 j|) ≤ 8/10^11 :=
  close_row 2068 (p:=r2068Packed) (d:=r2068Den) (b:=286) r2068Bits r2068Scale (by decide) r2068S0N2708
#print axioms r2068
end HopfSpec.MixedReport.FrozenRows.RowBatch
