import Round2uBatch2080P0
import Round2uBatch2080P1
import Round2uBatch2080P2
import Round2uBatch2080P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2080S0N1536 : Budget r2080Packed 2080 r2080Den 0 1536 96 := @join r2080Packed 2080 r2080Den 0 768 768 48 48 r2080Part0 r2080Part1
private theorem r2080S1536N1172 : Budget r2080Packed 2080 r2080Den 1536 1172 163 := @join r2080Packed 2080 r2080Den 1536 768 404 138 25 r2080Part2 r2080Part3
private theorem r2080S0N2708 : Budget r2080Packed 2080 r2080Den 0 2708 259 := @join r2080Packed 2080 r2080Den 0 1536 1172 96 163 r2080S0N1536 r2080S1536N1172
theorem r2080 : (∑ j : Row, |coeff 2080 j|) ≤ 8/10^11 :=
  close_row 2080 (p:=r2080Packed) (d:=r2080Den) (b:=259) r2080Bits r2080Scale (by decide) r2080S0N2708
#print axioms r2080
end HopfSpec.MixedReport.FrozenRows.RowBatch
