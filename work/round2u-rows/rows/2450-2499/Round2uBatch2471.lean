import Round2uBatch2471P0
import Round2uBatch2471P1
import Round2uBatch2471P2
import Round2uBatch2471P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2471S0N1536 : Budget r2471Packed 2471 r2471Den 0 1536 96 := @join r2471Packed 2471 r2471Den 0 768 768 48 48 r2471Part0 r2471Part1
private theorem r2471S1536N1172 : Budget r2471Packed 2471 r2471Den 1536 1172 1694 := @join r2471Packed 2471 r2471Den 1536 768 404 48 1646 r2471Part2 r2471Part3
private theorem r2471S0N2708 : Budget r2471Packed 2471 r2471Den 0 2708 1790 := @join r2471Packed 2471 r2471Den 0 1536 1172 96 1694 r2471S0N1536 r2471S1536N1172
theorem r2471 : (∑ j : Row, |coeff 2471 j|) ≤ 8/10^11 :=
  close_row 2471 (p:=r2471Packed) (d:=r2471Den) (b:=1790) r2471Bits r2471Scale (by decide) r2471S0N2708
#print axioms r2471
end HopfSpec.MixedReport.FrozenRows.RowBatch
