import Round2uBatch1750P0
import Round2uBatch1750P1
import Round2uBatch1750P2
import Round2uBatch1750P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1750S0N1536 : Budget r1750Packed 1750 r1750Den 0 1536 96 := @join r1750Packed 1750 r1750Den 0 768 768 48 48 r1750Part0 r1750Part1
private theorem r1750S1536N1172 : Budget r1750Packed 1750 r1750Den 1536 1172 1729 := @join r1750Packed 1750 r1750Den 1536 768 404 1704 25 r1750Part2 r1750Part3
private theorem r1750S0N2708 : Budget r1750Packed 1750 r1750Den 0 2708 1825 := @join r1750Packed 1750 r1750Den 0 1536 1172 96 1729 r1750S0N1536 r1750S1536N1172
theorem r1750 : (∑ j : Row, |coeff 1750 j|) ≤ 8/10^11 :=
  close_row 1750 (p:=r1750Packed) (d:=r1750Den) (b:=1825) r1750Bits r1750Scale (by decide) r1750S0N2708
#print axioms r1750
end HopfSpec.MixedReport.FrozenRows.RowBatch
