import Round2uBatch2335P0
import Round2uBatch2335P1
import Round2uBatch2335P2
import Round2uBatch2335P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2335S0N1536 : Budget r2335Packed 2335 r2335Den 0 1536 96 := @join r2335Packed 2335 r2335Den 0 768 768 48 48 r2335Part0 r2335Part1
private theorem r2335S1536N1172 : Budget r2335Packed 2335 r2335Den 1536 1172 230 := @join r2335Packed 2335 r2335Den 1536 768 404 50 180 r2335Part2 r2335Part3
private theorem r2335S0N2708 : Budget r2335Packed 2335 r2335Den 0 2708 326 := @join r2335Packed 2335 r2335Den 0 1536 1172 96 230 r2335S0N1536 r2335S1536N1172
theorem r2335 : (∑ j : Row, |coeff 2335 j|) ≤ 8/10^11 :=
  close_row 2335 (p:=r2335Packed) (d:=r2335Den) (b:=326) r2335Bits r2335Scale (by decide) r2335S0N2708
#print axioms r2335
end HopfSpec.MixedReport.FrozenRows.RowBatch
