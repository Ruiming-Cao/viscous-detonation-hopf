import Round2uBatch2380P0
import Round2uBatch2380P1
import Round2uBatch2380P2
import Round2uBatch2380P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2380S0N1536 : Budget r2380Packed 2380 r2380Den 0 1536 96 := @join r2380Packed 2380 r2380Den 0 768 768 48 48 r2380Part0 r2380Part1
private theorem r2380S1536N1172 : Budget r2380Packed 2380 r2380Den 1536 1172 344 := @join r2380Packed 2380 r2380Den 1536 768 404 48 296 r2380Part2 r2380Part3
private theorem r2380S0N2708 : Budget r2380Packed 2380 r2380Den 0 2708 440 := @join r2380Packed 2380 r2380Den 0 1536 1172 96 344 r2380S0N1536 r2380S1536N1172
theorem r2380 : (∑ j : Row, |coeff 2380 j|) ≤ 8/10^11 :=
  close_row 2380 (p:=r2380Packed) (d:=r2380Den) (b:=440) r2380Bits r2380Scale (by decide) r2380S0N2708
#print axioms r2380
end HopfSpec.MixedReport.FrozenRows.RowBatch
