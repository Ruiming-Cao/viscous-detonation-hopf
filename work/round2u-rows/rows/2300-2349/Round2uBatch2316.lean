import Round2uBatch2316P0
import Round2uBatch2316P1
import Round2uBatch2316P2
import Round2uBatch2316P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2316S0N1536 : Budget r2316Packed 2316 r2316Den 0 1536 96 := @join r2316Packed 2316 r2316Den 0 768 768 48 48 r2316Part0 r2316Part1
private theorem r2316S1536N1172 : Budget r2316Packed 2316 r2316Den 1536 1172 149 := @join r2316Packed 2316 r2316Den 1536 768 404 48 101 r2316Part2 r2316Part3
private theorem r2316S0N2708 : Budget r2316Packed 2316 r2316Den 0 2708 245 := @join r2316Packed 2316 r2316Den 0 1536 1172 96 149 r2316S0N1536 r2316S1536N1172
theorem r2316 : (∑ j : Row, |coeff 2316 j|) ≤ 8/10^11 :=
  close_row 2316 (p:=r2316Packed) (d:=r2316Den) (b:=245) r2316Bits r2316Scale (by decide) r2316S0N2708
#print axioms r2316
end HopfSpec.MixedReport.FrozenRows.RowBatch
