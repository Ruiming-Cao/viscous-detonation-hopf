import Round2uBatch2297P0
import Round2uBatch2297P1
import Round2uBatch2297P2
import Round2uBatch2297P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2297S0N1536 : Budget r2297Packed 2297 r2297Den 0 1536 96 := @join r2297Packed 2297 r2297Den 0 768 768 48 48 r2297Part0 r2297Part1
private theorem r2297S1536N1172 : Budget r2297Packed 2297 r2297Den 1536 1172 235 := @join r2297Packed 2297 r2297Den 1536 768 404 82 153 r2297Part2 r2297Part3
private theorem r2297S0N2708 : Budget r2297Packed 2297 r2297Den 0 2708 331 := @join r2297Packed 2297 r2297Den 0 1536 1172 96 235 r2297S0N1536 r2297S1536N1172
theorem r2297 : (∑ j : Row, |coeff 2297 j|) ≤ 8/10^11 :=
  close_row 2297 (p:=r2297Packed) (d:=r2297Den) (b:=331) r2297Bits r2297Scale (by decide) r2297S0N2708
#print axioms r2297
end HopfSpec.MixedReport.FrozenRows.RowBatch
