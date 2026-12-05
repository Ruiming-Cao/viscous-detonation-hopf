import Round2uBatch2184P0
import Round2uBatch2184P1
import Round2uBatch2184P2
import Round2uBatch2184P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2184S0N1536 : Budget r2184Packed 2184 r2184Den 0 1536 96 := @join r2184Packed 2184 r2184Den 0 768 768 48 48 r2184Part0 r2184Part1
private theorem r2184S1536N1172 : Budget r2184Packed 2184 r2184Den 1536 1172 110 := @join r2184Packed 2184 r2184Den 1536 768 404 85 25 r2184Part2 r2184Part3
private theorem r2184S0N2708 : Budget r2184Packed 2184 r2184Den 0 2708 206 := @join r2184Packed 2184 r2184Den 0 1536 1172 96 110 r2184S0N1536 r2184S1536N1172
theorem r2184 : (∑ j : Row, |coeff 2184 j|) ≤ 8/10^11 :=
  close_row 2184 (p:=r2184Packed) (d:=r2184Den) (b:=206) r2184Bits r2184Scale (by decide) r2184S0N2708
#print axioms r2184
end HopfSpec.MixedReport.FrozenRows.RowBatch
