import Round2uBatch2301P0
import Round2uBatch2301P1
import Round2uBatch2301P2
import Round2uBatch2301P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2301S0N1536 : Budget r2301Packed 2301 r2301Den 0 1536 96 := @join r2301Packed 2301 r2301Den 0 768 768 48 48 r2301Part0 r2301Part1
private theorem r2301S1536N1172 : Budget r2301Packed 2301 r2301Den 1536 1172 251 := @join r2301Packed 2301 r2301Den 1536 768 404 88 163 r2301Part2 r2301Part3
private theorem r2301S0N2708 : Budget r2301Packed 2301 r2301Den 0 2708 347 := @join r2301Packed 2301 r2301Den 0 1536 1172 96 251 r2301S0N1536 r2301S1536N1172
theorem r2301 : (∑ j : Row, |coeff 2301 j|) ≤ 8/10^11 :=
  close_row 2301 (p:=r2301Packed) (d:=r2301Den) (b:=347) r2301Bits r2301Scale (by decide) r2301S0N2708
#print axioms r2301
end HopfSpec.MixedReport.FrozenRows.RowBatch
