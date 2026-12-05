import Round2uBatch2152P0
import Round2uBatch2152P1
import Round2uBatch2152P2
import Round2uBatch2152P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2152S0N1536 : Budget r2152Packed 2152 r2152Den 0 1536 96 := @join r2152Packed 2152 r2152Den 0 768 768 48 48 r2152Part0 r2152Part1
private theorem r2152S1536N1172 : Budget r2152Packed 2152 r2152Den 1536 1172 111 := @join r2152Packed 2152 r2152Den 1536 768 404 86 25 r2152Part2 r2152Part3
private theorem r2152S0N2708 : Budget r2152Packed 2152 r2152Den 0 2708 207 := @join r2152Packed 2152 r2152Den 0 1536 1172 96 111 r2152S0N1536 r2152S1536N1172
theorem r2152 : (∑ j : Row, |coeff 2152 j|) ≤ 8/10^11 :=
  close_row 2152 (p:=r2152Packed) (d:=r2152Den) (b:=207) r2152Bits r2152Scale (by decide) r2152S0N2708
#print axioms r2152
end HopfSpec.MixedReport.FrozenRows.RowBatch
