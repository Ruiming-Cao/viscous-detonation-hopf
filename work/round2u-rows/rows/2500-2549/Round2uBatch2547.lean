import Round2uBatch2547P0
import Round2uBatch2547P1
import Round2uBatch2547P2
import Round2uBatch2547P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2547S0N1536 : Budget r2547Packed 2547 r2547Den 0 1536 96 := @join r2547Packed 2547 r2547Den 0 768 768 48 48 r2547Part0 r2547Part1
private theorem r2547S1536N1172 : Budget r2547Packed 2547 r2547Den 1536 1172 843 := @join r2547Packed 2547 r2547Den 1536 768 404 48 795 r2547Part2 r2547Part3
private theorem r2547S0N2708 : Budget r2547Packed 2547 r2547Den 0 2708 939 := @join r2547Packed 2547 r2547Den 0 1536 1172 96 843 r2547S0N1536 r2547S1536N1172
theorem r2547 : (∑ j : Row, |coeff 2547 j|) ≤ 8/10^11 :=
  close_row 2547 (p:=r2547Packed) (d:=r2547Den) (b:=939) r2547Bits r2547Scale (by decide) r2547S0N2708
#print axioms r2547
end HopfSpec.MixedReport.FrozenRows.RowBatch
