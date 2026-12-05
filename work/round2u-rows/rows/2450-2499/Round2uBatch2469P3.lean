import Round2uBatch2469Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2469G144 : Budget r2469Packed 2469 r2469Den 2304 16 1 := by decide +kernel
private theorem r2469G145 : Budget r2469Packed 2469 r2469Den 2320 16 1 := by decide +kernel
private theorem r2469G146 : Budget r2469Packed 2469 r2469Den 2336 16 1 := by decide +kernel
private theorem r2469G147 : Budget r2469Packed 2469 r2469Den 2352 16 1 := by decide +kernel
private theorem r2469G148 : Budget r2469Packed 2469 r2469Den 2368 16 3 := by decide +kernel
private theorem r2469G149 : Budget r2469Packed 2469 r2469Den 2384 16 123 := by decide +kernel
private theorem r2469G150 : Budget r2469Packed 2469 r2469Den 2400 16 66 := by decide +kernel
private theorem r2469G151 : Budget r2469Packed 2469 r2469Den 2416 16 74 := by decide +kernel
private theorem r2469G152 : Budget r2469Packed 2469 r2469Den 2432 16 85 := by decide +kernel
private theorem r2469G153 : Budget r2469Packed 2469 r2469Den 2448 16 89 := by decide +kernel
private theorem r2469G154 : Budget r2469Packed 2469 r2469Den 2464 16 83 := by decide +kernel
private theorem r2469G155 : Budget r2469Packed 2469 r2469Den 2480 16 52 := by decide +kernel
private theorem r2469G156 : Budget r2469Packed 2469 r2469Den 2496 16 62 := by decide +kernel
private theorem r2469G157 : Budget r2469Packed 2469 r2469Den 2512 16 75 := by decide +kernel
private theorem r2469G158 : Budget r2469Packed 2469 r2469Den 2528 16 57 := by decide +kernel
private theorem r2469G159 : Budget r2469Packed 2469 r2469Den 2544 16 161 := by decide +kernel
private theorem r2469G160 : Budget r2469Packed 2469 r2469Den 2560 16 130 := by decide +kernel
private theorem r2469G161 : Budget r2469Packed 2469 r2469Den 2576 16 161 := by decide +kernel
private theorem r2469G162 : Budget r2469Packed 2469 r2469Den 2592 16 206 := by decide +kernel
private theorem r2469G163 : Budget r2469Packed 2469 r2469Den 2608 16 222 := by decide +kernel
private theorem r2469G164 : Budget r2469Packed 2469 r2469Den 2624 16 479 := by decide +kernel
private theorem r2469G165 : Budget r2469Packed 2469 r2469Den 2640 16 307 := by decide +kernel
private theorem r2469G166 : Budget r2469Packed 2469 r2469Den 2656 16 514 := by decide +kernel
private theorem r2469G167 : Budget r2469Packed 2469 r2469Den 2672 16 338 := by decide +kernel
private theorem r2469G168 : Budget r2469Packed 2469 r2469Den 2688 16 12 := by decide +kernel
private theorem r2469G169 : Budget r2469Packed 2469 r2469Den 2704 4 0 := by decide +kernel
private theorem r2469S2304N32 : Budget r2469Packed 2469 r2469Den 2304 32 2 := @join r2469Packed 2469 r2469Den 2304 16 16 1 1 r2469G144 r2469G145
private theorem r2469S2336N32 : Budget r2469Packed 2469 r2469Den 2336 32 2 := @join r2469Packed 2469 r2469Den 2336 16 16 1 1 r2469G146 r2469G147
private theorem r2469S2368N32 : Budget r2469Packed 2469 r2469Den 2368 32 126 := @join r2469Packed 2469 r2469Den 2368 16 16 3 123 r2469G148 r2469G149
private theorem r2469S2400N32 : Budget r2469Packed 2469 r2469Den 2400 32 140 := @join r2469Packed 2469 r2469Den 2400 16 16 66 74 r2469G150 r2469G151
private theorem r2469S2432N32 : Budget r2469Packed 2469 r2469Den 2432 32 174 := @join r2469Packed 2469 r2469Den 2432 16 16 85 89 r2469G152 r2469G153
private theorem r2469S2464N32 : Budget r2469Packed 2469 r2469Den 2464 32 135 := @join r2469Packed 2469 r2469Den 2464 16 16 83 52 r2469G154 r2469G155
private theorem r2469S2496N32 : Budget r2469Packed 2469 r2469Den 2496 32 137 := @join r2469Packed 2469 r2469Den 2496 16 16 62 75 r2469G156 r2469G157
private theorem r2469S2528N32 : Budget r2469Packed 2469 r2469Den 2528 32 218 := @join r2469Packed 2469 r2469Den 2528 16 16 57 161 r2469G158 r2469G159
private theorem r2469S2560N32 : Budget r2469Packed 2469 r2469Den 2560 32 291 := @join r2469Packed 2469 r2469Den 2560 16 16 130 161 r2469G160 r2469G161
private theorem r2469S2592N32 : Budget r2469Packed 2469 r2469Den 2592 32 428 := @join r2469Packed 2469 r2469Den 2592 16 16 206 222 r2469G162 r2469G163
private theorem r2469S2624N32 : Budget r2469Packed 2469 r2469Den 2624 32 786 := @join r2469Packed 2469 r2469Den 2624 16 16 479 307 r2469G164 r2469G165
private theorem r2469S2656N32 : Budget r2469Packed 2469 r2469Den 2656 32 852 := @join r2469Packed 2469 r2469Den 2656 16 16 514 338 r2469G166 r2469G167
private theorem r2469S2688N20 : Budget r2469Packed 2469 r2469Den 2688 20 12 := @join r2469Packed 2469 r2469Den 2688 16 4 12 0 r2469G168 r2469G169
private theorem r2469S2304N64 : Budget r2469Packed 2469 r2469Den 2304 64 4 := @join r2469Packed 2469 r2469Den 2304 32 32 2 2 r2469S2304N32 r2469S2336N32
private theorem r2469S2368N64 : Budget r2469Packed 2469 r2469Den 2368 64 266 := @join r2469Packed 2469 r2469Den 2368 32 32 126 140 r2469S2368N32 r2469S2400N32
private theorem r2469S2432N64 : Budget r2469Packed 2469 r2469Den 2432 64 309 := @join r2469Packed 2469 r2469Den 2432 32 32 174 135 r2469S2432N32 r2469S2464N32
private theorem r2469S2496N64 : Budget r2469Packed 2469 r2469Den 2496 64 355 := @join r2469Packed 2469 r2469Den 2496 32 32 137 218 r2469S2496N32 r2469S2528N32
private theorem r2469S2560N64 : Budget r2469Packed 2469 r2469Den 2560 64 719 := @join r2469Packed 2469 r2469Den 2560 32 32 291 428 r2469S2560N32 r2469S2592N32
private theorem r2469S2624N64 : Budget r2469Packed 2469 r2469Den 2624 64 1638 := @join r2469Packed 2469 r2469Den 2624 32 32 786 852 r2469S2624N32 r2469S2656N32
private theorem r2469S2304N128 : Budget r2469Packed 2469 r2469Den 2304 128 270 := @join r2469Packed 2469 r2469Den 2304 64 64 4 266 r2469S2304N64 r2469S2368N64
private theorem r2469S2432N128 : Budget r2469Packed 2469 r2469Den 2432 128 664 := @join r2469Packed 2469 r2469Den 2432 64 64 309 355 r2469S2432N64 r2469S2496N64
private theorem r2469S2560N128 : Budget r2469Packed 2469 r2469Den 2560 128 2357 := @join r2469Packed 2469 r2469Den 2560 64 64 719 1638 r2469S2560N64 r2469S2624N64
private theorem r2469S2304N256 : Budget r2469Packed 2469 r2469Den 2304 256 934 := @join r2469Packed 2469 r2469Den 2304 128 128 270 664 r2469S2304N128 r2469S2432N128
private theorem r2469S2560N148 : Budget r2469Packed 2469 r2469Den 2560 148 2369 := @join r2469Packed 2469 r2469Den 2560 128 20 2357 12 r2469S2560N128 r2469S2688N20
private theorem r2469S2304N404 : Budget r2469Packed 2469 r2469Den 2304 404 3303 := @join r2469Packed 2469 r2469Den 2304 256 148 934 2369 r2469S2304N256 r2469S2560N148
theorem r2469Part3 : Budget r2469Packed 2469 r2469Den 2304 404 3303 := r2469S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
