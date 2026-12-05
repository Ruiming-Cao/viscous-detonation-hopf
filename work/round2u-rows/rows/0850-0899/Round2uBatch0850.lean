import Round2uBatch0850P0
import Round2uBatch0850P1
import Round2uBatch0850P2
import Round2uBatch0850P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0850S0N1536 : Budget r0850Packed 850 r0850Den 0 1536 2236 := @join r0850Packed 850 r0850Den 0 768 768 48 2188 r0850Part0 r0850Part1
private theorem r0850S1536N1172 : Budget r0850Packed 850 r0850Den 1536 1172 2308 := @join r0850Packed 850 r0850Den 1536 768 404 2281 27 r0850Part2 r0850Part3
private theorem r0850S0N2708 : Budget r0850Packed 850 r0850Den 0 2708 4544 := @join r0850Packed 850 r0850Den 0 1536 1172 2236 2308 r0850S0N1536 r0850S1536N1172
theorem r0850 : (∑ j : Row, |coeff 850 j|) ≤ 8/10^11 :=
  close_row 850 (p:=r0850Packed) (d:=r0850Den) (b:=4544) r0850Bits r0850Scale (by decide) r0850S0N2708
#print axioms r0850
end HopfSpec.MixedReport.FrozenRows.RowBatch
