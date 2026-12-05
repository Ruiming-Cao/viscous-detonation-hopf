import Round2uBatch2478P0
import Round2uBatch2478P1
import Round2uBatch2478P2
import Round2uBatch2478P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2478S0N1536 : Budget r2478Packed 2478 r2478Den 0 1536 96 := @join r2478Packed 2478 r2478Den 0 768 768 48 48 r2478Part0 r2478Part1
private theorem r2478S1536N1172 : Budget r2478Packed 2478 r2478Den 1536 1172 6452 := @join r2478Packed 2478 r2478Den 1536 768 404 48 6404 r2478Part2 r2478Part3
private theorem r2478S0N2708 : Budget r2478Packed 2478 r2478Den 0 2708 6548 := @join r2478Packed 2478 r2478Den 0 1536 1172 96 6452 r2478S0N1536 r2478S1536N1172
theorem r2478 : (∑ j : Row, |coeff 2478 j|) ≤ 8/10^11 :=
  close_row 2478 (p:=r2478Packed) (d:=r2478Den) (b:=6548) r2478Bits r2478Scale (by decide) r2478S0N2708
#print axioms r2478
end HopfSpec.MixedReport.FrozenRows.RowBatch
