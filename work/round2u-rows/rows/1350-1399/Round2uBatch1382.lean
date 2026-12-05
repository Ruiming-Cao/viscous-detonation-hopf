import Round2uBatch1382P0
import Round2uBatch1382P1
import Round2uBatch1382P2
import Round2uBatch1382P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1382S0N1536 : Budget r1382Packed 1382 r1382Den 0 1536 713 := @join r1382Packed 1382 r1382Den 0 768 768 48 665 r1382Part0 r1382Part1
private theorem r1382S1536N1172 : Budget r1382Packed 1382 r1382Den 1536 1172 2367 := @join r1382Packed 1382 r1382Den 1536 768 404 2341 26 r1382Part2 r1382Part3
private theorem r1382S0N2708 : Budget r1382Packed 1382 r1382Den 0 2708 3080 := @join r1382Packed 1382 r1382Den 0 1536 1172 713 2367 r1382S0N1536 r1382S1536N1172
theorem r1382 : (∑ j : Row, |coeff 1382 j|) ≤ 8/10^11 :=
  close_row 1382 (p:=r1382Packed) (d:=r1382Den) (b:=3080) r1382Bits r1382Scale (by decide) r1382S0N2708
#print axioms r1382
end HopfSpec.MixedReport.FrozenRows.RowBatch
