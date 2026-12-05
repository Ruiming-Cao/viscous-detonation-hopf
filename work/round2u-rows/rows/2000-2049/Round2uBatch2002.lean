import Round2uBatch2002P0
import Round2uBatch2002P1
import Round2uBatch2002P2
import Round2uBatch2002P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2002S0N1536 : Budget r2002Packed 2002 r2002Den 0 1536 96 := @join r2002Packed 2002 r2002Den 0 768 768 48 48 r2002Part0 r2002Part1
private theorem r2002S1536N1172 : Budget r2002Packed 2002 r2002Den 1536 1172 803 := @join r2002Packed 2002 r2002Den 1536 768 404 777 26 r2002Part2 r2002Part3
private theorem r2002S0N2708 : Budget r2002Packed 2002 r2002Den 0 2708 899 := @join r2002Packed 2002 r2002Den 0 1536 1172 96 803 r2002S0N1536 r2002S1536N1172
theorem r2002 : (∑ j : Row, |coeff 2002 j|) ≤ 8/10^11 :=
  close_row 2002 (p:=r2002Packed) (d:=r2002Den) (b:=899) r2002Bits r2002Scale (by decide) r2002S0N2708
#print axioms r2002
end HopfSpec.MixedReport.FrozenRows.RowBatch
