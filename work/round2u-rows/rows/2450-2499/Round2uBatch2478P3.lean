import Round2uBatch2478Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2478G144 : Budget r2478Packed 2478 r2478Den 2304 16 1 := by decide +kernel
private theorem r2478G145 : Budget r2478Packed 2478 r2478Den 2320 16 1 := by decide +kernel
private theorem r2478G146 : Budget r2478Packed 2478 r2478Den 2336 16 1 := by decide +kernel
private theorem r2478G147 : Budget r2478Packed 2478 r2478Den 2352 16 1 := by decide +kernel
private theorem r2478G148 : Budget r2478Packed 2478 r2478Den 2368 16 9 := by decide +kernel
private theorem r2478G149 : Budget r2478Packed 2478 r2478Den 2384 16 622 := by decide +kernel
private theorem r2478G150 : Budget r2478Packed 2478 r2478Den 2400 16 170 := by decide +kernel
private theorem r2478G151 : Budget r2478Packed 2478 r2478Den 2416 16 157 := by decide +kernel
private theorem r2478G152 : Budget r2478Packed 2478 r2478Den 2432 16 178 := by decide +kernel
private theorem r2478G153 : Budget r2478Packed 2478 r2478Den 2448 16 112 := by decide +kernel
private theorem r2478G154 : Budget r2478Packed 2478 r2478Den 2464 16 51 := by decide +kernel
private theorem r2478G155 : Budget r2478Packed 2478 r2478Den 2480 16 79 := by decide +kernel
private theorem r2478G156 : Budget r2478Packed 2478 r2478Den 2496 16 91 := by decide +kernel
private theorem r2478G157 : Budget r2478Packed 2478 r2478Den 2512 16 102 := by decide +kernel
private theorem r2478G158 : Budget r2478Packed 2478 r2478Den 2528 16 64 := by decide +kernel
private theorem r2478G159 : Budget r2478Packed 2478 r2478Den 2544 16 206 := by decide +kernel
private theorem r2478G160 : Budget r2478Packed 2478 r2478Den 2560 16 286 := by decide +kernel
private theorem r2478G161 : Budget r2478Packed 2478 r2478Den 2576 16 403 := by decide +kernel
private theorem r2478G162 : Budget r2478Packed 2478 r2478Den 2592 16 339 := by decide +kernel
private theorem r2478G163 : Budget r2478Packed 2478 r2478Den 2608 16 553 := by decide +kernel
private theorem r2478G164 : Budget r2478Packed 2478 r2478Den 2624 16 578 := by decide +kernel
private theorem r2478G165 : Budget r2478Packed 2478 r2478Den 2640 16 661 := by decide +kernel
private theorem r2478G166 : Budget r2478Packed 2478 r2478Den 2656 16 821 := by decide +kernel
private theorem r2478G167 : Budget r2478Packed 2478 r2478Den 2672 16 901 := by decide +kernel
private theorem r2478G168 : Budget r2478Packed 2478 r2478Den 2688 16 17 := by decide +kernel
private theorem r2478G169 : Budget r2478Packed 2478 r2478Den 2704 4 0 := by decide +kernel
private theorem r2478S2304N32 : Budget r2478Packed 2478 r2478Den 2304 32 2 := @join r2478Packed 2478 r2478Den 2304 16 16 1 1 r2478G144 r2478G145
private theorem r2478S2336N32 : Budget r2478Packed 2478 r2478Den 2336 32 2 := @join r2478Packed 2478 r2478Den 2336 16 16 1 1 r2478G146 r2478G147
private theorem r2478S2368N32 : Budget r2478Packed 2478 r2478Den 2368 32 631 := @join r2478Packed 2478 r2478Den 2368 16 16 9 622 r2478G148 r2478G149
private theorem r2478S2400N32 : Budget r2478Packed 2478 r2478Den 2400 32 327 := @join r2478Packed 2478 r2478Den 2400 16 16 170 157 r2478G150 r2478G151
private theorem r2478S2432N32 : Budget r2478Packed 2478 r2478Den 2432 32 290 := @join r2478Packed 2478 r2478Den 2432 16 16 178 112 r2478G152 r2478G153
private theorem r2478S2464N32 : Budget r2478Packed 2478 r2478Den 2464 32 130 := @join r2478Packed 2478 r2478Den 2464 16 16 51 79 r2478G154 r2478G155
private theorem r2478S2496N32 : Budget r2478Packed 2478 r2478Den 2496 32 193 := @join r2478Packed 2478 r2478Den 2496 16 16 91 102 r2478G156 r2478G157
private theorem r2478S2528N32 : Budget r2478Packed 2478 r2478Den 2528 32 270 := @join r2478Packed 2478 r2478Den 2528 16 16 64 206 r2478G158 r2478G159
private theorem r2478S2560N32 : Budget r2478Packed 2478 r2478Den 2560 32 689 := @join r2478Packed 2478 r2478Den 2560 16 16 286 403 r2478G160 r2478G161
private theorem r2478S2592N32 : Budget r2478Packed 2478 r2478Den 2592 32 892 := @join r2478Packed 2478 r2478Den 2592 16 16 339 553 r2478G162 r2478G163
private theorem r2478S2624N32 : Budget r2478Packed 2478 r2478Den 2624 32 1239 := @join r2478Packed 2478 r2478Den 2624 16 16 578 661 r2478G164 r2478G165
private theorem r2478S2656N32 : Budget r2478Packed 2478 r2478Den 2656 32 1722 := @join r2478Packed 2478 r2478Den 2656 16 16 821 901 r2478G166 r2478G167
private theorem r2478S2688N20 : Budget r2478Packed 2478 r2478Den 2688 20 17 := @join r2478Packed 2478 r2478Den 2688 16 4 17 0 r2478G168 r2478G169
private theorem r2478S2304N64 : Budget r2478Packed 2478 r2478Den 2304 64 4 := @join r2478Packed 2478 r2478Den 2304 32 32 2 2 r2478S2304N32 r2478S2336N32
private theorem r2478S2368N64 : Budget r2478Packed 2478 r2478Den 2368 64 958 := @join r2478Packed 2478 r2478Den 2368 32 32 631 327 r2478S2368N32 r2478S2400N32
private theorem r2478S2432N64 : Budget r2478Packed 2478 r2478Den 2432 64 420 := @join r2478Packed 2478 r2478Den 2432 32 32 290 130 r2478S2432N32 r2478S2464N32
private theorem r2478S2496N64 : Budget r2478Packed 2478 r2478Den 2496 64 463 := @join r2478Packed 2478 r2478Den 2496 32 32 193 270 r2478S2496N32 r2478S2528N32
private theorem r2478S2560N64 : Budget r2478Packed 2478 r2478Den 2560 64 1581 := @join r2478Packed 2478 r2478Den 2560 32 32 689 892 r2478S2560N32 r2478S2592N32
private theorem r2478S2624N64 : Budget r2478Packed 2478 r2478Den 2624 64 2961 := @join r2478Packed 2478 r2478Den 2624 32 32 1239 1722 r2478S2624N32 r2478S2656N32
private theorem r2478S2304N128 : Budget r2478Packed 2478 r2478Den 2304 128 962 := @join r2478Packed 2478 r2478Den 2304 64 64 4 958 r2478S2304N64 r2478S2368N64
private theorem r2478S2432N128 : Budget r2478Packed 2478 r2478Den 2432 128 883 := @join r2478Packed 2478 r2478Den 2432 64 64 420 463 r2478S2432N64 r2478S2496N64
private theorem r2478S2560N128 : Budget r2478Packed 2478 r2478Den 2560 128 4542 := @join r2478Packed 2478 r2478Den 2560 64 64 1581 2961 r2478S2560N64 r2478S2624N64
private theorem r2478S2304N256 : Budget r2478Packed 2478 r2478Den 2304 256 1845 := @join r2478Packed 2478 r2478Den 2304 128 128 962 883 r2478S2304N128 r2478S2432N128
private theorem r2478S2560N148 : Budget r2478Packed 2478 r2478Den 2560 148 4559 := @join r2478Packed 2478 r2478Den 2560 128 20 4542 17 r2478S2560N128 r2478S2688N20
private theorem r2478S2304N404 : Budget r2478Packed 2478 r2478Den 2304 404 6404 := @join r2478Packed 2478 r2478Den 2304 256 148 1845 4559 r2478S2304N256 r2478S2560N148
theorem r2478Part3 : Budget r2478Packed 2478 r2478Den 2304 404 6404 := r2478S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
