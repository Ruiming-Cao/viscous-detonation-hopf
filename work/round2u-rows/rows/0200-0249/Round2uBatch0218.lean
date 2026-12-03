import Round2uBatch0218P0
import Round2uBatch0218P1
import Round2uBatch0218P2
import Round2uBatch0218P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0218S0N1536 : Budget r0218Packed 218 r0218Den 0 1536 4095 := @join r0218Packed 218 r0218Den 0 768 768 1709 2386 r0218Part0 r0218Part1
private theorem r0218S1536N1172 : Budget r0218Packed 218 r0218Den 1536 1172 2192 := @join r0218Packed 218 r0218Den 1536 768 404 2167 25 r0218Part2 r0218Part3
private theorem r0218S0N2708 : Budget r0218Packed 218 r0218Den 0 2708 6287 := @join r0218Packed 218 r0218Den 0 1536 1172 4095 2192 r0218S0N1536 r0218S1536N1172
theorem r0218 : (∑ j : Row, |coeff 218 j|) ≤ 8/10^11 :=
  close_row 218 (p:=r0218Packed) (d:=r0218Den) (b:=6287) r0218Bits r0218Scale (by decide) r0218S0N2708
#print axioms r0218
end HopfSpec.MixedReport.FrozenRows.RowBatch
