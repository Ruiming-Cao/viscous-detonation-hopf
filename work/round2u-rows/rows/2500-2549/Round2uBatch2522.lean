import Round2uBatch2522P0
import Round2uBatch2522P1
import Round2uBatch2522P2
import Round2uBatch2522P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2522S0N1536 : Budget r2522Packed 2522 r2522Den 0 1536 96 := @join r2522Packed 2522 r2522Den 0 768 768 48 48 r2522Part0 r2522Part1
private theorem r2522S1536N1172 : Budget r2522Packed 2522 r2522Den 1536 1172 6653 := @join r2522Packed 2522 r2522Den 1536 768 404 48 6605 r2522Part2 r2522Part3
private theorem r2522S0N2708 : Budget r2522Packed 2522 r2522Den 0 2708 6749 := @join r2522Packed 2522 r2522Den 0 1536 1172 96 6653 r2522S0N1536 r2522S1536N1172
theorem r2522 : (∑ j : Row, |coeff 2522 j|) ≤ 8/10^11 :=
  close_row 2522 (p:=r2522Packed) (d:=r2522Den) (b:=6749) r2522Bits r2522Scale (by decide) r2522S0N2708
#print axioms r2522
end HopfSpec.MixedReport.FrozenRows.RowBatch
