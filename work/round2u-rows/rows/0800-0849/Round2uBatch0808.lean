import Round2uBatch0808P0
import Round2uBatch0808P1
import Round2uBatch0808P2
import Round2uBatch0808P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0808S0N1536 : Budget r0808Packed 808 r0808Den 0 1536 572 := @join r0808Packed 808 r0808Den 0 768 768 48 524 r0808Part0 r0808Part1
private theorem r0808S1536N1172 : Budget r0808Packed 808 r0808Den 1536 1172 578 := @join r0808Packed 808 r0808Den 1536 768 404 553 25 r0808Part2 r0808Part3
private theorem r0808S0N2708 : Budget r0808Packed 808 r0808Den 0 2708 1150 := @join r0808Packed 808 r0808Den 0 1536 1172 572 578 r0808S0N1536 r0808S1536N1172
theorem r0808 : (∑ j : Row, |coeff 808 j|) ≤ 8/10^11 :=
  close_row 808 (p:=r0808Packed) (d:=r0808Den) (b:=1150) r0808Bits r0808Scale (by decide) r0808S0N2708
#print axioms r0808
end HopfSpec.MixedReport.FrozenRows.RowBatch
