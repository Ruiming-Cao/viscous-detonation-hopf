import Round2uBatch2405P0
import Round2uBatch2405P1
import Round2uBatch2405P2
import Round2uBatch2405P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2405S0N1536 : Budget r2405Packed 2405 r2405Den 0 1536 96 := @join r2405Packed 2405 r2405Den 0 768 768 48 48 r2405Part0 r2405Part1
private theorem r2405S1536N1172 : Budget r2405Packed 2405 r2405Den 1536 1172 1187 := @join r2405Packed 2405 r2405Den 1536 768 404 48 1139 r2405Part2 r2405Part3
private theorem r2405S0N2708 : Budget r2405Packed 2405 r2405Den 0 2708 1283 := @join r2405Packed 2405 r2405Den 0 1536 1172 96 1187 r2405S0N1536 r2405S1536N1172
theorem r2405 : (∑ j : Row, |coeff 2405 j|) ≤ 8/10^11 :=
  close_row 2405 (p:=r2405Packed) (d:=r2405Den) (b:=1283) r2405Bits r2405Scale (by decide) r2405S0N2708
#print axioms r2405
end HopfSpec.MixedReport.FrozenRows.RowBatch
