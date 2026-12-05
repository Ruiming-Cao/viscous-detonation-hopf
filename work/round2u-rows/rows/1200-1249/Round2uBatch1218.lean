import Round2uBatch1218P0
import Round2uBatch1218P1
import Round2uBatch1218P2
import Round2uBatch1218P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1218S0N1536 : Budget r1218Packed 1218 r1218Den 0 1536 1237 := @join r1218Packed 1218 r1218Den 0 768 768 48 1189 r1218Part0 r1218Part1
private theorem r1218S1536N1172 : Budget r1218Packed 1218 r1218Den 1536 1172 2212 := @join r1218Packed 1218 r1218Den 1536 768 404 2187 25 r1218Part2 r1218Part3
private theorem r1218S0N2708 : Budget r1218Packed 1218 r1218Den 0 2708 3449 := @join r1218Packed 1218 r1218Den 0 1536 1172 1237 2212 r1218S0N1536 r1218S1536N1172
theorem r1218 : (∑ j : Row, |coeff 1218 j|) ≤ 8/10^11 :=
  close_row 1218 (p:=r1218Packed) (d:=r1218Den) (b:=3449) r1218Bits r1218Scale (by decide) r1218S0N2708
#print axioms r1218
end HopfSpec.MixedReport.FrozenRows.RowBatch
