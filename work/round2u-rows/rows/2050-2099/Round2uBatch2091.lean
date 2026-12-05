import Round2uBatch2091P0
import Round2uBatch2091P1
import Round2uBatch2091P2
import Round2uBatch2091P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2091S0N1536 : Budget r2091Packed 2091 r2091Den 0 1536 96 := @join r2091Packed 2091 r2091Den 0 768 768 48 48 r2091Part0 r2091Part1
private theorem r2091S1536N1172 : Budget r2091Packed 2091 r2091Den 1536 1172 221 := @join r2091Packed 2091 r2091Den 1536 768 404 196 25 r2091Part2 r2091Part3
private theorem r2091S0N2708 : Budget r2091Packed 2091 r2091Den 0 2708 317 := @join r2091Packed 2091 r2091Den 0 1536 1172 96 221 r2091S0N1536 r2091S1536N1172
theorem r2091 : (∑ j : Row, |coeff 2091 j|) ≤ 8/10^11 :=
  close_row 2091 (p:=r2091Packed) (d:=r2091Den) (b:=317) r2091Bits r2091Scale (by decide) r2091S0N2708
#print axioms r2091
end HopfSpec.MixedReport.FrozenRows.RowBatch
