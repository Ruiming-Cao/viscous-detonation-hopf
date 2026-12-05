import Round2uBatch1991P0
import Round2uBatch1991P1
import Round2uBatch1991P2
import Round2uBatch1991P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1991S0N1536 : Budget r1991Packed 1991 r1991Den 0 1536 96 := @join r1991Packed 1991 r1991Den 0 768 768 48 48 r1991Part0 r1991Part1
private theorem r1991S1536N1172 : Budget r1991Packed 1991 r1991Den 1536 1172 291 := @join r1991Packed 1991 r1991Den 1536 768 404 266 25 r1991Part2 r1991Part3
private theorem r1991S0N2708 : Budget r1991Packed 1991 r1991Den 0 2708 387 := @join r1991Packed 1991 r1991Den 0 1536 1172 96 291 r1991S0N1536 r1991S1536N1172
theorem r1991 : (∑ j : Row, |coeff 1991 j|) ≤ 8/10^11 :=
  close_row 1991 (p:=r1991Packed) (d:=r1991Den) (b:=387) r1991Bits r1991Scale (by decide) r1991S0N2708
#print axioms r1991
end HopfSpec.MixedReport.FrozenRows.RowBatch
