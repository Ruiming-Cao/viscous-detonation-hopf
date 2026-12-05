import Round2uBatch0871P0
import Round2uBatch0871P1
import Round2uBatch0871P2
import Round2uBatch0871P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0871S0N1536 : Budget r0871Packed 871 r0871Den 0 1536 773 := @join r0871Packed 871 r0871Den 0 768 768 48 725 r0871Part0 r0871Part1
private theorem r0871S1536N1172 : Budget r0871Packed 871 r0871Den 1536 1172 749 := @join r0871Packed 871 r0871Den 1536 768 404 724 25 r0871Part2 r0871Part3
private theorem r0871S0N2708 : Budget r0871Packed 871 r0871Den 0 2708 1522 := @join r0871Packed 871 r0871Den 0 1536 1172 773 749 r0871S0N1536 r0871S1536N1172
theorem r0871 : (∑ j : Row, |coeff 871 j|) ≤ 8/10^11 :=
  close_row 871 (p:=r0871Packed) (d:=r0871Den) (b:=1522) r0871Bits r0871Scale (by decide) r0871S0N2708
#print axioms r0871
end HopfSpec.MixedReport.FrozenRows.RowBatch
