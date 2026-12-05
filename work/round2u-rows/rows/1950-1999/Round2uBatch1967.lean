import Round2uBatch1967P0
import Round2uBatch1967P1
import Round2uBatch1967P2
import Round2uBatch1967P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1967S0N1536 : Budget r1967Packed 1967 r1967Den 0 1536 96 := @join r1967Packed 1967 r1967Den 0 768 768 48 48 r1967Part0 r1967Part1
private theorem r1967S1536N1172 : Budget r1967Packed 1967 r1967Den 1536 1172 341 := @join r1967Packed 1967 r1967Den 1536 768 404 316 25 r1967Part2 r1967Part3
private theorem r1967S0N2708 : Budget r1967Packed 1967 r1967Den 0 2708 437 := @join r1967Packed 1967 r1967Den 0 1536 1172 96 341 r1967S0N1536 r1967S1536N1172
theorem r1967 : (∑ j : Row, |coeff 1967 j|) ≤ 8/10^11 :=
  close_row 1967 (p:=r1967Packed) (d:=r1967Den) (b:=437) r1967Bits r1967Scale (by decide) r1967S0N2708
#print axioms r1967
end HopfSpec.MixedReport.FrozenRows.RowBatch
