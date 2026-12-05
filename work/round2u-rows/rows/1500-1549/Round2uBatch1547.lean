import Round2uBatch1547P0
import Round2uBatch1547P1
import Round2uBatch1547P2
import Round2uBatch1547P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1547S0N1536 : Budget r1547Packed 1547 r1547Den 0 1536 101 := @join r1547Packed 1547 r1547Den 0 768 768 48 53 r1547Part0 r1547Part1
private theorem r1547S1536N1172 : Budget r1547Packed 1547 r1547Den 1536 1172 798 := @join r1547Packed 1547 r1547Den 1536 768 404 773 25 r1547Part2 r1547Part3
private theorem r1547S0N2708 : Budget r1547Packed 1547 r1547Den 0 2708 899 := @join r1547Packed 1547 r1547Den 0 1536 1172 101 798 r1547S0N1536 r1547S1536N1172
theorem r1547 : (∑ j : Row, |coeff 1547 j|) ≤ 8/10^11 :=
  close_row 1547 (p:=r1547Packed) (d:=r1547Den) (b:=899) r1547Bits r1547Scale (by decide) r1547S0N2708
#print axioms r1547
end HopfSpec.MixedReport.FrozenRows.RowBatch
