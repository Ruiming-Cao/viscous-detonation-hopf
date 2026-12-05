import Round2uBatch2416P0
import Round2uBatch2416P1
import Round2uBatch2416P2
import Round2uBatch2416P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2416S0N1536 : Budget r2416Packed 2416 r2416Den 0 1536 96 := @join r2416Packed 2416 r2416Den 0 768 768 48 48 r2416Part0 r2416Part1
private theorem r2416S1536N1172 : Budget r2416Packed 2416 r2416Den 1536 1172 695 := @join r2416Packed 2416 r2416Den 1536 768 404 48 647 r2416Part2 r2416Part3
private theorem r2416S0N2708 : Budget r2416Packed 2416 r2416Den 0 2708 791 := @join r2416Packed 2416 r2416Den 0 1536 1172 96 695 r2416S0N1536 r2416S1536N1172
theorem r2416 : (∑ j : Row, |coeff 2416 j|) ≤ 8/10^11 :=
  close_row 2416 (p:=r2416Packed) (d:=r2416Den) (b:=791) r2416Bits r2416Scale (by decide) r2416S0N2708
#print axioms r2416
end HopfSpec.MixedReport.FrozenRows.RowBatch
