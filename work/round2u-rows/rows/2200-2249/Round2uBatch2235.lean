import Round2uBatch2235P0
import Round2uBatch2235P1
import Round2uBatch2235P2
import Round2uBatch2235P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2235S0N1536 : Budget r2235Packed 2235 r2235Den 0 1536 96 := @join r2235Packed 2235 r2235Den 0 768 768 48 48 r2235Part0 r2235Part1
private theorem r2235S1536N1172 : Budget r2235Packed 2235 r2235Den 1536 1172 152 := @join r2235Packed 2235 r2235Den 1536 768 404 120 32 r2235Part2 r2235Part3
private theorem r2235S0N2708 : Budget r2235Packed 2235 r2235Den 0 2708 248 := @join r2235Packed 2235 r2235Den 0 1536 1172 96 152 r2235S0N1536 r2235S1536N1172
theorem r2235 : (∑ j : Row, |coeff 2235 j|) ≤ 8/10^11 :=
  close_row 2235 (p:=r2235Packed) (d:=r2235Den) (b:=248) r2235Bits r2235Scale (by decide) r2235S0N2708
#print axioms r2235
end HopfSpec.MixedReport.FrozenRows.RowBatch
