import Round2uBatch0667P0
import Round2uBatch0667P1
import Round2uBatch0667P2
import Round2uBatch0667P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0667S0N1536 : Budget r0667Packed 667 r0667Den 0 1536 949 := @join r0667Packed 667 r0667Den 0 768 768 179 770 r0667Part0 r0667Part1
private theorem r0667S1536N1172 : Budget r0667Packed 667 r0667Den 1536 1172 757 := @join r0667Packed 667 r0667Den 1536 768 404 732 25 r0667Part2 r0667Part3
private theorem r0667S0N2708 : Budget r0667Packed 667 r0667Den 0 2708 1706 := @join r0667Packed 667 r0667Den 0 1536 1172 949 757 r0667S0N1536 r0667S1536N1172
theorem r0667 : (∑ j : Row, |coeff 667 j|) ≤ 8/10^11 :=
  close_row 667 (p:=r0667Packed) (d:=r0667Den) (b:=1706) r0667Bits r0667Scale (by decide) r0667S0N2708
#print axioms r0667
end HopfSpec.MixedReport.FrozenRows.RowBatch
