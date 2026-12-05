import Round2uBatch2487P0
import Round2uBatch2487P1
import Round2uBatch2487P2
import Round2uBatch2487P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2487S0N1536 : Budget r2487Packed 2487 r2487Den 0 1536 96 := @join r2487Packed 2487 r2487Den 0 768 768 48 48 r2487Part0 r2487Part1
private theorem r2487S1536N1172 : Budget r2487Packed 2487 r2487Den 1536 1172 1715 := @join r2487Packed 2487 r2487Den 1536 768 404 48 1667 r2487Part2 r2487Part3
private theorem r2487S0N2708 : Budget r2487Packed 2487 r2487Den 0 2708 1811 := @join r2487Packed 2487 r2487Den 0 1536 1172 96 1715 r2487S0N1536 r2487S1536N1172
theorem r2487 : (∑ j : Row, |coeff 2487 j|) ≤ 8/10^11 :=
  close_row 2487 (p:=r2487Packed) (d:=r2487Den) (b:=1811) r2487Bits r2487Scale (by decide) r2487S0N2708
#print axioms r2487
end HopfSpec.MixedReport.FrozenRows.RowBatch
