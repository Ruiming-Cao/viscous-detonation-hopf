import Round2uBatch0382P0
import Round2uBatch0382P1
import Round2uBatch0382P2
import Round2uBatch0382P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0382S0N1536 : Budget r0382Packed 382 r0382Den 0 1536 3666 := @join r0382Packed 382 r0382Den 0 768 768 1194 2472 r0382Part0 r0382Part1
private theorem r0382S1536N1172 : Budget r0382Packed 382 r0382Den 1536 1172 2206 := @join r0382Packed 382 r0382Den 1536 768 404 2181 25 r0382Part2 r0382Part3
private theorem r0382S0N2708 : Budget r0382Packed 382 r0382Den 0 2708 5872 := @join r0382Packed 382 r0382Den 0 1536 1172 3666 2206 r0382S0N1536 r0382S1536N1172
theorem r0382 : (∑ j : Row, |coeff 382 j|) ≤ 8/10^11 :=
  close_row 382 (p:=r0382Packed) (d:=r0382Den) (b:=5872) r0382Bits r0382Scale (by decide) r0382S0N2708
#print axioms r0382
end HopfSpec.MixedReport.FrozenRows.RowBatch
