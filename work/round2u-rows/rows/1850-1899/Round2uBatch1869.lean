import Round2uBatch1869P0
import Round2uBatch1869P1
import Round2uBatch1869P2
import Round2uBatch1869P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1869S0N1536 : Budget r1869Packed 1869 r1869Den 0 1536 96 := @join r1869Packed 1869 r1869Den 0 768 768 48 48 r1869Part0 r1869Part1
private theorem r1869S1536N1172 : Budget r1869Packed 1869 r1869Den 1536 1172 812 := @join r1869Packed 1869 r1869Den 1536 768 404 787 25 r1869Part2 r1869Part3
private theorem r1869S0N2708 : Budget r1869Packed 1869 r1869Den 0 2708 908 := @join r1869Packed 1869 r1869Den 0 1536 1172 96 812 r1869S0N1536 r1869S1536N1172
theorem r1869 : (∑ j : Row, |coeff 1869 j|) ≤ 8/10^11 :=
  close_row 1869 (p:=r1869Packed) (d:=r1869Den) (b:=908) r1869Bits r1869Scale (by decide) r1869S0N2708
#print axioms r1869
end HopfSpec.MixedReport.FrozenRows.RowBatch
