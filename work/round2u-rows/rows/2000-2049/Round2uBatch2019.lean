import Round2uBatch2019P0
import Round2uBatch2019P1
import Round2uBatch2019P2
import Round2uBatch2019P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2019S0N1536 : Budget r2019Packed 2019 r2019Den 0 1536 96 := @join r2019Packed 2019 r2019Den 0 768 768 48 48 r2019Part0 r2019Part1
private theorem r2019S1536N1172 : Budget r2019Packed 2019 r2019Den 1536 1172 301 := @join r2019Packed 2019 r2019Den 1536 768 404 276 25 r2019Part2 r2019Part3
private theorem r2019S0N2708 : Budget r2019Packed 2019 r2019Den 0 2708 397 := @join r2019Packed 2019 r2019Den 0 1536 1172 96 301 r2019S0N1536 r2019S1536N1172
theorem r2019 : (∑ j : Row, |coeff 2019 j|) ≤ 8/10^11 :=
  close_row 2019 (p:=r2019Packed) (d:=r2019Den) (b:=397) r2019Bits r2019Scale (by decide) r2019S0N2708
#print axioms r2019
end HopfSpec.MixedReport.FrozenRows.RowBatch
