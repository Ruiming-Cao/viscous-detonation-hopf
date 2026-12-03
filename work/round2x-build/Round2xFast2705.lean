import Round2uRowBatch
namespace HopfSpec.MixedReport.FrozenRows.FastRows
open LeftArc.WeightedBatch FrozenMatching RowBatch
set_option maxHeartbeats 0
set_option maxRecDepth 20000
namespace R2705
private def packed : ℕ := (packed_f64_rows "r2705.bin" 1 2708)[0]!
private def den : ℤ := 0x62faf7795f480c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
private theorem raw_ok : packed=packedA[2705]! := by decide +kernel
private theorem den_ok : den=IntCheck.denominator 2705 := by decide +kernel
private theorem leaf0 : Budget packed 2705 den 0 64 1 := by decide +kernel
private theorem leaf64 : Budget packed 2705 den 64 64 1 := by decide +kernel
private theorem leaf128 : Budget packed 2705 den 128 64 1 := by decide +kernel
private theorem leaf192 : Budget packed 2705 den 192 64 1 := by decide +kernel
private theorem leaf256 : Budget packed 2705 den 256 64 1 := by decide +kernel
private theorem leaf320 : Budget packed 2705 den 320 64 1 := by decide +kernel
private theorem leaf384 : Budget packed 2705 den 384 64 1 := by decide +kernel
private theorem leaf448 : Budget packed 2705 den 448 64 1 := by decide +kernel
private theorem leaf512 : Budget packed 2705 den 512 64 1 := by decide +kernel
private theorem leaf576 : Budget packed 2705 den 576 64 1 := by decide +kernel
private theorem leaf640 : Budget packed 2705 den 640 64 1 := by decide +kernel
private theorem leaf704 : Budget packed 2705 den 704 64 1 := by decide +kernel
private theorem leaf768 : Budget packed 2705 den 768 64 1 := by decide +kernel
private theorem leaf832 : Budget packed 2705 den 832 64 1 := by decide +kernel
private theorem leaf896 : Budget packed 2705 den 896 64 1 := by decide +kernel
private theorem leaf960 : Budget packed 2705 den 960 64 1 := by decide +kernel
private theorem leaf1024 : Budget packed 2705 den 1024 64 1 := by decide +kernel
private theorem leaf1088 : Budget packed 2705 den 1088 64 1 := by decide +kernel
private theorem leaf1152 : Budget packed 2705 den 1152 64 1 := by decide +kernel
private theorem leaf1216 : Budget packed 2705 den 1216 64 1 := by decide +kernel
private theorem leaf1280 : Budget packed 2705 den 1280 64 1 := by decide +kernel
private theorem leaf1344 : Budget packed 2705 den 1344 64 1 := by decide +kernel
private theorem leaf1408 : Budget packed 2705 den 1408 64 1 := by decide +kernel
private theorem leaf1472 : Budget packed 2705 den 1472 64 1 := by decide +kernel
private theorem leaf1536 : Budget packed 2705 den 1536 64 1 := by decide +kernel
private theorem leaf1600 : Budget packed 2705 den 1600 64 1 := by decide +kernel
private theorem leaf1664 : Budget packed 2705 den 1664 64 1 := by decide +kernel
private theorem leaf1728 : Budget packed 2705 den 1728 64 1 := by decide +kernel
private theorem leaf1792 : Budget packed 2705 den 1792 64 1 := by decide +kernel
private theorem leaf1856 : Budget packed 2705 den 1856 64 1 := by decide +kernel
private theorem leaf1920 : Budget packed 2705 den 1920 64 1 := by decide +kernel
private theorem leaf1984 : Budget packed 2705 den 1984 64 1 := by decide +kernel
private theorem leaf2048 : Budget packed 2705 den 2048 64 1 := by decide +kernel
private theorem leaf2112 : Budget packed 2705 den 2112 64 1 := by decide +kernel
private theorem leaf2176 : Budget packed 2705 den 2176 64 1 := by decide +kernel
private theorem leaf2240 : Budget packed 2705 den 2240 64 1 := by decide +kernel
private theorem leaf2304 : Budget packed 2705 den 2304 64 1 := by decide +kernel
private theorem leaf2368 : Budget packed 2705 den 2368 64 8 := by decide +kernel
private theorem leaf2432 : Budget packed 2705 den 2432 64 10 := by decide +kernel
private theorem leaf2496 : Budget packed 2705 den 2496 64 16 := by decide +kernel
private theorem leaf2560 : Budget packed 2705 den 2560 64 30 := by decide +kernel
private theorem leaf2624 : Budget packed 2705 den 2624 64 86 := by decide +kernel
private theorem leaf2688 : Budget packed 2705 den 2688 20 305607 := by decide +kernel
private theorem join0n128 : Budget packed 2705 den 0 128 2 := @join packed 2705 den 0 64 64 1 1 leaf0 leaf64
private theorem join128n128 : Budget packed 2705 den 128 128 2 := @join packed 2705 den 128 64 64 1 1 leaf128 leaf192
private theorem join256n128 : Budget packed 2705 den 256 128 2 := @join packed 2705 den 256 64 64 1 1 leaf256 leaf320
private theorem join384n128 : Budget packed 2705 den 384 128 2 := @join packed 2705 den 384 64 64 1 1 leaf384 leaf448
private theorem join512n128 : Budget packed 2705 den 512 128 2 := @join packed 2705 den 512 64 64 1 1 leaf512 leaf576
private theorem join640n128 : Budget packed 2705 den 640 128 2 := @join packed 2705 den 640 64 64 1 1 leaf640 leaf704
private theorem join768n128 : Budget packed 2705 den 768 128 2 := @join packed 2705 den 768 64 64 1 1 leaf768 leaf832
private theorem join896n128 : Budget packed 2705 den 896 128 2 := @join packed 2705 den 896 64 64 1 1 leaf896 leaf960
private theorem join1024n128 : Budget packed 2705 den 1024 128 2 := @join packed 2705 den 1024 64 64 1 1 leaf1024 leaf1088
private theorem join1152n128 : Budget packed 2705 den 1152 128 2 := @join packed 2705 den 1152 64 64 1 1 leaf1152 leaf1216
private theorem join1280n128 : Budget packed 2705 den 1280 128 2 := @join packed 2705 den 1280 64 64 1 1 leaf1280 leaf1344
private theorem join1408n128 : Budget packed 2705 den 1408 128 2 := @join packed 2705 den 1408 64 64 1 1 leaf1408 leaf1472
private theorem join1536n128 : Budget packed 2705 den 1536 128 2 := @join packed 2705 den 1536 64 64 1 1 leaf1536 leaf1600
private theorem join1664n128 : Budget packed 2705 den 1664 128 2 := @join packed 2705 den 1664 64 64 1 1 leaf1664 leaf1728
private theorem join1792n128 : Budget packed 2705 den 1792 128 2 := @join packed 2705 den 1792 64 64 1 1 leaf1792 leaf1856
private theorem join1920n128 : Budget packed 2705 den 1920 128 2 := @join packed 2705 den 1920 64 64 1 1 leaf1920 leaf1984
private theorem join2048n128 : Budget packed 2705 den 2048 128 2 := @join packed 2705 den 2048 64 64 1 1 leaf2048 leaf2112
private theorem join2176n128 : Budget packed 2705 den 2176 128 2 := @join packed 2705 den 2176 64 64 1 1 leaf2176 leaf2240
private theorem join2304n128 : Budget packed 2705 den 2304 128 9 := @join packed 2705 den 2304 64 64 1 8 leaf2304 leaf2368
private theorem join2432n128 : Budget packed 2705 den 2432 128 26 := @join packed 2705 den 2432 64 64 10 16 leaf2432 leaf2496
private theorem join2560n128 : Budget packed 2705 den 2560 128 116 := @join packed 2705 den 2560 64 64 30 86 leaf2560 leaf2624
private theorem join0n256 : Budget packed 2705 den 0 256 4 := @join packed 2705 den 0 128 128 2 2 join0n128 join128n128
private theorem join256n256 : Budget packed 2705 den 256 256 4 := @join packed 2705 den 256 128 128 2 2 join256n128 join384n128
private theorem join512n256 : Budget packed 2705 den 512 256 4 := @join packed 2705 den 512 128 128 2 2 join512n128 join640n128
private theorem join768n256 : Budget packed 2705 den 768 256 4 := @join packed 2705 den 768 128 128 2 2 join768n128 join896n128
private theorem join1024n256 : Budget packed 2705 den 1024 256 4 := @join packed 2705 den 1024 128 128 2 2 join1024n128 join1152n128
private theorem join1280n256 : Budget packed 2705 den 1280 256 4 := @join packed 2705 den 1280 128 128 2 2 join1280n128 join1408n128
private theorem join1536n256 : Budget packed 2705 den 1536 256 4 := @join packed 2705 den 1536 128 128 2 2 join1536n128 join1664n128
private theorem join1792n256 : Budget packed 2705 den 1792 256 4 := @join packed 2705 den 1792 128 128 2 2 join1792n128 join1920n128
private theorem join2048n256 : Budget packed 2705 den 2048 256 4 := @join packed 2705 den 2048 128 128 2 2 join2048n128 join2176n128
private theorem join2304n256 : Budget packed 2705 den 2304 256 35 := @join packed 2705 den 2304 128 128 9 26 join2304n128 join2432n128
private theorem join2560n148 : Budget packed 2705 den 2560 148 305723 := @join packed 2705 den 2560 128 20 116 305607 join2560n128 leaf2688
private theorem join0n512 : Budget packed 2705 den 0 512 8 := @join packed 2705 den 0 256 256 4 4 join0n256 join256n256
private theorem join512n512 : Budget packed 2705 den 512 512 8 := @join packed 2705 den 512 256 256 4 4 join512n256 join768n256
private theorem join1024n512 : Budget packed 2705 den 1024 512 8 := @join packed 2705 den 1024 256 256 4 4 join1024n256 join1280n256
private theorem join1536n512 : Budget packed 2705 den 1536 512 8 := @join packed 2705 den 1536 256 256 4 4 join1536n256 join1792n256
private theorem join2048n512 : Budget packed 2705 den 2048 512 39 := @join packed 2705 den 2048 256 256 4 35 join2048n256 join2304n256
private theorem join0n1024 : Budget packed 2705 den 0 1024 16 := @join packed 2705 den 0 512 512 8 8 join0n512 join512n512
private theorem join1024n1024 : Budget packed 2705 den 1024 1024 16 := @join packed 2705 den 1024 512 512 8 8 join1024n512 join1536n512
private theorem join2048n660 : Budget packed 2705 den 2048 660 305762 := @join packed 2705 den 2048 512 148 39 305723 join2048n512 join2560n148
private theorem join0n2048 : Budget packed 2705 den 0 2048 32 := @join packed 2705 den 0 1024 1024 16 16 join0n1024 join1024n1024
private theorem join0n2708 : Budget packed 2705 den 0 2708 305794 := @join packed 2705 den 0 2048 660 32 305762 join0n2048 join2048n660
end R2705
open R2705
theorem r2705 : (∑ j : Row, |coeff 2705 j|) ≤ 8/10^11 :=
  close_row 2705 (p:=packed) (d:=den) (b:=305794) raw_ok den_ok (by decide) join0n2708
#print axioms r2705
end HopfSpec.MixedReport.FrozenRows.FastRows
