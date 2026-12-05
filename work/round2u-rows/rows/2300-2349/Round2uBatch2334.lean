import Round2uBatch2334P0
import Round2uBatch2334P1
import Round2uBatch2334P2
import Round2uBatch2334P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2334S0N1536 : Budget r2334Packed 2334 r2334Den 0 1536 96 := @join r2334Packed 2334 r2334Den 0 768 768 48 48 r2334Part0 r2334Part1
private theorem r2334S1536N1172 : Budget r2334Packed 2334 r2334Den 1536 1172 524 := @join r2334Packed 2334 r2334Den 1536 768 404 48 476 r2334Part2 r2334Part3
private theorem r2334S0N2708 : Budget r2334Packed 2334 r2334Den 0 2708 620 := @join r2334Packed 2334 r2334Den 0 1536 1172 96 524 r2334S0N1536 r2334S1536N1172
theorem r2334 : (∑ j : Row, |coeff 2334 j|) ≤ 8/10^11 :=
  close_row 2334 (p:=r2334Packed) (d:=r2334Den) (b:=620) r2334Bits r2334Scale (by decide) r2334S0N2708
#print axioms r2334
end HopfSpec.MixedReport.FrozenRows.RowBatch
