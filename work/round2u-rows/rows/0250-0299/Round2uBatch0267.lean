import Round2uBatch0267P0
import Round2uBatch0267P1
import Round2uBatch0267P2
import Round2uBatch0267P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0267S0N1536 : Budget r0267Packed 267 r0267Den 0 1536 1302 := @join r0267Packed 267 r0267Den 0 768 768 536 766 r0267Part0 r0267Part1
private theorem r0267S1536N1172 : Budget r0267Packed 267 r0267Den 1536 1172 768 := @join r0267Packed 267 r0267Den 1536 768 404 743 25 r0267Part2 r0267Part3
private theorem r0267S0N2708 : Budget r0267Packed 267 r0267Den 0 2708 2070 := @join r0267Packed 267 r0267Den 0 1536 1172 1302 768 r0267S0N1536 r0267S1536N1172
theorem r0267 : (∑ j : Row, |coeff 267 j|) ≤ 8/10^11 :=
  close_row 267 (p:=r0267Packed) (d:=r0267Den) (b:=2070) r0267Bits r0267Scale (by decide) r0267S0N2708
#print axioms r0267
end HopfSpec.MixedReport.FrozenRows.RowBatch
