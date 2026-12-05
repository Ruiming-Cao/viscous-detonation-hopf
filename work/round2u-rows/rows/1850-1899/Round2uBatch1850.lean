import Round2uBatch1850P0
import Round2uBatch1850P1
import Round2uBatch1850P2
import Round2uBatch1850P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1850S0N1536 : Budget r1850Packed 1850 r1850Den 0 1536 96 := @join r1850Packed 1850 r1850Den 0 768 768 48 48 r1850Part0 r1850Part1
private theorem r1850S1536N1172 : Budget r1850Packed 1850 r1850Den 1536 1172 1292 := @join r1850Packed 1850 r1850Den 1536 768 404 1267 25 r1850Part2 r1850Part3
private theorem r1850S0N2708 : Budget r1850Packed 1850 r1850Den 0 2708 1388 := @join r1850Packed 1850 r1850Den 0 1536 1172 96 1292 r1850S0N1536 r1850S1536N1172
theorem r1850 : (∑ j : Row, |coeff 1850 j|) ≤ 8/10^11 :=
  close_row 1850 (p:=r1850Packed) (d:=r1850Den) (b:=1388) r1850Bits r1850Scale (by decide) r1850S0N2708
#print axioms r1850
end HopfSpec.MixedReport.FrozenRows.RowBatch
