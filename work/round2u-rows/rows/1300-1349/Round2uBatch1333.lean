import Round2uBatch1333P0
import Round2uBatch1333P1
import Round2uBatch1333P2
import Round2uBatch1333P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1333S0N1536 : Budget r1333Packed 1333 r1333Den 0 1536 463 := @join r1333Packed 1333 r1333Den 0 768 768 48 415 r1333Part0 r1333Part1
private theorem r1333S1536N1172 : Budget r1333Packed 1333 r1333Den 1536 1172 1395 := @join r1333Packed 1333 r1333Den 1536 768 404 1370 25 r1333Part2 r1333Part3
private theorem r1333S0N2708 : Budget r1333Packed 1333 r1333Den 0 2708 1858 := @join r1333Packed 1333 r1333Den 0 1536 1172 463 1395 r1333S0N1536 r1333S1536N1172
theorem r1333 : (∑ j : Row, |coeff 1333 j|) ≤ 8/10^11 :=
  close_row 1333 (p:=r1333Packed) (d:=r1333Den) (b:=1858) r1333Bits r1333Scale (by decide) r1333S0N2708
#print axioms r1333
end HopfSpec.MixedReport.FrozenRows.RowBatch
