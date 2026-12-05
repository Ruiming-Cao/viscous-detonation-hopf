import Round2uBatch2322P0
import Round2uBatch2322P1
import Round2uBatch2322P2
import Round2uBatch2322P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2322S0N1536 : Budget r2322Packed 2322 r2322Den 0 1536 96 := @join r2322Packed 2322 r2322Den 0 768 768 48 48 r2322Part0 r2322Part1
private theorem r2322S1536N1172 : Budget r2322Packed 2322 r2322Den 1536 1172 462 := @join r2322Packed 2322 r2322Den 1536 768 404 51 411 r2322Part2 r2322Part3
private theorem r2322S0N2708 : Budget r2322Packed 2322 r2322Den 0 2708 558 := @join r2322Packed 2322 r2322Den 0 1536 1172 96 462 r2322S0N1536 r2322S1536N1172
theorem r2322 : (∑ j : Row, |coeff 2322 j|) ≤ 8/10^11 :=
  close_row 2322 (p:=r2322Packed) (d:=r2322Den) (b:=558) r2322Bits r2322Scale (by decide) r2322S0N2708
#print axioms r2322
end HopfSpec.MixedReport.FrozenRows.RowBatch
