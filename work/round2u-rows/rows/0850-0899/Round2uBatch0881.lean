import Round2uBatch0881P0
import Round2uBatch0881P1
import Round2uBatch0881P2
import Round2uBatch0881P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0881S0N1536 : Budget r0881Packed 881 r0881Den 0 1536 1286 := @join r0881Packed 881 r0881Den 0 768 768 48 1238 r0881Part0 r0881Part1
private theorem r0881S1536N1172 : Budget r0881Packed 881 r0881Den 1536 1172 1339 := @join r0881Packed 881 r0881Den 1536 768 404 1314 25 r0881Part2 r0881Part3
private theorem r0881S0N2708 : Budget r0881Packed 881 r0881Den 0 2708 2625 := @join r0881Packed 881 r0881Den 0 1536 1172 1286 1339 r0881S0N1536 r0881S1536N1172
theorem r0881 : (∑ j : Row, |coeff 881 j|) ≤ 8/10^11 :=
  close_row 881 (p:=r0881Packed) (d:=r0881Den) (b:=2625) r0881Bits r0881Scale (by decide) r0881S0N2708
#print axioms r0881
end HopfSpec.MixedReport.FrozenRows.RowBatch
