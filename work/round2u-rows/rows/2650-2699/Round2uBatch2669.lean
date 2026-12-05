import Round2uBatch2669P0
import Round2uBatch2669P1
import Round2uBatch2669P2
import Round2uBatch2669P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2669S0N1536 : Budget r2669Packed 2669 r2669Den 0 1536 96 := @join r2669Packed 2669 r2669Den 0 768 768 48 48 r2669Part0 r2669Part1
private theorem r2669S1536N1172 : Budget r2669Packed 2669 r2669Den 1536 1172 1214 := @join r2669Packed 2669 r2669Den 1536 768 404 48 1166 r2669Part2 r2669Part3
private theorem r2669S0N2708 : Budget r2669Packed 2669 r2669Den 0 2708 1310 := @join r2669Packed 2669 r2669Den 0 1536 1172 96 1214 r2669S0N1536 r2669S1536N1172
theorem r2669 : (∑ j : Row, |coeff 2669 j|) ≤ 8/10^11 :=
  close_row 2669 (p:=r2669Packed) (d:=r2669Den) (b:=1310) r2669Bits r2669Scale (by decide) r2669S0N2708
#print axioms r2669
end HopfSpec.MixedReport.FrozenRows.RowBatch
