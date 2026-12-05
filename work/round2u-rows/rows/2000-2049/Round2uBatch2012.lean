import Round2uBatch2012P0
import Round2uBatch2012P1
import Round2uBatch2012P2
import Round2uBatch2012P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2012S0N1536 : Budget r2012Packed 2012 r2012Den 0 1536 96 := @join r2012Packed 2012 r2012Den 0 768 768 48 48 r2012Part0 r2012Part1
private theorem r2012S1536N1172 : Budget r2012Packed 2012 r2012Den 1536 1172 205 := @join r2012Packed 2012 r2012Den 1536 768 404 180 25 r2012Part2 r2012Part3
private theorem r2012S0N2708 : Budget r2012Packed 2012 r2012Den 0 2708 301 := @join r2012Packed 2012 r2012Den 0 1536 1172 96 205 r2012S0N1536 r2012S1536N1172
theorem r2012 : (∑ j : Row, |coeff 2012 j|) ≤ 8/10^11 :=
  close_row 2012 (p:=r2012Packed) (d:=r2012Den) (b:=301) r2012Bits r2012Scale (by decide) r2012S0N2708
#print axioms r2012
end HopfSpec.MixedReport.FrozenRows.RowBatch
