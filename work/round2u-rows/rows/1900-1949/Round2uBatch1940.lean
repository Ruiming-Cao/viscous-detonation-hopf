import Round2uBatch1940P0
import Round2uBatch1940P1
import Round2uBatch1940P2
import Round2uBatch1940P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1940S0N1536 : Budget r1940Packed 1940 r1940Den 0 1536 96 := @join r1940Packed 1940 r1940Den 0 768 768 48 48 r1940Part0 r1940Part1
private theorem r1940S1536N1172 : Budget r1940Packed 1940 r1940Den 1536 1172 266 := @join r1940Packed 1940 r1940Den 1536 768 404 241 25 r1940Part2 r1940Part3
private theorem r1940S0N2708 : Budget r1940Packed 1940 r1940Den 0 2708 362 := @join r1940Packed 1940 r1940Den 0 1536 1172 96 266 r1940S0N1536 r1940S1536N1172
theorem r1940 : (∑ j : Row, |coeff 1940 j|) ≤ 8/10^11 :=
  close_row 1940 (p:=r1940Packed) (d:=r1940Den) (b:=362) r1940Bits r1940Scale (by decide) r1940S0N2708
#print axioms r1940
end HopfSpec.MixedReport.FrozenRows.RowBatch
