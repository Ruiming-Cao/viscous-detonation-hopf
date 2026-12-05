import Round2uBatch2551P0
import Round2uBatch2551P1
import Round2uBatch2551P2
import Round2uBatch2551P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2551S0N1536 : Budget r2551Packed 2551 r2551Den 0 1536 96 := @join r2551Packed 2551 r2551Den 0 768 768 48 48 r2551Part0 r2551Part1
private theorem r2551S1536N1172 : Budget r2551Packed 2551 r2551Den 1536 1172 815 := @join r2551Packed 2551 r2551Den 1536 768 404 48 767 r2551Part2 r2551Part3
private theorem r2551S0N2708 : Budget r2551Packed 2551 r2551Den 0 2708 911 := @join r2551Packed 2551 r2551Den 0 1536 1172 96 815 r2551S0N1536 r2551S1536N1172
theorem r2551 : (∑ j : Row, |coeff 2551 j|) ≤ 8/10^11 :=
  close_row 2551 (p:=r2551Packed) (d:=r2551Den) (b:=911) r2551Bits r2551Scale (by decide) r2551S0N2708
#print axioms r2551
end HopfSpec.MixedReport.FrozenRows.RowBatch
