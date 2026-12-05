import Round2uBatch2457P0
import Round2uBatch2457P1
import Round2uBatch2457P2
import Round2uBatch2457P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2457S0N1536 : Budget r2457Packed 2457 r2457Den 0 1536 96 := @join r2457Packed 2457 r2457Den 0 768 768 48 48 r2457Part0 r2457Part1
private theorem r2457S1536N1172 : Budget r2457Packed 2457 r2457Den 1536 1172 3135 := @join r2457Packed 2457 r2457Den 1536 768 404 48 3087 r2457Part2 r2457Part3
private theorem r2457S0N2708 : Budget r2457Packed 2457 r2457Den 0 2708 3231 := @join r2457Packed 2457 r2457Den 0 1536 1172 96 3135 r2457S0N1536 r2457S1536N1172
theorem r2457 : (∑ j : Row, |coeff 2457 j|) ≤ 8/10^11 :=
  close_row 2457 (p:=r2457Packed) (d:=r2457Den) (b:=3231) r2457Bits r2457Scale (by decide) r2457S0N2708
#print axioms r2457
end HopfSpec.MixedReport.FrozenRows.RowBatch
