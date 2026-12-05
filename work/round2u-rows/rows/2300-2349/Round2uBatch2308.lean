import Round2uBatch2308P0
import Round2uBatch2308P1
import Round2uBatch2308P2
import Round2uBatch2308P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2308S0N1536 : Budget r2308Packed 2308 r2308Den 0 1536 96 := @join r2308Packed 2308 r2308Den 0 768 768 48 48 r2308Part0 r2308Part1
private theorem r2308S1536N1172 : Budget r2308Packed 2308 r2308Den 1536 1172 139 := @join r2308Packed 2308 r2308Den 1536 768 404 50 89 r2308Part2 r2308Part3
private theorem r2308S0N2708 : Budget r2308Packed 2308 r2308Den 0 2708 235 := @join r2308Packed 2308 r2308Den 0 1536 1172 96 139 r2308S0N1536 r2308S1536N1172
theorem r2308 : (∑ j : Row, |coeff 2308 j|) ≤ 8/10^11 :=
  close_row 2308 (p:=r2308Packed) (d:=r2308Den) (b:=235) r2308Bits r2308Scale (by decide) r2308S0N2708
#print axioms r2308
end HopfSpec.MixedReport.FrozenRows.RowBatch
