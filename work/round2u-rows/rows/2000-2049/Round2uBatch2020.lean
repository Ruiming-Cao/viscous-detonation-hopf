import Round2uBatch2020P0
import Round2uBatch2020P1
import Round2uBatch2020P2
import Round2uBatch2020P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2020S0N1536 : Budget r2020Packed 2020 r2020Den 0 1536 96 := @join r2020Packed 2020 r2020Den 0 768 768 48 48 r2020Part0 r2020Part1
private theorem r2020S1536N1172 : Budget r2020Packed 2020 r2020Den 1536 1172 248 := @join r2020Packed 2020 r2020Den 1536 768 404 223 25 r2020Part2 r2020Part3
private theorem r2020S0N2708 : Budget r2020Packed 2020 r2020Den 0 2708 344 := @join r2020Packed 2020 r2020Den 0 1536 1172 96 248 r2020S0N1536 r2020S1536N1172
theorem r2020 : (∑ j : Row, |coeff 2020 j|) ≤ 8/10^11 :=
  close_row 2020 (p:=r2020Packed) (d:=r2020Den) (b:=344) r2020Bits r2020Scale (by decide) r2020S0N2708
#print axioms r2020
end HopfSpec.MixedReport.FrozenRows.RowBatch
