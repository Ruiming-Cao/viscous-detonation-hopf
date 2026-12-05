import Round2uBatch2544P0
import Round2uBatch2544P1
import Round2uBatch2544P2
import Round2uBatch2544P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2544S0N1536 : Budget r2544Packed 2544 r2544Den 0 1536 96 := @join r2544Packed 2544 r2544Den 0 768 768 48 48 r2544Part0 r2544Part1
private theorem r2544S1536N1172 : Budget r2544Packed 2544 r2544Den 1536 1172 984 := @join r2544Packed 2544 r2544Den 1536 768 404 48 936 r2544Part2 r2544Part3
private theorem r2544S0N2708 : Budget r2544Packed 2544 r2544Den 0 2708 1080 := @join r2544Packed 2544 r2544Den 0 1536 1172 96 984 r2544S0N1536 r2544S1536N1172
theorem r2544 : (∑ j : Row, |coeff 2544 j|) ≤ 8/10^11 :=
  close_row 2544 (p:=r2544Packed) (d:=r2544Den) (b:=1080) r2544Bits r2544Scale (by decide) r2544S0N2708
#print axioms r2544
end HopfSpec.MixedReport.FrozenRows.RowBatch
