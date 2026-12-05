import Round2uBatch1855P0
import Round2uBatch1855P1
import Round2uBatch1855P2
import Round2uBatch1855P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1855S0N1536 : Budget r1855Packed 1855 r1855Den 0 1536 96 := @join r1855Packed 1855 r1855Den 0 768 768 48 48 r1855Part0 r1855Part1
private theorem r1855S1536N1172 : Budget r1855Packed 1855 r1855Den 1536 1172 458 := @join r1855Packed 1855 r1855Den 1536 768 404 433 25 r1855Part2 r1855Part3
private theorem r1855S0N2708 : Budget r1855Packed 1855 r1855Den 0 2708 554 := @join r1855Packed 1855 r1855Den 0 1536 1172 96 458 r1855S0N1536 r1855S1536N1172
theorem r1855 : (∑ j : Row, |coeff 1855 j|) ≤ 8/10^11 :=
  close_row 1855 (p:=r1855Packed) (d:=r1855Den) (b:=554) r1855Bits r1855Scale (by decide) r1855S0N2708
#print axioms r1855
end HopfSpec.MixedReport.FrozenRows.RowBatch
