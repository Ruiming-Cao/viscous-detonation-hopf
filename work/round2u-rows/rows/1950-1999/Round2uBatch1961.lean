import Round2uBatch1961P0
import Round2uBatch1961P1
import Round2uBatch1961P2
import Round2uBatch1961P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1961S0N1536 : Budget r1961Packed 1961 r1961Den 0 1536 96 := @join r1961Packed 1961 r1961Den 0 768 768 48 48 r1961Part0 r1961Part1
private theorem r1961S1536N1172 : Budget r1961Packed 1961 r1961Den 1536 1172 553 := @join r1961Packed 1961 r1961Den 1536 768 404 528 25 r1961Part2 r1961Part3
private theorem r1961S0N2708 : Budget r1961Packed 1961 r1961Den 0 2708 649 := @join r1961Packed 1961 r1961Den 0 1536 1172 96 553 r1961S0N1536 r1961S1536N1172
theorem r1961 : (∑ j : Row, |coeff 1961 j|) ≤ 8/10^11 :=
  close_row 1961 (p:=r1961Packed) (d:=r1961Den) (b:=649) r1961Bits r1961Scale (by decide) r1961S0N2708
#print axioms r1961
end HopfSpec.MixedReport.FrozenRows.RowBatch
