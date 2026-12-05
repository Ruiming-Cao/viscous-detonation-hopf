import Round2uBatch2503P0
import Round2uBatch2503P1
import Round2uBatch2503P2
import Round2uBatch2503P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2503S0N1536 : Budget r2503Packed 2503 r2503Den 0 1536 96 := @join r2503Packed 2503 r2503Den 0 768 768 48 48 r2503Part0 r2503Part1
private theorem r2503S1536N1172 : Budget r2503Packed 2503 r2503Den 1536 1172 1627 := @join r2503Packed 2503 r2503Den 1536 768 404 48 1579 r2503Part2 r2503Part3
private theorem r2503S0N2708 : Budget r2503Packed 2503 r2503Den 0 2708 1723 := @join r2503Packed 2503 r2503Den 0 1536 1172 96 1627 r2503S0N1536 r2503S1536N1172
theorem r2503 : (∑ j : Row, |coeff 2503 j|) ≤ 8/10^11 :=
  close_row 2503 (p:=r2503Packed) (d:=r2503Den) (b:=1723) r2503Bits r2503Scale (by decide) r2503S0N2708
#print axioms r2503
end HopfSpec.MixedReport.FrozenRows.RowBatch
