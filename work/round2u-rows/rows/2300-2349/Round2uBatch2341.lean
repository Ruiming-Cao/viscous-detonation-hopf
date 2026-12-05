import Round2uBatch2341P0
import Round2uBatch2341P1
import Round2uBatch2341P2
import Round2uBatch2341P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2341S0N1536 : Budget r2341Packed 2341 r2341Den 0 1536 96 := @join r2341Packed 2341 r2341Den 0 768 768 48 48 r2341Part0 r2341Part1
private theorem r2341S1536N1172 : Budget r2341Packed 2341 r2341Den 1536 1172 402 := @join r2341Packed 2341 r2341Den 1536 768 404 48 354 r2341Part2 r2341Part3
private theorem r2341S0N2708 : Budget r2341Packed 2341 r2341Den 0 2708 498 := @join r2341Packed 2341 r2341Den 0 1536 1172 96 402 r2341S0N1536 r2341S1536N1172
theorem r2341 : (∑ j : Row, |coeff 2341 j|) ≤ 8/10^11 :=
  close_row 2341 (p:=r2341Packed) (d:=r2341Den) (b:=498) r2341Bits r2341Scale (by decide) r2341S0N2708
#print axioms r2341
end HopfSpec.MixedReport.FrozenRows.RowBatch
