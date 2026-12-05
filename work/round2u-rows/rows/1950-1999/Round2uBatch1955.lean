import Round2uBatch1955P0
import Round2uBatch1955P1
import Round2uBatch1955P2
import Round2uBatch1955P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1955S0N1536 : Budget r1955Packed 1955 r1955Den 0 1536 96 := @join r1955Packed 1955 r1955Den 0 768 768 48 48 r1955Part0 r1955Part1
private theorem r1955S1536N1172 : Budget r1955Packed 1955 r1955Den 1536 1172 366 := @join r1955Packed 1955 r1955Den 1536 768 404 341 25 r1955Part2 r1955Part3
private theorem r1955S0N2708 : Budget r1955Packed 1955 r1955Den 0 2708 462 := @join r1955Packed 1955 r1955Den 0 1536 1172 96 366 r1955S0N1536 r1955S1536N1172
theorem r1955 : (∑ j : Row, |coeff 1955 j|) ≤ 8/10^11 :=
  close_row 1955 (p:=r1955Packed) (d:=r1955Den) (b:=462) r1955Bits r1955Scale (by decide) r1955S0N2708
#print axioms r1955
end HopfSpec.MixedReport.FrozenRows.RowBatch
