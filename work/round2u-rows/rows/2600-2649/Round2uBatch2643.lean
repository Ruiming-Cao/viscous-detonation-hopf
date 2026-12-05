import Round2uBatch2643P0
import Round2uBatch2643P1
import Round2uBatch2643P2
import Round2uBatch2643P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2643S0N1536 : Budget r2643Packed 2643 r2643Den 0 1536 96 := @join r2643Packed 2643 r2643Den 0 768 768 48 48 r2643Part0 r2643Part1
private theorem r2643S1536N1172 : Budget r2643Packed 2643 r2643Den 1536 1172 900 := @join r2643Packed 2643 r2643Den 1536 768 404 48 852 r2643Part2 r2643Part3
private theorem r2643S0N2708 : Budget r2643Packed 2643 r2643Den 0 2708 996 := @join r2643Packed 2643 r2643Den 0 1536 1172 96 900 r2643S0N1536 r2643S1536N1172
theorem r2643 : (∑ j : Row, |coeff 2643 j|) ≤ 8/10^11 :=
  close_row 2643 (p:=r2643Packed) (d:=r2643Den) (b:=996) r2643Bits r2643Scale (by decide) r2643S0N2708
#print axioms r2643
end HopfSpec.MixedReport.FrozenRows.RowBatch
