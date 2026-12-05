import Round2uBatch2658P0
import Round2uBatch2658P1
import Round2uBatch2658P2
import Round2uBatch2658P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2658S0N1536 : Budget r2658Packed 2658 r2658Den 0 1536 96 := @join r2658Packed 2658 r2658Den 0 768 768 48 48 r2658Part0 r2658Part1
private theorem r2658S1536N1172 : Budget r2658Packed 2658 r2658Den 1536 1172 2770 := @join r2658Packed 2658 r2658Den 1536 768 404 48 2722 r2658Part2 r2658Part3
private theorem r2658S0N2708 : Budget r2658Packed 2658 r2658Den 0 2708 2866 := @join r2658Packed 2658 r2658Den 0 1536 1172 96 2770 r2658S0N1536 r2658S1536N1172
theorem r2658 : (∑ j : Row, |coeff 2658 j|) ≤ 8/10^11 :=
  close_row 2658 (p:=r2658Packed) (d:=r2658Den) (b:=2866) r2658Bits r2658Scale (by decide) r2658S0N2708
#print axioms r2658
end HopfSpec.MixedReport.FrozenRows.RowBatch
