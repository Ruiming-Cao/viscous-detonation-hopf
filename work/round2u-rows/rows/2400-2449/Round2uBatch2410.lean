import Round2uBatch2410P0
import Round2uBatch2410P1
import Round2uBatch2410P2
import Round2uBatch2410P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2410S0N1536 : Budget r2410Packed 2410 r2410Den 0 1536 96 := @join r2410Packed 2410 r2410Den 0 768 768 48 48 r2410Part0 r2410Part1
private theorem r2410S1536N1172 : Budget r2410Packed 2410 r2410Den 1536 1172 2101 := @join r2410Packed 2410 r2410Den 1536 768 404 48 2053 r2410Part2 r2410Part3
private theorem r2410S0N2708 : Budget r2410Packed 2410 r2410Den 0 2708 2197 := @join r2410Packed 2410 r2410Den 0 1536 1172 96 2101 r2410S0N1536 r2410S1536N1172
theorem r2410 : (∑ j : Row, |coeff 2410 j|) ≤ 8/10^11 :=
  close_row 2410 (p:=r2410Packed) (d:=r2410Den) (b:=2197) r2410Bits r2410Scale (by decide) r2410S0N2708
#print axioms r2410
end HopfSpec.MixedReport.FrozenRows.RowBatch
