import Round2uBatch2266P0
import Round2uBatch2266P1
import Round2uBatch2266P2
import Round2uBatch2266P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2266S0N1536 : Budget r2266Packed 2266 r2266Den 0 1536 96 := @join r2266Packed 2266 r2266Den 0 768 768 48 48 r2266Part0 r2266Part1
private theorem r2266S1536N1172 : Budget r2266Packed 2266 r2266Den 1536 1172 240 := @join r2266Packed 2266 r2266Den 1536 768 404 132 108 r2266Part2 r2266Part3
private theorem r2266S0N2708 : Budget r2266Packed 2266 r2266Den 0 2708 336 := @join r2266Packed 2266 r2266Den 0 1536 1172 96 240 r2266S0N1536 r2266S1536N1172
theorem r2266 : (∑ j : Row, |coeff 2266 j|) ≤ 8/10^11 :=
  close_row 2266 (p:=r2266Packed) (d:=r2266Den) (b:=336) r2266Bits r2266Scale (by decide) r2266S0N2708
#print axioms r2266
end HopfSpec.MixedReport.FrozenRows.RowBatch
