import Round2uBatch2398P0
import Round2uBatch2398P1
import Round2uBatch2398P2
import Round2uBatch2398P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2398S0N1536 : Budget r2398Packed 2398 r2398Den 0 1536 96 := @join r2398Packed 2398 r2398Den 0 768 768 48 48 r2398Part0 r2398Part1
private theorem r2398S1536N1172 : Budget r2398Packed 2398 r2398Den 1536 1172 1615 := @join r2398Packed 2398 r2398Den 1536 768 404 48 1567 r2398Part2 r2398Part3
private theorem r2398S0N2708 : Budget r2398Packed 2398 r2398Den 0 2708 1711 := @join r2398Packed 2398 r2398Den 0 1536 1172 96 1615 r2398S0N1536 r2398S1536N1172
theorem r2398 : (∑ j : Row, |coeff 2398 j|) ≤ 8/10^11 :=
  close_row 2398 (p:=r2398Packed) (d:=r2398Den) (b:=1711) r2398Bits r2398Scale (by decide) r2398S0N2708
#print axioms r2398
end HopfSpec.MixedReport.FrozenRows.RowBatch
