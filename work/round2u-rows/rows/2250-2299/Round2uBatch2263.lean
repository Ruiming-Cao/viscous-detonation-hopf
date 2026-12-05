import Round2uBatch2263P0
import Round2uBatch2263P1
import Round2uBatch2263P2
import Round2uBatch2263P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2263S0N1536 : Budget r2263Packed 2263 r2263Den 0 1536 96 := @join r2263Packed 2263 r2263Den 0 768 768 48 48 r2263Part0 r2263Part1
private theorem r2263S1536N1172 : Budget r2263Packed 2263 r2263Den 1536 1172 160 := @join r2263Packed 2263 r2263Den 1536 768 404 114 46 r2263Part2 r2263Part3
private theorem r2263S0N2708 : Budget r2263Packed 2263 r2263Den 0 2708 256 := @join r2263Packed 2263 r2263Den 0 1536 1172 96 160 r2263S0N1536 r2263S1536N1172
theorem r2263 : (∑ j : Row, |coeff 2263 j|) ≤ 8/10^11 :=
  close_row 2263 (p:=r2263Packed) (d:=r2263Den) (b:=256) r2263Bits r2263Scale (by decide) r2263S0N2708
#print axioms r2263
end HopfSpec.MixedReport.FrozenRows.RowBatch
