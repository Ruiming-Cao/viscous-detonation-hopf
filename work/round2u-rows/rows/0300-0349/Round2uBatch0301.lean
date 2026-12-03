import Round2uBatch0301P0
import Round2uBatch0301P1
import Round2uBatch0301P2
import Round2uBatch0301P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0301S0N1536 : Budget r0301Packed 301 r0301Den 0 1536 2125 := @join r0301Packed 301 r0301Den 0 768 768 800 1325 r0301Part0 r0301Part1
private theorem r0301S1536N1172 : Budget r0301Packed 301 r0301Den 1536 1172 1382 := @join r0301Packed 301 r0301Den 1536 768 404 1357 25 r0301Part2 r0301Part3
private theorem r0301S0N2708 : Budget r0301Packed 301 r0301Den 0 2708 3507 := @join r0301Packed 301 r0301Den 0 1536 1172 2125 1382 r0301S0N1536 r0301S1536N1172
theorem r0301 : (∑ j : Row, |coeff 301 j|) ≤ 8/10^11 :=
  close_row 301 (p:=r0301Packed) (d:=r0301Den) (b:=3507) r0301Bits r0301Scale (by decide) r0301S0N2708
#print axioms r0301
end HopfSpec.MixedReport.FrozenRows.RowBatch
