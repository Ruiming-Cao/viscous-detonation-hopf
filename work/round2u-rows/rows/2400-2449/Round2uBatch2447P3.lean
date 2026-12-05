import Round2uBatch2447Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2447G144 : Budget r2447Packed 2447 r2447Den 2304 16 1 := by decide +kernel
private theorem r2447G145 : Budget r2447Packed 2447 r2447Den 2320 16 1 := by decide +kernel
private theorem r2447G146 : Budget r2447Packed 2447 r2447Den 2336 16 1 := by decide +kernel
private theorem r2447G147 : Budget r2447Packed 2447 r2447Den 2352 16 1 := by decide +kernel
private theorem r2447G148 : Budget r2447Packed 2447 r2447Den 2368 16 1 := by decide +kernel
private theorem r2447G149 : Budget r2447Packed 2447 r2447Den 2384 16 42 := by decide +kernel
private theorem r2447G150 : Budget r2447Packed 2447 r2447Den 2400 16 56 := by decide +kernel
private theorem r2447G151 : Budget r2447Packed 2447 r2447Den 2416 16 43 := by decide +kernel
private theorem r2447G152 : Budget r2447Packed 2447 r2447Den 2432 16 43 := by decide +kernel
private theorem r2447G153 : Budget r2447Packed 2447 r2447Den 2448 16 18 := by decide +kernel
private theorem r2447G154 : Budget r2447Packed 2447 r2447Den 2464 16 19 := by decide +kernel
private theorem r2447G155 : Budget r2447Packed 2447 r2447Den 2480 16 19 := by decide +kernel
private theorem r2447G156 : Budget r2447Packed 2447 r2447Den 2496 16 18 := by decide +kernel
private theorem r2447G157 : Budget r2447Packed 2447 r2447Den 2512 16 25 := by decide +kernel
private theorem r2447G158 : Budget r2447Packed 2447 r2447Den 2528 16 44 := by decide +kernel
private theorem r2447G159 : Budget r2447Packed 2447 r2447Den 2544 16 51 := by decide +kernel
private theorem r2447G160 : Budget r2447Packed 2447 r2447Den 2560 16 39 := by decide +kernel
private theorem r2447G161 : Budget r2447Packed 2447 r2447Den 2576 16 57 := by decide +kernel
private theorem r2447G162 : Budget r2447Packed 2447 r2447Den 2592 16 62 := by decide +kernel
private theorem r2447G163 : Budget r2447Packed 2447 r2447Den 2608 16 123 := by decide +kernel
private theorem r2447G164 : Budget r2447Packed 2447 r2447Den 2624 16 162 := by decide +kernel
private theorem r2447G165 : Budget r2447Packed 2447 r2447Den 2640 16 184 := by decide +kernel
private theorem r2447G166 : Budget r2447Packed 2447 r2447Den 2656 16 199 := by decide +kernel
private theorem r2447G167 : Budget r2447Packed 2447 r2447Den 2672 16 169 := by decide +kernel
private theorem r2447G168 : Budget r2447Packed 2447 r2447Den 2688 16 6 := by decide +kernel
private theorem r2447G169 : Budget r2447Packed 2447 r2447Den 2704 4 0 := by decide +kernel
private theorem r2447S2304N32 : Budget r2447Packed 2447 r2447Den 2304 32 2 := @join r2447Packed 2447 r2447Den 2304 16 16 1 1 r2447G144 r2447G145
private theorem r2447S2336N32 : Budget r2447Packed 2447 r2447Den 2336 32 2 := @join r2447Packed 2447 r2447Den 2336 16 16 1 1 r2447G146 r2447G147
private theorem r2447S2368N32 : Budget r2447Packed 2447 r2447Den 2368 32 43 := @join r2447Packed 2447 r2447Den 2368 16 16 1 42 r2447G148 r2447G149
private theorem r2447S2400N32 : Budget r2447Packed 2447 r2447Den 2400 32 99 := @join r2447Packed 2447 r2447Den 2400 16 16 56 43 r2447G150 r2447G151
private theorem r2447S2432N32 : Budget r2447Packed 2447 r2447Den 2432 32 61 := @join r2447Packed 2447 r2447Den 2432 16 16 43 18 r2447G152 r2447G153
private theorem r2447S2464N32 : Budget r2447Packed 2447 r2447Den 2464 32 38 := @join r2447Packed 2447 r2447Den 2464 16 16 19 19 r2447G154 r2447G155
private theorem r2447S2496N32 : Budget r2447Packed 2447 r2447Den 2496 32 43 := @join r2447Packed 2447 r2447Den 2496 16 16 18 25 r2447G156 r2447G157
private theorem r2447S2528N32 : Budget r2447Packed 2447 r2447Den 2528 32 95 := @join r2447Packed 2447 r2447Den 2528 16 16 44 51 r2447G158 r2447G159
private theorem r2447S2560N32 : Budget r2447Packed 2447 r2447Den 2560 32 96 := @join r2447Packed 2447 r2447Den 2560 16 16 39 57 r2447G160 r2447G161
private theorem r2447S2592N32 : Budget r2447Packed 2447 r2447Den 2592 32 185 := @join r2447Packed 2447 r2447Den 2592 16 16 62 123 r2447G162 r2447G163
private theorem r2447S2624N32 : Budget r2447Packed 2447 r2447Den 2624 32 346 := @join r2447Packed 2447 r2447Den 2624 16 16 162 184 r2447G164 r2447G165
private theorem r2447S2656N32 : Budget r2447Packed 2447 r2447Den 2656 32 368 := @join r2447Packed 2447 r2447Den 2656 16 16 199 169 r2447G166 r2447G167
private theorem r2447S2688N20 : Budget r2447Packed 2447 r2447Den 2688 20 6 := @join r2447Packed 2447 r2447Den 2688 16 4 6 0 r2447G168 r2447G169
private theorem r2447S2304N64 : Budget r2447Packed 2447 r2447Den 2304 64 4 := @join r2447Packed 2447 r2447Den 2304 32 32 2 2 r2447S2304N32 r2447S2336N32
private theorem r2447S2368N64 : Budget r2447Packed 2447 r2447Den 2368 64 142 := @join r2447Packed 2447 r2447Den 2368 32 32 43 99 r2447S2368N32 r2447S2400N32
private theorem r2447S2432N64 : Budget r2447Packed 2447 r2447Den 2432 64 99 := @join r2447Packed 2447 r2447Den 2432 32 32 61 38 r2447S2432N32 r2447S2464N32
private theorem r2447S2496N64 : Budget r2447Packed 2447 r2447Den 2496 64 138 := @join r2447Packed 2447 r2447Den 2496 32 32 43 95 r2447S2496N32 r2447S2528N32
private theorem r2447S2560N64 : Budget r2447Packed 2447 r2447Den 2560 64 281 := @join r2447Packed 2447 r2447Den 2560 32 32 96 185 r2447S2560N32 r2447S2592N32
private theorem r2447S2624N64 : Budget r2447Packed 2447 r2447Den 2624 64 714 := @join r2447Packed 2447 r2447Den 2624 32 32 346 368 r2447S2624N32 r2447S2656N32
private theorem r2447S2304N128 : Budget r2447Packed 2447 r2447Den 2304 128 146 := @join r2447Packed 2447 r2447Den 2304 64 64 4 142 r2447S2304N64 r2447S2368N64
private theorem r2447S2432N128 : Budget r2447Packed 2447 r2447Den 2432 128 237 := @join r2447Packed 2447 r2447Den 2432 64 64 99 138 r2447S2432N64 r2447S2496N64
private theorem r2447S2560N128 : Budget r2447Packed 2447 r2447Den 2560 128 995 := @join r2447Packed 2447 r2447Den 2560 64 64 281 714 r2447S2560N64 r2447S2624N64
private theorem r2447S2304N256 : Budget r2447Packed 2447 r2447Den 2304 256 383 := @join r2447Packed 2447 r2447Den 2304 128 128 146 237 r2447S2304N128 r2447S2432N128
private theorem r2447S2560N148 : Budget r2447Packed 2447 r2447Den 2560 148 1001 := @join r2447Packed 2447 r2447Den 2560 128 20 995 6 r2447S2560N128 r2447S2688N20
private theorem r2447S2304N404 : Budget r2447Packed 2447 r2447Den 2304 404 1384 := @join r2447Packed 2447 r2447Den 2304 256 148 383 1001 r2447S2304N256 r2447S2560N148
theorem r2447Part3 : Budget r2447Packed 2447 r2447Den 2304 404 1384 := r2447S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
