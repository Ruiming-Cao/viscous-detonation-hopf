import Round2uBatch0386P0
import Round2uBatch0386P1
import Round2uBatch0386P2
import Round2uBatch0386P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0386S0N1536 : Budget r0386Packed 386 r0386Den 0 1536 3520 := @join r0386Packed 386 r0386Den 0 768 768 1181 2339 r0386Part0 r0386Part1
private theorem r0386S1536N1172 : Budget r0386Packed 386 r0386Den 1536 1172 2371 := @join r0386Packed 386 r0386Den 1536 768 404 2346 25 r0386Part2 r0386Part3
private theorem r0386S0N2708 : Budget r0386Packed 386 r0386Den 0 2708 5891 := @join r0386Packed 386 r0386Den 0 1536 1172 3520 2371 r0386S0N1536 r0386S1536N1172
theorem r0386 : (∑ j : Row, |coeff 386 j|) ≤ 8/10^11 :=
  close_row 386 (p:=r0386Packed) (d:=r0386Den) (b:=5891) r0386Bits r0386Scale (by decide) r0386S0N2708
#print axioms r0386
end HopfSpec.MixedReport.FrozenRows.RowBatch
