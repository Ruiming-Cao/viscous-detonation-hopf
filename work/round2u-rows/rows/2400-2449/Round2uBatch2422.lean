import Round2uBatch2422P0
import Round2uBatch2422P1
import Round2uBatch2422P2
import Round2uBatch2422P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2422S0N1536 : Budget r2422Packed 2422 r2422Den 0 1536 96 := @join r2422Packed 2422 r2422Den 0 768 768 48 48 r2422Part0 r2422Part1
private theorem r2422S1536N1172 : Budget r2422Packed 2422 r2422Den 1536 1172 2739 := @join r2422Packed 2422 r2422Den 1536 768 404 48 2691 r2422Part2 r2422Part3
private theorem r2422S0N2708 : Budget r2422Packed 2422 r2422Den 0 2708 2835 := @join r2422Packed 2422 r2422Den 0 1536 1172 96 2739 r2422S0N1536 r2422S1536N1172
theorem r2422 : (∑ j : Row, |coeff 2422 j|) ≤ 8/10^11 :=
  close_row 2422 (p:=r2422Packed) (d:=r2422Den) (b:=2835) r2422Bits r2422Scale (by decide) r2422S0N2708
#print axioms r2422
end HopfSpec.MixedReport.FrozenRows.RowBatch
