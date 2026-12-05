import Round2uBatch2678P0
import Round2uBatch2678P1
import Round2uBatch2678P2
import Round2uBatch2678P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2678S0N1536 : Budget r2678Packed 2678 r2678Den 0 1536 96 := @join r2678Packed 2678 r2678Den 0 768 768 48 48 r2678Part0 r2678Part1
private theorem r2678S1536N1172 : Budget r2678Packed 2678 r2678Den 1536 1172 2323 := @join r2678Packed 2678 r2678Den 1536 768 404 48 2275 r2678Part2 r2678Part3
private theorem r2678S0N2708 : Budget r2678Packed 2678 r2678Den 0 2708 2419 := @join r2678Packed 2678 r2678Den 0 1536 1172 96 2323 r2678S0N1536 r2678S1536N1172
theorem r2678 : (∑ j : Row, |coeff 2678 j|) ≤ 8/10^11 :=
  close_row 2678 (p:=r2678Packed) (d:=r2678Den) (b:=2419) r2678Bits r2678Scale (by decide) r2678S0N2708
#print axioms r2678
end HopfSpec.MixedReport.FrozenRows.RowBatch
