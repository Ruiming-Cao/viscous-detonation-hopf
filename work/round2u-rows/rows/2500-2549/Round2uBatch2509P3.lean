import Round2uBatch2509Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2509G144 : Budget r2509Packed 2509 r2509Den 2304 16 1 := by decide +kernel
private theorem r2509G145 : Budget r2509Packed 2509 r2509Den 2320 16 1 := by decide +kernel
private theorem r2509G146 : Budget r2509Packed 2509 r2509Den 2336 16 1 := by decide +kernel
private theorem r2509G147 : Budget r2509Packed 2509 r2509Den 2352 16 1 := by decide +kernel
private theorem r2509G148 : Budget r2509Packed 2509 r2509Den 2368 16 3 := by decide +kernel
private theorem r2509G149 : Budget r2509Packed 2509 r2509Den 2384 16 188 := by decide +kernel
private theorem r2509G150 : Budget r2509Packed 2509 r2509Den 2400 16 175 := by decide +kernel
private theorem r2509G151 : Budget r2509Packed 2509 r2509Den 2416 16 44 := by decide +kernel
private theorem r2509G152 : Budget r2509Packed 2509 r2509Den 2432 16 125 := by decide +kernel
private theorem r2509G153 : Budget r2509Packed 2509 r2509Den 2448 16 67 := by decide +kernel
private theorem r2509G154 : Budget r2509Packed 2509 r2509Den 2464 16 52 := by decide +kernel
private theorem r2509G155 : Budget r2509Packed 2509 r2509Den 2480 16 24 := by decide +kernel
private theorem r2509G156 : Budget r2509Packed 2509 r2509Den 2496 16 64 := by decide +kernel
private theorem r2509G157 : Budget r2509Packed 2509 r2509Den 2512 16 71 := by decide +kernel
private theorem r2509G158 : Budget r2509Packed 2509 r2509Den 2528 16 112 := by decide +kernel
private theorem r2509G159 : Budget r2509Packed 2509 r2509Den 2544 16 122 := by decide +kernel
private theorem r2509G160 : Budget r2509Packed 2509 r2509Den 2560 16 128 := by decide +kernel
private theorem r2509G161 : Budget r2509Packed 2509 r2509Den 2576 16 119 := by decide +kernel
private theorem r2509G162 : Budget r2509Packed 2509 r2509Den 2592 16 80 := by decide +kernel
private theorem r2509G163 : Budget r2509Packed 2509 r2509Den 2608 16 386 := by decide +kernel
private theorem r2509G164 : Budget r2509Packed 2509 r2509Den 2624 16 234 := by decide +kernel
private theorem r2509G165 : Budget r2509Packed 2509 r2509Den 2640 16 415 := by decide +kernel
private theorem r2509G166 : Budget r2509Packed 2509 r2509Den 2656 16 506 := by decide +kernel
private theorem r2509G167 : Budget r2509Packed 2509 r2509Den 2672 16 449 := by decide +kernel
private theorem r2509G168 : Budget r2509Packed 2509 r2509Den 2688 16 17 := by decide +kernel
private theorem r2509G169 : Budget r2509Packed 2509 r2509Den 2704 4 0 := by decide +kernel
private theorem r2509S2304N32 : Budget r2509Packed 2509 r2509Den 2304 32 2 := @join r2509Packed 2509 r2509Den 2304 16 16 1 1 r2509G144 r2509G145
private theorem r2509S2336N32 : Budget r2509Packed 2509 r2509Den 2336 32 2 := @join r2509Packed 2509 r2509Den 2336 16 16 1 1 r2509G146 r2509G147
private theorem r2509S2368N32 : Budget r2509Packed 2509 r2509Den 2368 32 191 := @join r2509Packed 2509 r2509Den 2368 16 16 3 188 r2509G148 r2509G149
private theorem r2509S2400N32 : Budget r2509Packed 2509 r2509Den 2400 32 219 := @join r2509Packed 2509 r2509Den 2400 16 16 175 44 r2509G150 r2509G151
private theorem r2509S2432N32 : Budget r2509Packed 2509 r2509Den 2432 32 192 := @join r2509Packed 2509 r2509Den 2432 16 16 125 67 r2509G152 r2509G153
private theorem r2509S2464N32 : Budget r2509Packed 2509 r2509Den 2464 32 76 := @join r2509Packed 2509 r2509Den 2464 16 16 52 24 r2509G154 r2509G155
private theorem r2509S2496N32 : Budget r2509Packed 2509 r2509Den 2496 32 135 := @join r2509Packed 2509 r2509Den 2496 16 16 64 71 r2509G156 r2509G157
private theorem r2509S2528N32 : Budget r2509Packed 2509 r2509Den 2528 32 234 := @join r2509Packed 2509 r2509Den 2528 16 16 112 122 r2509G158 r2509G159
private theorem r2509S2560N32 : Budget r2509Packed 2509 r2509Den 2560 32 247 := @join r2509Packed 2509 r2509Den 2560 16 16 128 119 r2509G160 r2509G161
private theorem r2509S2592N32 : Budget r2509Packed 2509 r2509Den 2592 32 466 := @join r2509Packed 2509 r2509Den 2592 16 16 80 386 r2509G162 r2509G163
private theorem r2509S2624N32 : Budget r2509Packed 2509 r2509Den 2624 32 649 := @join r2509Packed 2509 r2509Den 2624 16 16 234 415 r2509G164 r2509G165
private theorem r2509S2656N32 : Budget r2509Packed 2509 r2509Den 2656 32 955 := @join r2509Packed 2509 r2509Den 2656 16 16 506 449 r2509G166 r2509G167
private theorem r2509S2688N20 : Budget r2509Packed 2509 r2509Den 2688 20 17 := @join r2509Packed 2509 r2509Den 2688 16 4 17 0 r2509G168 r2509G169
private theorem r2509S2304N64 : Budget r2509Packed 2509 r2509Den 2304 64 4 := @join r2509Packed 2509 r2509Den 2304 32 32 2 2 r2509S2304N32 r2509S2336N32
private theorem r2509S2368N64 : Budget r2509Packed 2509 r2509Den 2368 64 410 := @join r2509Packed 2509 r2509Den 2368 32 32 191 219 r2509S2368N32 r2509S2400N32
private theorem r2509S2432N64 : Budget r2509Packed 2509 r2509Den 2432 64 268 := @join r2509Packed 2509 r2509Den 2432 32 32 192 76 r2509S2432N32 r2509S2464N32
private theorem r2509S2496N64 : Budget r2509Packed 2509 r2509Den 2496 64 369 := @join r2509Packed 2509 r2509Den 2496 32 32 135 234 r2509S2496N32 r2509S2528N32
private theorem r2509S2560N64 : Budget r2509Packed 2509 r2509Den 2560 64 713 := @join r2509Packed 2509 r2509Den 2560 32 32 247 466 r2509S2560N32 r2509S2592N32
private theorem r2509S2624N64 : Budget r2509Packed 2509 r2509Den 2624 64 1604 := @join r2509Packed 2509 r2509Den 2624 32 32 649 955 r2509S2624N32 r2509S2656N32
private theorem r2509S2304N128 : Budget r2509Packed 2509 r2509Den 2304 128 414 := @join r2509Packed 2509 r2509Den 2304 64 64 4 410 r2509S2304N64 r2509S2368N64
private theorem r2509S2432N128 : Budget r2509Packed 2509 r2509Den 2432 128 637 := @join r2509Packed 2509 r2509Den 2432 64 64 268 369 r2509S2432N64 r2509S2496N64
private theorem r2509S2560N128 : Budget r2509Packed 2509 r2509Den 2560 128 2317 := @join r2509Packed 2509 r2509Den 2560 64 64 713 1604 r2509S2560N64 r2509S2624N64
private theorem r2509S2304N256 : Budget r2509Packed 2509 r2509Den 2304 256 1051 := @join r2509Packed 2509 r2509Den 2304 128 128 414 637 r2509S2304N128 r2509S2432N128
private theorem r2509S2560N148 : Budget r2509Packed 2509 r2509Den 2560 148 2334 := @join r2509Packed 2509 r2509Den 2560 128 20 2317 17 r2509S2560N128 r2509S2688N20
private theorem r2509S2304N404 : Budget r2509Packed 2509 r2509Den 2304 404 3385 := @join r2509Packed 2509 r2509Den 2304 256 148 1051 2334 r2509S2304N256 r2509S2560N148
theorem r2509Part3 : Budget r2509Packed 2509 r2509Den 2304 404 3385 := r2509S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
