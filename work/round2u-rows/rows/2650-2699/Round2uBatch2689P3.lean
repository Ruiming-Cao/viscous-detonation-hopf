import Round2uBatch2689Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2689G144 : Budget r2689Packed 2689 r2689Den 2304 16 1 := by decide +kernel
private theorem r2689G145 : Budget r2689Packed 2689 r2689Den 2320 16 1 := by decide +kernel
private theorem r2689G146 : Budget r2689Packed 2689 r2689Den 2336 16 1 := by decide +kernel
private theorem r2689G147 : Budget r2689Packed 2689 r2689Den 2352 16 1 := by decide +kernel
private theorem r2689G148 : Budget r2689Packed 2689 r2689Den 2368 16 1 := by decide +kernel
private theorem r2689G149 : Budget r2689Packed 2689 r2689Den 2384 16 39 := by decide +kernel
private theorem r2689G150 : Budget r2689Packed 2689 r2689Den 2400 16 35 := by decide +kernel
private theorem r2689G151 : Budget r2689Packed 2689 r2689Den 2416 16 22 := by decide +kernel
private theorem r2689G152 : Budget r2689Packed 2689 r2689Den 2432 16 20 := by decide +kernel
private theorem r2689G153 : Budget r2689Packed 2689 r2689Den 2448 16 12 := by decide +kernel
private theorem r2689G154 : Budget r2689Packed 2689 r2689Den 2464 16 14 := by decide +kernel
private theorem r2689G155 : Budget r2689Packed 2689 r2689Den 2480 16 19 := by decide +kernel
private theorem r2689G156 : Budget r2689Packed 2689 r2689Den 2496 16 17 := by decide +kernel
private theorem r2689G157 : Budget r2689Packed 2689 r2689Den 2512 16 16 := by decide +kernel
private theorem r2689G158 : Budget r2689Packed 2689 r2689Den 2528 16 29 := by decide +kernel
private theorem r2689G159 : Budget r2689Packed 2689 r2689Den 2544 16 53 := by decide +kernel
private theorem r2689G160 : Budget r2689Packed 2689 r2689Den 2560 16 40 := by decide +kernel
private theorem r2689G161 : Budget r2689Packed 2689 r2689Den 2576 16 54 := by decide +kernel
private theorem r2689G162 : Budget r2689Packed 2689 r2689Den 2592 16 61 := by decide +kernel
private theorem r2689G163 : Budget r2689Packed 2689 r2689Den 2608 16 94 := by decide +kernel
private theorem r2689G164 : Budget r2689Packed 2689 r2689Den 2624 16 71 := by decide +kernel
private theorem r2689G165 : Budget r2689Packed 2689 r2689Den 2640 16 88 := by decide +kernel
private theorem r2689G166 : Budget r2689Packed 2689 r2689Den 2656 16 198 := by decide +kernel
private theorem r2689G167 : Budget r2689Packed 2689 r2689Den 2672 16 171 := by decide +kernel
private theorem r2689G168 : Budget r2689Packed 2689 r2689Den 2688 16 6 := by decide +kernel
private theorem r2689G169 : Budget r2689Packed 2689 r2689Den 2704 4 0 := by decide +kernel
private theorem r2689S2304N32 : Budget r2689Packed 2689 r2689Den 2304 32 2 := @join r2689Packed 2689 r2689Den 2304 16 16 1 1 r2689G144 r2689G145
private theorem r2689S2336N32 : Budget r2689Packed 2689 r2689Den 2336 32 2 := @join r2689Packed 2689 r2689Den 2336 16 16 1 1 r2689G146 r2689G147
private theorem r2689S2368N32 : Budget r2689Packed 2689 r2689Den 2368 32 40 := @join r2689Packed 2689 r2689Den 2368 16 16 1 39 r2689G148 r2689G149
private theorem r2689S2400N32 : Budget r2689Packed 2689 r2689Den 2400 32 57 := @join r2689Packed 2689 r2689Den 2400 16 16 35 22 r2689G150 r2689G151
private theorem r2689S2432N32 : Budget r2689Packed 2689 r2689Den 2432 32 32 := @join r2689Packed 2689 r2689Den 2432 16 16 20 12 r2689G152 r2689G153
private theorem r2689S2464N32 : Budget r2689Packed 2689 r2689Den 2464 32 33 := @join r2689Packed 2689 r2689Den 2464 16 16 14 19 r2689G154 r2689G155
private theorem r2689S2496N32 : Budget r2689Packed 2689 r2689Den 2496 32 33 := @join r2689Packed 2689 r2689Den 2496 16 16 17 16 r2689G156 r2689G157
private theorem r2689S2528N32 : Budget r2689Packed 2689 r2689Den 2528 32 82 := @join r2689Packed 2689 r2689Den 2528 16 16 29 53 r2689G158 r2689G159
private theorem r2689S2560N32 : Budget r2689Packed 2689 r2689Den 2560 32 94 := @join r2689Packed 2689 r2689Den 2560 16 16 40 54 r2689G160 r2689G161
private theorem r2689S2592N32 : Budget r2689Packed 2689 r2689Den 2592 32 155 := @join r2689Packed 2689 r2689Den 2592 16 16 61 94 r2689G162 r2689G163
private theorem r2689S2624N32 : Budget r2689Packed 2689 r2689Den 2624 32 159 := @join r2689Packed 2689 r2689Den 2624 16 16 71 88 r2689G164 r2689G165
private theorem r2689S2656N32 : Budget r2689Packed 2689 r2689Den 2656 32 369 := @join r2689Packed 2689 r2689Den 2656 16 16 198 171 r2689G166 r2689G167
private theorem r2689S2688N20 : Budget r2689Packed 2689 r2689Den 2688 20 6 := @join r2689Packed 2689 r2689Den 2688 16 4 6 0 r2689G168 r2689G169
private theorem r2689S2304N64 : Budget r2689Packed 2689 r2689Den 2304 64 4 := @join r2689Packed 2689 r2689Den 2304 32 32 2 2 r2689S2304N32 r2689S2336N32
private theorem r2689S2368N64 : Budget r2689Packed 2689 r2689Den 2368 64 97 := @join r2689Packed 2689 r2689Den 2368 32 32 40 57 r2689S2368N32 r2689S2400N32
private theorem r2689S2432N64 : Budget r2689Packed 2689 r2689Den 2432 64 65 := @join r2689Packed 2689 r2689Den 2432 32 32 32 33 r2689S2432N32 r2689S2464N32
private theorem r2689S2496N64 : Budget r2689Packed 2689 r2689Den 2496 64 115 := @join r2689Packed 2689 r2689Den 2496 32 32 33 82 r2689S2496N32 r2689S2528N32
private theorem r2689S2560N64 : Budget r2689Packed 2689 r2689Den 2560 64 249 := @join r2689Packed 2689 r2689Den 2560 32 32 94 155 r2689S2560N32 r2689S2592N32
private theorem r2689S2624N64 : Budget r2689Packed 2689 r2689Den 2624 64 528 := @join r2689Packed 2689 r2689Den 2624 32 32 159 369 r2689S2624N32 r2689S2656N32
private theorem r2689S2304N128 : Budget r2689Packed 2689 r2689Den 2304 128 101 := @join r2689Packed 2689 r2689Den 2304 64 64 4 97 r2689S2304N64 r2689S2368N64
private theorem r2689S2432N128 : Budget r2689Packed 2689 r2689Den 2432 128 180 := @join r2689Packed 2689 r2689Den 2432 64 64 65 115 r2689S2432N64 r2689S2496N64
private theorem r2689S2560N128 : Budget r2689Packed 2689 r2689Den 2560 128 777 := @join r2689Packed 2689 r2689Den 2560 64 64 249 528 r2689S2560N64 r2689S2624N64
private theorem r2689S2304N256 : Budget r2689Packed 2689 r2689Den 2304 256 281 := @join r2689Packed 2689 r2689Den 2304 128 128 101 180 r2689S2304N128 r2689S2432N128
private theorem r2689S2560N148 : Budget r2689Packed 2689 r2689Den 2560 148 783 := @join r2689Packed 2689 r2689Den 2560 128 20 777 6 r2689S2560N128 r2689S2688N20
private theorem r2689S2304N404 : Budget r2689Packed 2689 r2689Den 2304 404 1064 := @join r2689Packed 2689 r2689Den 2304 256 148 281 783 r2689S2304N256 r2689S2560N148
theorem r2689Part3 : Budget r2689Packed 2689 r2689Den 2304 404 1064 := r2689S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
