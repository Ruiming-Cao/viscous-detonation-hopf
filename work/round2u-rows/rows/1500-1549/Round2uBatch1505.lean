import Round2uBatch1505P0
import Round2uBatch1505P1
import Round2uBatch1505P2
import Round2uBatch1505P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1505S0N1536 : Budget r1505Packed 1505 r1505Den 0 1536 194 := @join r1505Packed 1505 r1505Den 0 768 768 48 146 r1505Part0 r1505Part1
private theorem r1505S1536N1172 : Budget r1505Packed 1505 r1505Den 1536 1172 1455 := @join r1505Packed 1505 r1505Den 1536 768 404 1430 25 r1505Part2 r1505Part3
private theorem r1505S0N2708 : Budget r1505Packed 1505 r1505Den 0 2708 1649 := @join r1505Packed 1505 r1505Den 0 1536 1172 194 1455 r1505S0N1536 r1505S1536N1172
theorem r1505 : (∑ j : Row, |coeff 1505 j|) ≤ 8/10^11 :=
  close_row 1505 (p:=r1505Packed) (d:=r1505Den) (b:=1649) r1505Bits r1505Scale (by decide) r1505S0N2708
#print axioms r1505
end HopfSpec.MixedReport.FrozenRows.RowBatch
