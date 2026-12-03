import Round2uBatch0283P0
import Round2uBatch0283P1
import Round2uBatch0283P2
import Round2uBatch0283P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0283S0N1536 : Budget r0283Packed 283 r0283Den 0 1536 1300 := @join r0283Packed 283 r0283Den 0 768 768 535 765 r0283Part0 r0283Part1
private theorem r0283S1536N1172 : Budget r0283Packed 283 r0283Den 1536 1172 794 := @join r0283Packed 283 r0283Den 1536 768 404 769 25 r0283Part2 r0283Part3
private theorem r0283S0N2708 : Budget r0283Packed 283 r0283Den 0 2708 2094 := @join r0283Packed 283 r0283Den 0 1536 1172 1300 794 r0283S0N1536 r0283S1536N1172
theorem r0283 : (∑ j : Row, |coeff 283 j|) ≤ 8/10^11 :=
  close_row 283 (p:=r0283Packed) (d:=r0283Den) (b:=2094) r0283Bits r0283Scale (by decide) r0283S0N2708
#print axioms r0283
end HopfSpec.MixedReport.FrozenRows.RowBatch
