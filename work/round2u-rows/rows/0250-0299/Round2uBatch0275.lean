import Round2uBatch0275P0
import Round2uBatch0275P1
import Round2uBatch0275P2
import Round2uBatch0275P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0275S0N1536 : Budget r0275Packed 275 r0275Den 0 1536 1317 := @join r0275Packed 275 r0275Den 0 768 768 535 782 r0275Part0 r0275Part1
private theorem r0275S1536N1172 : Budget r0275Packed 275 r0275Den 1536 1172 791 := @join r0275Packed 275 r0275Den 1536 768 404 766 25 r0275Part2 r0275Part3
private theorem r0275S0N2708 : Budget r0275Packed 275 r0275Den 0 2708 2108 := @join r0275Packed 275 r0275Den 0 1536 1172 1317 791 r0275S0N1536 r0275S1536N1172
theorem r0275 : (∑ j : Row, |coeff 275 j|) ≤ 8/10^11 :=
  close_row 275 (p:=r0275Packed) (d:=r0275Den) (b:=2108) r0275Bits r0275Scale (by decide) r0275S0N2708
#print axioms r0275
end HopfSpec.MixedReport.FrozenRows.RowBatch
