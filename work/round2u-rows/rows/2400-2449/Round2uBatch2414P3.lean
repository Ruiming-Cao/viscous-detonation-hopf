import Round2uBatch2414Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2414G144 : Budget r2414Packed 2414 r2414Den 2304 16 1 := by decide +kernel
private theorem r2414G145 : Budget r2414Packed 2414 r2414Den 2320 16 1 := by decide +kernel
private theorem r2414G146 : Budget r2414Packed 2414 r2414Den 2336 16 1 := by decide +kernel
private theorem r2414G147 : Budget r2414Packed 2414 r2414Den 2352 16 1 := by decide +kernel
private theorem r2414G148 : Budget r2414Packed 2414 r2414Den 2368 16 3 := by decide +kernel
private theorem r2414G149 : Budget r2414Packed 2414 r2414Den 2384 16 79 := by decide +kernel
private theorem r2414G150 : Budget r2414Packed 2414 r2414Den 2400 16 52 := by decide +kernel
private theorem r2414G151 : Budget r2414Packed 2414 r2414Den 2416 16 29 := by decide +kernel
private theorem r2414G152 : Budget r2414Packed 2414 r2414Den 2432 16 44 := by decide +kernel
private theorem r2414G153 : Budget r2414Packed 2414 r2414Den 2448 16 24 := by decide +kernel
private theorem r2414G154 : Budget r2414Packed 2414 r2414Den 2464 16 54 := by decide +kernel
private theorem r2414G155 : Budget r2414Packed 2414 r2414Den 2480 16 35 := by decide +kernel
private theorem r2414G156 : Budget r2414Packed 2414 r2414Den 2496 16 34 := by decide +kernel
private theorem r2414G157 : Budget r2414Packed 2414 r2414Den 2512 16 42 := by decide +kernel
private theorem r2414G158 : Budget r2414Packed 2414 r2414Den 2528 16 71 := by decide +kernel
private theorem r2414G159 : Budget r2414Packed 2414 r2414Den 2544 16 48 := by decide +kernel
private theorem r2414G160 : Budget r2414Packed 2414 r2414Den 2560 16 66 := by decide +kernel
private theorem r2414G161 : Budget r2414Packed 2414 r2414Den 2576 16 107 := by decide +kernel
private theorem r2414G162 : Budget r2414Packed 2414 r2414Den 2592 16 189 := by decide +kernel
private theorem r2414G163 : Budget r2414Packed 2414 r2414Den 2608 16 192 := by decide +kernel
private theorem r2414G164 : Budget r2414Packed 2414 r2414Den 2624 16 185 := by decide +kernel
private theorem r2414G165 : Budget r2414Packed 2414 r2414Den 2640 16 440 := by decide +kernel
private theorem r2414G166 : Budget r2414Packed 2414 r2414Den 2656 16 533 := by decide +kernel
private theorem r2414G167 : Budget r2414Packed 2414 r2414Den 2672 16 277 := by decide +kernel
private theorem r2414G168 : Budget r2414Packed 2414 r2414Den 2688 16 8 := by decide +kernel
private theorem r2414G169 : Budget r2414Packed 2414 r2414Den 2704 4 0 := by decide +kernel
private theorem r2414S2304N32 : Budget r2414Packed 2414 r2414Den 2304 32 2 := @join r2414Packed 2414 r2414Den 2304 16 16 1 1 r2414G144 r2414G145
private theorem r2414S2336N32 : Budget r2414Packed 2414 r2414Den 2336 32 2 := @join r2414Packed 2414 r2414Den 2336 16 16 1 1 r2414G146 r2414G147
private theorem r2414S2368N32 : Budget r2414Packed 2414 r2414Den 2368 32 82 := @join r2414Packed 2414 r2414Den 2368 16 16 3 79 r2414G148 r2414G149
private theorem r2414S2400N32 : Budget r2414Packed 2414 r2414Den 2400 32 81 := @join r2414Packed 2414 r2414Den 2400 16 16 52 29 r2414G150 r2414G151
private theorem r2414S2432N32 : Budget r2414Packed 2414 r2414Den 2432 32 68 := @join r2414Packed 2414 r2414Den 2432 16 16 44 24 r2414G152 r2414G153
private theorem r2414S2464N32 : Budget r2414Packed 2414 r2414Den 2464 32 89 := @join r2414Packed 2414 r2414Den 2464 16 16 54 35 r2414G154 r2414G155
private theorem r2414S2496N32 : Budget r2414Packed 2414 r2414Den 2496 32 76 := @join r2414Packed 2414 r2414Den 2496 16 16 34 42 r2414G156 r2414G157
private theorem r2414S2528N32 : Budget r2414Packed 2414 r2414Den 2528 32 119 := @join r2414Packed 2414 r2414Den 2528 16 16 71 48 r2414G158 r2414G159
private theorem r2414S2560N32 : Budget r2414Packed 2414 r2414Den 2560 32 173 := @join r2414Packed 2414 r2414Den 2560 16 16 66 107 r2414G160 r2414G161
private theorem r2414S2592N32 : Budget r2414Packed 2414 r2414Den 2592 32 381 := @join r2414Packed 2414 r2414Den 2592 16 16 189 192 r2414G162 r2414G163
private theorem r2414S2624N32 : Budget r2414Packed 2414 r2414Den 2624 32 625 := @join r2414Packed 2414 r2414Den 2624 16 16 185 440 r2414G164 r2414G165
private theorem r2414S2656N32 : Budget r2414Packed 2414 r2414Den 2656 32 810 := @join r2414Packed 2414 r2414Den 2656 16 16 533 277 r2414G166 r2414G167
private theorem r2414S2688N20 : Budget r2414Packed 2414 r2414Den 2688 20 8 := @join r2414Packed 2414 r2414Den 2688 16 4 8 0 r2414G168 r2414G169
private theorem r2414S2304N64 : Budget r2414Packed 2414 r2414Den 2304 64 4 := @join r2414Packed 2414 r2414Den 2304 32 32 2 2 r2414S2304N32 r2414S2336N32
private theorem r2414S2368N64 : Budget r2414Packed 2414 r2414Den 2368 64 163 := @join r2414Packed 2414 r2414Den 2368 32 32 82 81 r2414S2368N32 r2414S2400N32
private theorem r2414S2432N64 : Budget r2414Packed 2414 r2414Den 2432 64 157 := @join r2414Packed 2414 r2414Den 2432 32 32 68 89 r2414S2432N32 r2414S2464N32
private theorem r2414S2496N64 : Budget r2414Packed 2414 r2414Den 2496 64 195 := @join r2414Packed 2414 r2414Den 2496 32 32 76 119 r2414S2496N32 r2414S2528N32
private theorem r2414S2560N64 : Budget r2414Packed 2414 r2414Den 2560 64 554 := @join r2414Packed 2414 r2414Den 2560 32 32 173 381 r2414S2560N32 r2414S2592N32
private theorem r2414S2624N64 : Budget r2414Packed 2414 r2414Den 2624 64 1435 := @join r2414Packed 2414 r2414Den 2624 32 32 625 810 r2414S2624N32 r2414S2656N32
private theorem r2414S2304N128 : Budget r2414Packed 2414 r2414Den 2304 128 167 := @join r2414Packed 2414 r2414Den 2304 64 64 4 163 r2414S2304N64 r2414S2368N64
private theorem r2414S2432N128 : Budget r2414Packed 2414 r2414Den 2432 128 352 := @join r2414Packed 2414 r2414Den 2432 64 64 157 195 r2414S2432N64 r2414S2496N64
private theorem r2414S2560N128 : Budget r2414Packed 2414 r2414Den 2560 128 1989 := @join r2414Packed 2414 r2414Den 2560 64 64 554 1435 r2414S2560N64 r2414S2624N64
private theorem r2414S2304N256 : Budget r2414Packed 2414 r2414Den 2304 256 519 := @join r2414Packed 2414 r2414Den 2304 128 128 167 352 r2414S2304N128 r2414S2432N128
private theorem r2414S2560N148 : Budget r2414Packed 2414 r2414Den 2560 148 1997 := @join r2414Packed 2414 r2414Den 2560 128 20 1989 8 r2414S2560N128 r2414S2688N20
private theorem r2414S2304N404 : Budget r2414Packed 2414 r2414Den 2304 404 2516 := @join r2414Packed 2414 r2414Den 2304 256 148 519 1997 r2414S2304N256 r2414S2560N148
theorem r2414Part3 : Budget r2414Packed 2414 r2414Den 2304 404 2516 := r2414S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
