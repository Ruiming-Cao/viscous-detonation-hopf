import Round2uBatch1632P0
import Round2uBatch1632P1
import Round2uBatch1632P2
import Round2uBatch1632P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1632S0N1536 : Budget r1632Packed 1632 r1632Den 0 1536 96 := @join r1632Packed 1632 r1632Den 0 768 768 48 48 r1632Part0 r1632Part1
private theorem r1632S1536N1172 : Budget r1632Packed 1632 r1632Den 1536 1172 540 := @join r1632Packed 1632 r1632Den 1536 768 404 515 25 r1632Part2 r1632Part3
private theorem r1632S0N2708 : Budget r1632Packed 1632 r1632Den 0 2708 636 := @join r1632Packed 1632 r1632Den 0 1536 1172 96 540 r1632S0N1536 r1632S1536N1172
theorem r1632 : (∑ j : Row, |coeff 1632 j|) ≤ 8/10^11 :=
  close_row 1632 (p:=r1632Packed) (d:=r1632Den) (b:=636) r1632Bits r1632Scale (by decide) r1632S0N2708
#print axioms r1632
end HopfSpec.MixedReport.FrozenRows.RowBatch
