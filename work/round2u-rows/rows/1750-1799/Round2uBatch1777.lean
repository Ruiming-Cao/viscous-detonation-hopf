import Round2uBatch1777P0
import Round2uBatch1777P1
import Round2uBatch1777P2
import Round2uBatch1777P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1777S0N1536 : Budget r1777Packed 1777 r1777Den 0 1536 96 := @join r1777Packed 1777 r1777Den 0 768 768 48 48 r1777Part0 r1777Part1
private theorem r1777S1536N1172 : Budget r1777Packed 1777 r1777Den 1536 1172 968 := @join r1777Packed 1777 r1777Den 1536 768 404 943 25 r1777Part2 r1777Part3
private theorem r1777S0N2708 : Budget r1777Packed 1777 r1777Den 0 2708 1064 := @join r1777Packed 1777 r1777Den 0 1536 1172 96 968 r1777S0N1536 r1777S1536N1172
theorem r1777 : (∑ j : Row, |coeff 1777 j|) ≤ 8/10^11 :=
  close_row 1777 (p:=r1777Packed) (d:=r1777Den) (b:=1064) r1777Bits r1777Scale (by decide) r1777S0N2708
#print axioms r1777
end HopfSpec.MixedReport.FrozenRows.RowBatch
