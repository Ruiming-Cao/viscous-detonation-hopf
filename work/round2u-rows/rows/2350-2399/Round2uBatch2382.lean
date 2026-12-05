import Round2uBatch2382P0
import Round2uBatch2382P1
import Round2uBatch2382P2
import Round2uBatch2382P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2382S0N1536 : Budget r2382Packed 2382 r2382Den 0 1536 96 := @join r2382Packed 2382 r2382Den 0 768 768 48 48 r2382Part0 r2382Part1
private theorem r2382S1536N1172 : Budget r2382Packed 2382 r2382Den 1536 1172 1254 := @join r2382Packed 2382 r2382Den 1536 768 404 48 1206 r2382Part2 r2382Part3
private theorem r2382S0N2708 : Budget r2382Packed 2382 r2382Den 0 2708 1350 := @join r2382Packed 2382 r2382Den 0 1536 1172 96 1254 r2382S0N1536 r2382S1536N1172
theorem r2382 : (∑ j : Row, |coeff 2382 j|) ≤ 8/10^11 :=
  close_row 2382 (p:=r2382Packed) (d:=r2382Den) (b:=1350) r2382Bits r2382Scale (by decide) r2382S0N2708
#print axioms r2382
end HopfSpec.MixedReport.FrozenRows.RowBatch
