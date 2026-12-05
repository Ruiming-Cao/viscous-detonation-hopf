import Round2uBatch1244P0
import Round2uBatch1244P1
import Round2uBatch1244P2
import Round2uBatch1244P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1244S0N1536 : Budget r1244Packed 1244 r1244Den 0 1536 346 := @join r1244Packed 1244 r1244Den 0 768 768 48 298 r1244Part0 r1244Part1
private theorem r1244S1536N1172 : Budget r1244Packed 1244 r1244Den 1536 1172 645 := @join r1244Packed 1244 r1244Den 1536 768 404 620 25 r1244Part2 r1244Part3
private theorem r1244S0N2708 : Budget r1244Packed 1244 r1244Den 0 2708 991 := @join r1244Packed 1244 r1244Den 0 1536 1172 346 645 r1244S0N1536 r1244S1536N1172
theorem r1244 : (∑ j : Row, |coeff 1244 j|) ≤ 8/10^11 :=
  close_row 1244 (p:=r1244Packed) (d:=r1244Den) (b:=991) r1244Bits r1244Scale (by decide) r1244S0N2708
#print axioms r1244
end HopfSpec.MixedReport.FrozenRows.RowBatch
