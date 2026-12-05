import Round2uBatch2386P0
import Round2uBatch2386P1
import Round2uBatch2386P2
import Round2uBatch2386P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2386S0N1536 : Budget r2386Packed 2386 r2386Den 0 1536 96 := @join r2386Packed 2386 r2386Den 0 768 768 48 48 r2386Part0 r2386Part1
private theorem r2386S1536N1172 : Budget r2386Packed 2386 r2386Den 1536 1172 1678 := @join r2386Packed 2386 r2386Den 1536 768 404 48 1630 r2386Part2 r2386Part3
private theorem r2386S0N2708 : Budget r2386Packed 2386 r2386Den 0 2708 1774 := @join r2386Packed 2386 r2386Den 0 1536 1172 96 1678 r2386S0N1536 r2386S1536N1172
theorem r2386 : (∑ j : Row, |coeff 2386 j|) ≤ 8/10^11 :=
  close_row 2386 (p:=r2386Packed) (d:=r2386Den) (b:=1774) r2386Bits r2386Scale (by decide) r2386S0N2708
#print axioms r2386
end HopfSpec.MixedReport.FrozenRows.RowBatch
