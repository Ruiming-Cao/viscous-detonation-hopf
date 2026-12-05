import Round2uBatch2413Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2413G144 : Budget r2413Packed 2413 r2413Den 2304 16 1 := by decide +kernel
private theorem r2413G145 : Budget r2413Packed 2413 r2413Den 2320 16 1 := by decide +kernel
private theorem r2413G146 : Budget r2413Packed 2413 r2413Den 2336 16 1 := by decide +kernel
private theorem r2413G147 : Budget r2413Packed 2413 r2413Den 2352 16 1 := by decide +kernel
private theorem r2413G148 : Budget r2413Packed 2413 r2413Den 2368 16 1 := by decide +kernel
private theorem r2413G149 : Budget r2413Packed 2413 r2413Den 2384 16 38 := by decide +kernel
private theorem r2413G150 : Budget r2413Packed 2413 r2413Den 2400 16 44 := by decide +kernel
private theorem r2413G151 : Budget r2413Packed 2413 r2413Den 2416 16 29 := by decide +kernel
private theorem r2413G152 : Budget r2413Packed 2413 r2413Den 2432 16 26 := by decide +kernel
private theorem r2413G153 : Budget r2413Packed 2413 r2413Den 2448 16 20 := by decide +kernel
private theorem r2413G154 : Budget r2413Packed 2413 r2413Den 2464 16 17 := by decide +kernel
private theorem r2413G155 : Budget r2413Packed 2413 r2413Den 2480 16 19 := by decide +kernel
private theorem r2413G156 : Budget r2413Packed 2413 r2413Den 2496 16 38 := by decide +kernel
private theorem r2413G157 : Budget r2413Packed 2413 r2413Den 2512 16 17 := by decide +kernel
private theorem r2413G158 : Budget r2413Packed 2413 r2413Den 2528 16 29 := by decide +kernel
private theorem r2413G159 : Budget r2413Packed 2413 r2413Den 2544 16 45 := by decide +kernel
private theorem r2413G160 : Budget r2413Packed 2413 r2413Den 2560 16 36 := by decide +kernel
private theorem r2413G161 : Budget r2413Packed 2413 r2413Den 2576 16 21 := by decide +kernel
private theorem r2413G162 : Budget r2413Packed 2413 r2413Den 2592 16 93 := by decide +kernel
private theorem r2413G163 : Budget r2413Packed 2413 r2413Den 2608 16 195 := by decide +kernel
private theorem r2413G164 : Budget r2413Packed 2413 r2413Den 2624 16 99 := by decide +kernel
private theorem r2413G165 : Budget r2413Packed 2413 r2413Den 2640 16 151 := by decide +kernel
private theorem r2413G166 : Budget r2413Packed 2413 r2413Den 2656 16 179 := by decide +kernel
private theorem r2413G167 : Budget r2413Packed 2413 r2413Den 2672 16 253 := by decide +kernel
private theorem r2413G168 : Budget r2413Packed 2413 r2413Den 2688 16 5 := by decide +kernel
private theorem r2413G169 : Budget r2413Packed 2413 r2413Den 2704 4 0 := by decide +kernel
private theorem r2413S2304N32 : Budget r2413Packed 2413 r2413Den 2304 32 2 := @join r2413Packed 2413 r2413Den 2304 16 16 1 1 r2413G144 r2413G145
private theorem r2413S2336N32 : Budget r2413Packed 2413 r2413Den 2336 32 2 := @join r2413Packed 2413 r2413Den 2336 16 16 1 1 r2413G146 r2413G147
private theorem r2413S2368N32 : Budget r2413Packed 2413 r2413Den 2368 32 39 := @join r2413Packed 2413 r2413Den 2368 16 16 1 38 r2413G148 r2413G149
private theorem r2413S2400N32 : Budget r2413Packed 2413 r2413Den 2400 32 73 := @join r2413Packed 2413 r2413Den 2400 16 16 44 29 r2413G150 r2413G151
private theorem r2413S2432N32 : Budget r2413Packed 2413 r2413Den 2432 32 46 := @join r2413Packed 2413 r2413Den 2432 16 16 26 20 r2413G152 r2413G153
private theorem r2413S2464N32 : Budget r2413Packed 2413 r2413Den 2464 32 36 := @join r2413Packed 2413 r2413Den 2464 16 16 17 19 r2413G154 r2413G155
private theorem r2413S2496N32 : Budget r2413Packed 2413 r2413Den 2496 32 55 := @join r2413Packed 2413 r2413Den 2496 16 16 38 17 r2413G156 r2413G157
private theorem r2413S2528N32 : Budget r2413Packed 2413 r2413Den 2528 32 74 := @join r2413Packed 2413 r2413Den 2528 16 16 29 45 r2413G158 r2413G159
private theorem r2413S2560N32 : Budget r2413Packed 2413 r2413Den 2560 32 57 := @join r2413Packed 2413 r2413Den 2560 16 16 36 21 r2413G160 r2413G161
private theorem r2413S2592N32 : Budget r2413Packed 2413 r2413Den 2592 32 288 := @join r2413Packed 2413 r2413Den 2592 16 16 93 195 r2413G162 r2413G163
private theorem r2413S2624N32 : Budget r2413Packed 2413 r2413Den 2624 32 250 := @join r2413Packed 2413 r2413Den 2624 16 16 99 151 r2413G164 r2413G165
private theorem r2413S2656N32 : Budget r2413Packed 2413 r2413Den 2656 32 432 := @join r2413Packed 2413 r2413Den 2656 16 16 179 253 r2413G166 r2413G167
private theorem r2413S2688N20 : Budget r2413Packed 2413 r2413Den 2688 20 5 := @join r2413Packed 2413 r2413Den 2688 16 4 5 0 r2413G168 r2413G169
private theorem r2413S2304N64 : Budget r2413Packed 2413 r2413Den 2304 64 4 := @join r2413Packed 2413 r2413Den 2304 32 32 2 2 r2413S2304N32 r2413S2336N32
private theorem r2413S2368N64 : Budget r2413Packed 2413 r2413Den 2368 64 112 := @join r2413Packed 2413 r2413Den 2368 32 32 39 73 r2413S2368N32 r2413S2400N32
private theorem r2413S2432N64 : Budget r2413Packed 2413 r2413Den 2432 64 82 := @join r2413Packed 2413 r2413Den 2432 32 32 46 36 r2413S2432N32 r2413S2464N32
private theorem r2413S2496N64 : Budget r2413Packed 2413 r2413Den 2496 64 129 := @join r2413Packed 2413 r2413Den 2496 32 32 55 74 r2413S2496N32 r2413S2528N32
private theorem r2413S2560N64 : Budget r2413Packed 2413 r2413Den 2560 64 345 := @join r2413Packed 2413 r2413Den 2560 32 32 57 288 r2413S2560N32 r2413S2592N32
private theorem r2413S2624N64 : Budget r2413Packed 2413 r2413Den 2624 64 682 := @join r2413Packed 2413 r2413Den 2624 32 32 250 432 r2413S2624N32 r2413S2656N32
private theorem r2413S2304N128 : Budget r2413Packed 2413 r2413Den 2304 128 116 := @join r2413Packed 2413 r2413Den 2304 64 64 4 112 r2413S2304N64 r2413S2368N64
private theorem r2413S2432N128 : Budget r2413Packed 2413 r2413Den 2432 128 211 := @join r2413Packed 2413 r2413Den 2432 64 64 82 129 r2413S2432N64 r2413S2496N64
private theorem r2413S2560N128 : Budget r2413Packed 2413 r2413Den 2560 128 1027 := @join r2413Packed 2413 r2413Den 2560 64 64 345 682 r2413S2560N64 r2413S2624N64
private theorem r2413S2304N256 : Budget r2413Packed 2413 r2413Den 2304 256 327 := @join r2413Packed 2413 r2413Den 2304 128 128 116 211 r2413S2304N128 r2413S2432N128
private theorem r2413S2560N148 : Budget r2413Packed 2413 r2413Den 2560 148 1032 := @join r2413Packed 2413 r2413Den 2560 128 20 1027 5 r2413S2560N128 r2413S2688N20
private theorem r2413S2304N404 : Budget r2413Packed 2413 r2413Den 2304 404 1359 := @join r2413Packed 2413 r2413Den 2304 256 148 327 1032 r2413S2304N256 r2413S2560N148
theorem r2413Part3 : Budget r2413Packed 2413 r2413Den 2304 404 1359 := r2413S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
