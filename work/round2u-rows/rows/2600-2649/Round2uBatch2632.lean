import Round2uBatch2632P0
import Round2uBatch2632P1
import Round2uBatch2632P2
import Round2uBatch2632P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2632S0N1536 : Budget r2632Packed 2632 r2632Den 0 1536 96 := @join r2632Packed 2632 r2632Den 0 768 768 48 48 r2632Part0 r2632Part1
private theorem r2632S1536N1172 : Budget r2632Packed 2632 r2632Den 1536 1172 443 := @join r2632Packed 2632 r2632Den 1536 768 404 48 395 r2632Part2 r2632Part3
private theorem r2632S0N2708 : Budget r2632Packed 2632 r2632Den 0 2708 539 := @join r2632Packed 2632 r2632Den 0 1536 1172 96 443 r2632S0N1536 r2632S1536N1172
theorem r2632 : (∑ j : Row, |coeff 2632 j|) ≤ 8/10^11 :=
  close_row 2632 (p:=r2632Packed) (d:=r2632Den) (b:=539) r2632Bits r2632Scale (by decide) r2632S0N2708
#print axioms r2632
end HopfSpec.MixedReport.FrozenRows.RowBatch
