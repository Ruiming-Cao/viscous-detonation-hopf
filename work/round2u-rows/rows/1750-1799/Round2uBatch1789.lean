import Round2uBatch1789P0
import Round2uBatch1789P1
import Round2uBatch1789P2
import Round2uBatch1789P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1789S0N1536 : Budget r1789Packed 1789 r1789Den 0 1536 96 := @join r1789Packed 1789 r1789Den 0 768 768 48 48 r1789Part0 r1789Part1
private theorem r1789S1536N1172 : Budget r1789Packed 1789 r1789Den 1536 1172 901 := @join r1789Packed 1789 r1789Den 1536 768 404 876 25 r1789Part2 r1789Part3
private theorem r1789S0N2708 : Budget r1789Packed 1789 r1789Den 0 2708 997 := @join r1789Packed 1789 r1789Den 0 1536 1172 96 901 r1789S0N1536 r1789S1536N1172
theorem r1789 : (∑ j : Row, |coeff 1789 j|) ≤ 8/10^11 :=
  close_row 1789 (p:=r1789Packed) (d:=r1789Den) (b:=997) r1789Bits r1789Scale (by decide) r1789S0N2708
#print axioms r1789
end HopfSpec.MixedReport.FrozenRows.RowBatch
