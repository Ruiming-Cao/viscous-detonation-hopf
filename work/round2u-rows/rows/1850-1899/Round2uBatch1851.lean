import Round2uBatch1851P0
import Round2uBatch1851P1
import Round2uBatch1851P2
import Round2uBatch1851P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1851S0N1536 : Budget r1851Packed 1851 r1851Den 0 1536 96 := @join r1851Packed 1851 r1851Den 0 768 768 48 48 r1851Part0 r1851Part1
private theorem r1851S1536N1172 : Budget r1851Packed 1851 r1851Den 1536 1172 503 := @join r1851Packed 1851 r1851Den 1536 768 404 478 25 r1851Part2 r1851Part3
private theorem r1851S0N2708 : Budget r1851Packed 1851 r1851Den 0 2708 599 := @join r1851Packed 1851 r1851Den 0 1536 1172 96 503 r1851S0N1536 r1851S1536N1172
theorem r1851 : (∑ j : Row, |coeff 1851 j|) ≤ 8/10^11 :=
  close_row 1851 (p:=r1851Packed) (d:=r1851Den) (b:=599) r1851Bits r1851Scale (by decide) r1851S0N2708
#print axioms r1851
end HopfSpec.MixedReport.FrozenRows.RowBatch
