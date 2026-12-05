import Round2uBatch2450P0
import Round2uBatch2450P1
import Round2uBatch2450P2
import Round2uBatch2450P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2450S0N1536 : Budget r2450Packed 2450 r2450Den 0 1536 96 := @join r2450Packed 2450 r2450Den 0 768 768 48 48 r2450Part0 r2450Part1
private theorem r2450S1536N1172 : Budget r2450Packed 2450 r2450Den 1536 1172 3936 := @join r2450Packed 2450 r2450Den 1536 768 404 48 3888 r2450Part2 r2450Part3
private theorem r2450S0N2708 : Budget r2450Packed 2450 r2450Den 0 2708 4032 := @join r2450Packed 2450 r2450Den 0 1536 1172 96 3936 r2450S0N1536 r2450S1536N1172
theorem r2450 : (∑ j : Row, |coeff 2450 j|) ≤ 8/10^11 :=
  close_row 2450 (p:=r2450Packed) (d:=r2450Den) (b:=4032) r2450Bits r2450Scale (by decide) r2450S0N2708
#print axioms r2450
end HopfSpec.MixedReport.FrozenRows.RowBatch
