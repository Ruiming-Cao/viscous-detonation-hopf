import Round2uBatch0547P0
import Round2uBatch0547P1
import Round2uBatch0547P2
import Round2uBatch0547P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0547S0N1536 : Budget r0547Packed 547 r0547Den 0 1536 1009 := @join r0547Packed 547 r0547Den 0 768 768 290 719 r0547Part0 r0547Part1
private theorem r0547S1536N1172 : Budget r0547Packed 547 r0547Den 1536 1172 798 := @join r0547Packed 547 r0547Den 1536 768 404 773 25 r0547Part2 r0547Part3
private theorem r0547S0N2708 : Budget r0547Packed 547 r0547Den 0 2708 1807 := @join r0547Packed 547 r0547Den 0 1536 1172 1009 798 r0547S0N1536 r0547S1536N1172
theorem r0547 : (∑ j : Row, |coeff 547 j|) ≤ 8/10^11 :=
  close_row 547 (p:=r0547Packed) (d:=r0547Den) (b:=1807) r0547Bits r0547Scale (by decide) r0547S0N2708
#print axioms r0547
end HopfSpec.MixedReport.FrozenRows.RowBatch
