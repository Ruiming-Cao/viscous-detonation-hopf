import Round2uBatch2513P0
import Round2uBatch2513P1
import Round2uBatch2513P2
import Round2uBatch2513P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2513S0N1536 : Budget r2513Packed 2513 r2513Den 0 1536 96 := @join r2513Packed 2513 r2513Den 0 768 768 48 48 r2513Part0 r2513Part1
private theorem r2513S1536N1172 : Budget r2513Packed 2513 r2513Den 1536 1172 3602 := @join r2513Packed 2513 r2513Den 1536 768 404 48 3554 r2513Part2 r2513Part3
private theorem r2513S0N2708 : Budget r2513Packed 2513 r2513Den 0 2708 3698 := @join r2513Packed 2513 r2513Den 0 1536 1172 96 3602 r2513S0N1536 r2513S1536N1172
theorem r2513 : (∑ j : Row, |coeff 2513 j|) ≤ 8/10^11 :=
  close_row 2513 (p:=r2513Packed) (d:=r2513Den) (b:=3698) r2513Bits r2513Scale (by decide) r2513S0N2708
#print axioms r2513
end HopfSpec.MixedReport.FrozenRows.RowBatch
