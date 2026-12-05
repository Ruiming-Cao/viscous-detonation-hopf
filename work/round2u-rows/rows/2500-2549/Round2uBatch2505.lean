import Round2uBatch2505P0
import Round2uBatch2505P1
import Round2uBatch2505P2
import Round2uBatch2505P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2505S0N1536 : Budget r2505Packed 2505 r2505Den 0 1536 96 := @join r2505Packed 2505 r2505Den 0 768 768 48 48 r2505Part0 r2505Part1
private theorem r2505S1536N1172 : Budget r2505Packed 2505 r2505Den 1536 1172 3389 := @join r2505Packed 2505 r2505Den 1536 768 404 48 3341 r2505Part2 r2505Part3
private theorem r2505S0N2708 : Budget r2505Packed 2505 r2505Den 0 2708 3485 := @join r2505Packed 2505 r2505Den 0 1536 1172 96 3389 r2505S0N1536 r2505S1536N1172
theorem r2505 : (∑ j : Row, |coeff 2505 j|) ≤ 8/10^11 :=
  close_row 2505 (p:=r2505Packed) (d:=r2505Den) (b:=3485) r2505Bits r2505Scale (by decide) r2505S0N2708
#print axioms r2505
end HopfSpec.MixedReport.FrozenRows.RowBatch
