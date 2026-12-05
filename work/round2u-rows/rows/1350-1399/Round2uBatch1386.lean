import Round2uBatch1386P0
import Round2uBatch1386P1
import Round2uBatch1386P2
import Round2uBatch1386P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1386S0N1536 : Budget r1386Packed 1386 r1386Den 0 1536 643 := @join r1386Packed 1386 r1386Den 0 768 768 48 595 r1386Part0 r1386Part1
private theorem r1386S1536N1172 : Budget r1386Packed 1386 r1386Den 1536 1172 2253 := @join r1386Packed 1386 r1386Den 1536 768 404 2227 26 r1386Part2 r1386Part3
private theorem r1386S0N2708 : Budget r1386Packed 1386 r1386Den 0 2708 2896 := @join r1386Packed 1386 r1386Den 0 1536 1172 643 2253 r1386S0N1536 r1386S1536N1172
theorem r1386 : (∑ j : Row, |coeff 1386 j|) ≤ 8/10^11 :=
  close_row 1386 (p:=r1386Packed) (d:=r1386Den) (b:=2896) r1386Bits r1386Scale (by decide) r1386S0N2708
#print axioms r1386
end HopfSpec.MixedReport.FrozenRows.RowBatch
