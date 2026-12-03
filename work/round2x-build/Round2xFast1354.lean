import Round2uRowBatch
namespace HopfSpec.MixedReport.FrozenRows.FastRows
open LeftArc.WeightedBatch FrozenMatching RowBatch
set_option maxHeartbeats 0
set_option maxRecDepth 20000
namespace R1354
private def packed : ℕ := (packed_f64_rows "r1354.bin" 1 2708)[0]!
private def den : ℤ := 0x31be8cc4aa4fae00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
private theorem raw_ok : packed=packedA[1354]! := by decide +kernel
private theorem den_ok : den=IntCheck.denominator 1354 := by decide +kernel
private theorem leaf0 : Budget packed 1354 den 0 64 1 := by decide +kernel
private theorem leaf64 : Budget packed 1354 den 64 64 1 := by decide +kernel
private theorem leaf128 : Budget packed 1354 den 128 64 1 := by decide +kernel
private theorem leaf192 : Budget packed 1354 den 192 64 1 := by decide +kernel
private theorem leaf256 : Budget packed 1354 den 256 64 1 := by decide +kernel
private theorem leaf320 : Budget packed 1354 den 320 64 1 := by decide +kernel
private theorem leaf384 : Budget packed 1354 den 384 64 1 := by decide +kernel
private theorem leaf448 : Budget packed 1354 den 448 64 1 := by decide +kernel
private theorem leaf512 : Budget packed 1354 den 512 64 1 := by decide +kernel
private theorem leaf576 : Budget packed 1354 den 576 64 1 := by decide +kernel
private theorem leaf640 : Budget packed 1354 den 640 64 1 := by decide +kernel
private theorem leaf704 : Budget packed 1354 den 704 64 1 := by decide +kernel
private theorem leaf768 : Budget packed 1354 den 768 64 1 := by decide +kernel
private theorem leaf832 : Budget packed 1354 den 832 64 1 := by decide +kernel
private theorem leaf896 : Budget packed 1354 den 896 64 1 := by decide +kernel
private theorem leaf960 : Budget packed 1354 den 960 64 1 := by decide +kernel
private theorem leaf1024 : Budget packed 1354 den 1024 64 1 := by decide +kernel
private theorem leaf1088 : Budget packed 1354 den 1088 64 1 := by decide +kernel
private theorem leaf1152 : Budget packed 1354 den 1152 64 1 := by decide +kernel
private theorem leaf1216 : Budget packed 1354 den 1216 64 1 := by decide +kernel
private theorem leaf1280 : Budget packed 1354 den 1280 64 7 := by decide +kernel
private theorem leaf1344 : Budget packed 1354 den 1344 64 211 := by decide +kernel
private theorem leaf1408 : Budget packed 1354 den 1408 64 177 := by decide +kernel
private theorem leaf1472 : Budget packed 1354 den 1472 64 185 := by decide +kernel
private theorem leaf1536 : Budget packed 1354 den 1536 64 282 := by decide +kernel
private theorem leaf1600 : Budget packed 1354 den 1600 64 245 := by decide +kernel
private theorem leaf1664 : Budget packed 1354 den 1664 64 231 := by decide +kernel
private theorem leaf1728 : Budget packed 1354 den 1728 64 236 := by decide +kernel
private theorem leaf1792 : Budget packed 1354 den 1792 64 233 := by decide +kernel
private theorem leaf1856 : Budget packed 1354 den 1856 64 224 := by decide +kernel
private theorem leaf1920 : Budget packed 1354 den 1920 64 245 := by decide +kernel
private theorem leaf1984 : Budget packed 1354 den 1984 64 220 := by decide +kernel
private theorem leaf2048 : Budget packed 1354 den 2048 64 240 := by decide +kernel
private theorem leaf2112 : Budget packed 1354 den 2112 64 205 := by decide +kernel
private theorem leaf2176 : Budget packed 1354 den 2176 64 77 := by decide +kernel
private theorem leaf2240 : Budget packed 1354 den 2240 64 16 := by decide +kernel
private theorem leaf2304 : Budget packed 1354 den 2304 64 3 := by decide +kernel
private theorem leaf2368 : Budget packed 1354 den 2368 64 1 := by decide +kernel
private theorem leaf2432 : Budget packed 1354 den 2432 64 1 := by decide +kernel
private theorem leaf2496 : Budget packed 1354 den 2496 64 1 := by decide +kernel
private theorem leaf2560 : Budget packed 1354 den 2560 64 1 := by decide +kernel
private theorem leaf2624 : Budget packed 1354 den 2624 64 2 := by decide +kernel
private theorem leaf2688 : Budget packed 1354 den 2688 20 1 := by decide +kernel
private theorem join0n128 : Budget packed 1354 den 0 128 2 := @join packed 1354 den 0 64 64 1 1 leaf0 leaf64
private theorem join128n128 : Budget packed 1354 den 128 128 2 := @join packed 1354 den 128 64 64 1 1 leaf128 leaf192
private theorem join256n128 : Budget packed 1354 den 256 128 2 := @join packed 1354 den 256 64 64 1 1 leaf256 leaf320
private theorem join384n128 : Budget packed 1354 den 384 128 2 := @join packed 1354 den 384 64 64 1 1 leaf384 leaf448
private theorem join512n128 : Budget packed 1354 den 512 128 2 := @join packed 1354 den 512 64 64 1 1 leaf512 leaf576
private theorem join640n128 : Budget packed 1354 den 640 128 2 := @join packed 1354 den 640 64 64 1 1 leaf640 leaf704
private theorem join768n128 : Budget packed 1354 den 768 128 2 := @join packed 1354 den 768 64 64 1 1 leaf768 leaf832
private theorem join896n128 : Budget packed 1354 den 896 128 2 := @join packed 1354 den 896 64 64 1 1 leaf896 leaf960
private theorem join1024n128 : Budget packed 1354 den 1024 128 2 := @join packed 1354 den 1024 64 64 1 1 leaf1024 leaf1088
private theorem join1152n128 : Budget packed 1354 den 1152 128 2 := @join packed 1354 den 1152 64 64 1 1 leaf1152 leaf1216
private theorem join1280n128 : Budget packed 1354 den 1280 128 218 := @join packed 1354 den 1280 64 64 7 211 leaf1280 leaf1344
private theorem join1408n128 : Budget packed 1354 den 1408 128 362 := @join packed 1354 den 1408 64 64 177 185 leaf1408 leaf1472
private theorem join1536n128 : Budget packed 1354 den 1536 128 527 := @join packed 1354 den 1536 64 64 282 245 leaf1536 leaf1600
private theorem join1664n128 : Budget packed 1354 den 1664 128 467 := @join packed 1354 den 1664 64 64 231 236 leaf1664 leaf1728
private theorem join1792n128 : Budget packed 1354 den 1792 128 457 := @join packed 1354 den 1792 64 64 233 224 leaf1792 leaf1856
private theorem join1920n128 : Budget packed 1354 den 1920 128 465 := @join packed 1354 den 1920 64 64 245 220 leaf1920 leaf1984
private theorem join2048n128 : Budget packed 1354 den 2048 128 445 := @join packed 1354 den 2048 64 64 240 205 leaf2048 leaf2112
private theorem join2176n128 : Budget packed 1354 den 2176 128 93 := @join packed 1354 den 2176 64 64 77 16 leaf2176 leaf2240
private theorem join2304n128 : Budget packed 1354 den 2304 128 4 := @join packed 1354 den 2304 64 64 3 1 leaf2304 leaf2368
private theorem join2432n128 : Budget packed 1354 den 2432 128 2 := @join packed 1354 den 2432 64 64 1 1 leaf2432 leaf2496
private theorem join2560n128 : Budget packed 1354 den 2560 128 3 := @join packed 1354 den 2560 64 64 1 2 leaf2560 leaf2624
private theorem join0n256 : Budget packed 1354 den 0 256 4 := @join packed 1354 den 0 128 128 2 2 join0n128 join128n128
private theorem join256n256 : Budget packed 1354 den 256 256 4 := @join packed 1354 den 256 128 128 2 2 join256n128 join384n128
private theorem join512n256 : Budget packed 1354 den 512 256 4 := @join packed 1354 den 512 128 128 2 2 join512n128 join640n128
private theorem join768n256 : Budget packed 1354 den 768 256 4 := @join packed 1354 den 768 128 128 2 2 join768n128 join896n128
private theorem join1024n256 : Budget packed 1354 den 1024 256 4 := @join packed 1354 den 1024 128 128 2 2 join1024n128 join1152n128
private theorem join1280n256 : Budget packed 1354 den 1280 256 580 := @join packed 1354 den 1280 128 128 218 362 join1280n128 join1408n128
private theorem join1536n256 : Budget packed 1354 den 1536 256 994 := @join packed 1354 den 1536 128 128 527 467 join1536n128 join1664n128
private theorem join1792n256 : Budget packed 1354 den 1792 256 922 := @join packed 1354 den 1792 128 128 457 465 join1792n128 join1920n128
private theorem join2048n256 : Budget packed 1354 den 2048 256 538 := @join packed 1354 den 2048 128 128 445 93 join2048n128 join2176n128
private theorem join2304n256 : Budget packed 1354 den 2304 256 6 := @join packed 1354 den 2304 128 128 4 2 join2304n128 join2432n128
private theorem join2560n148 : Budget packed 1354 den 2560 148 4 := @join packed 1354 den 2560 128 20 3 1 join2560n128 leaf2688
private theorem join0n512 : Budget packed 1354 den 0 512 8 := @join packed 1354 den 0 256 256 4 4 join0n256 join256n256
private theorem join512n512 : Budget packed 1354 den 512 512 8 := @join packed 1354 den 512 256 256 4 4 join512n256 join768n256
private theorem join1024n512 : Budget packed 1354 den 1024 512 584 := @join packed 1354 den 1024 256 256 4 580 join1024n256 join1280n256
private theorem join1536n512 : Budget packed 1354 den 1536 512 1916 := @join packed 1354 den 1536 256 256 994 922 join1536n256 join1792n256
private theorem join2048n512 : Budget packed 1354 den 2048 512 544 := @join packed 1354 den 2048 256 256 538 6 join2048n256 join2304n256
private theorem join0n1024 : Budget packed 1354 den 0 1024 16 := @join packed 1354 den 0 512 512 8 8 join0n512 join512n512
private theorem join1024n1024 : Budget packed 1354 den 1024 1024 2500 := @join packed 1354 den 1024 512 512 584 1916 join1024n512 join1536n512
private theorem join2048n660 : Budget packed 1354 den 2048 660 548 := @join packed 1354 den 2048 512 148 544 4 join2048n512 join2560n148
private theorem join0n2048 : Budget packed 1354 den 0 2048 2516 := @join packed 1354 den 0 1024 1024 16 2500 join0n1024 join1024n1024
private theorem join0n2708 : Budget packed 1354 den 0 2708 3064 := @join packed 1354 den 0 2048 660 2516 548 join0n2048 join2048n660
end R1354
open R1354
theorem r1354 : (∑ j : Row, |coeff 1354 j|) ≤ 8/10^11 :=
  close_row 1354 (p:=packed) (d:=den) (b:=3064) raw_ok den_ok (by decide) join0n2708
#print axioms r1354
end HopfSpec.MixedReport.FrozenRows.FastRows
