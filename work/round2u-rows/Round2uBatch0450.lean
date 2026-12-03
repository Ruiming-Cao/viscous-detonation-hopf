import Round2uBatch0450P0
import Round2uBatch0450P1
import Round2uBatch0450P2
import Round2uBatch0450P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0450S0N1536 : Budget r0450Packed 450 r0450Den 0 1536 3461 := @join r0450Packed 450 r0450Den 0 768 768 1012 2449 r0450Part0 r0450Part1
private theorem r0450S1536N1172 : Budget r0450Packed 450 r0450Den 1536 1172 2345 := @join r0450Packed 450 r0450Den 1536 768 404 2320 25 r0450Part2 r0450Part3
private theorem r0450S0N2708 : Budget r0450Packed 450 r0450Den 0 2708 5806 := @join r0450Packed 450 r0450Den 0 1536 1172 3461 2345 r0450S0N1536 r0450S1536N1172
theorem r0450 : (∑ j : Row, |coeff 450 j|) ≤ 8/10^11 :=
  close_row 450 (p:=r0450Packed) (d:=r0450Den) (b:=5806) r0450Bits r0450Scale (by decide) r0450S0N2708
#print axioms r0450
end HopfSpec.MixedReport.FrozenRows.RowBatch
