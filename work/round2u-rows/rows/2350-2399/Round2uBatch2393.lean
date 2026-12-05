import Round2uBatch2393P0
import Round2uBatch2393P1
import Round2uBatch2393P2
import Round2uBatch2393P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2393S0N1536 : Budget r2393Packed 2393 r2393Den 0 1536 96 := @join r2393Packed 2393 r2393Den 0 768 768 48 48 r2393Part0 r2393Part1
private theorem r2393S1536N1172 : Budget r2393Packed 2393 r2393Den 1536 1172 954 := @join r2393Packed 2393 r2393Den 1536 768 404 48 906 r2393Part2 r2393Part3
private theorem r2393S0N2708 : Budget r2393Packed 2393 r2393Den 0 2708 1050 := @join r2393Packed 2393 r2393Den 0 1536 1172 96 954 r2393S0N1536 r2393S1536N1172
theorem r2393 : (∑ j : Row, |coeff 2393 j|) ≤ 8/10^11 :=
  close_row 2393 (p:=r2393Packed) (d:=r2393Den) (b:=1050) r2393Bits r2393Scale (by decide) r2393S0N2708
#print axioms r2393
end HopfSpec.MixedReport.FrozenRows.RowBatch
