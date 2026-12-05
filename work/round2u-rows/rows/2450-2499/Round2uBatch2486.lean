import Round2uBatch2486P0
import Round2uBatch2486P1
import Round2uBatch2486P2
import Round2uBatch2486P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2486S0N1536 : Budget r2486Packed 2486 r2486Den 0 1536 96 := @join r2486Packed 2486 r2486Den 0 768 768 48 48 r2486Part0 r2486Part1
private theorem r2486S1536N1172 : Budget r2486Packed 2486 r2486Den 1536 1172 5604 := @join r2486Packed 2486 r2486Den 1536 768 404 48 5556 r2486Part2 r2486Part3
private theorem r2486S0N2708 : Budget r2486Packed 2486 r2486Den 0 2708 5700 := @join r2486Packed 2486 r2486Den 0 1536 1172 96 5604 r2486S0N1536 r2486S1536N1172
theorem r2486 : (∑ j : Row, |coeff 2486 j|) ≤ 8/10^11 :=
  close_row 2486 (p:=r2486Packed) (d:=r2486Den) (b:=5700) r2486Bits r2486Scale (by decide) r2486S0N2708
#print axioms r2486
end HopfSpec.MixedReport.FrozenRows.RowBatch
