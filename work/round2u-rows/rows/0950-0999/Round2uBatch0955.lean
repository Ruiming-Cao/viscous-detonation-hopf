import Round2uBatch0955P0
import Round2uBatch0955P1
import Round2uBatch0955P2
import Round2uBatch0955P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0955S0N1536 : Budget r0955Packed 955 r0955Den 0 1536 718 := @join r0955Packed 955 r0955Den 0 768 768 48 670 r0955Part0 r0955Part1
private theorem r0955S1536N1172 : Budget r0955Packed 955 r0955Den 1536 1172 887 := @join r0955Packed 955 r0955Den 1536 768 404 862 25 r0955Part2 r0955Part3
private theorem r0955S0N2708 : Budget r0955Packed 955 r0955Den 0 2708 1605 := @join r0955Packed 955 r0955Den 0 1536 1172 718 887 r0955S0N1536 r0955S1536N1172
theorem r0955 : (∑ j : Row, |coeff 955 j|) ≤ 8/10^11 :=
  close_row 955 (p:=r0955Packed) (d:=r0955Den) (b:=1605) r0955Bits r0955Scale (by decide) r0955S0N2708
#print axioms r0955
end HopfSpec.MixedReport.FrozenRows.RowBatch
