import Round2uBatch0869P0
import Round2uBatch0869P1
import Round2uBatch0869P2
import Round2uBatch0869P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0869S0N1536 : Budget r0869Packed 869 r0869Den 0 1536 1381 := @join r0869Packed 869 r0869Den 0 768 768 48 1333 r0869Part0 r0869Part1
private theorem r0869S1536N1172 : Budget r0869Packed 869 r0869Den 1536 1172 1464 := @join r0869Packed 869 r0869Den 1536 768 404 1439 25 r0869Part2 r0869Part3
private theorem r0869S0N2708 : Budget r0869Packed 869 r0869Den 0 2708 2845 := @join r0869Packed 869 r0869Den 0 1536 1172 1381 1464 r0869S0N1536 r0869S1536N1172
theorem r0869 : (∑ j : Row, |coeff 869 j|) ≤ 8/10^11 :=
  close_row 869 (p:=r0869Packed) (d:=r0869Den) (b:=2845) r0869Bits r0869Scale (by decide) r0869S0N2708
#print axioms r0869
end HopfSpec.MixedReport.FrozenRows.RowBatch
