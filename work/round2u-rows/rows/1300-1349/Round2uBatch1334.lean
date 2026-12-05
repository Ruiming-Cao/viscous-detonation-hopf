import Round2uBatch1334P0
import Round2uBatch1334P1
import Round2uBatch1334P2
import Round2uBatch1334P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1334S0N1536 : Budget r1334Packed 1334 r1334Den 0 1536 777 := @join r1334Packed 1334 r1334Den 0 768 768 48 729 r1334Part0 r1334Part1
private theorem r1334S1536N1172 : Budget r1334Packed 1334 r1334Den 1536 1172 2418 := @join r1334Packed 1334 r1334Den 1536 768 404 2393 25 r1334Part2 r1334Part3
private theorem r1334S0N2708 : Budget r1334Packed 1334 r1334Den 0 2708 3195 := @join r1334Packed 1334 r1334Den 0 1536 1172 777 2418 r1334S0N1536 r1334S1536N1172
theorem r1334 : (∑ j : Row, |coeff 1334 j|) ≤ 8/10^11 :=
  close_row 1334 (p:=r1334Packed) (d:=r1334Den) (b:=3195) r1334Bits r1334Scale (by decide) r1334S0N2708
#print axioms r1334
end HopfSpec.MixedReport.FrozenRows.RowBatch
