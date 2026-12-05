import Round2uBatch2559Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2559G144 : Budget r2559Packed 2559 r2559Den 2304 16 1 := by decide +kernel
private theorem r2559G145 : Budget r2559Packed 2559 r2559Den 2320 16 1 := by decide +kernel
private theorem r2559G146 : Budget r2559Packed 2559 r2559Den 2336 16 1 := by decide +kernel
private theorem r2559G147 : Budget r2559Packed 2559 r2559Den 2352 16 1 := by decide +kernel
private theorem r2559G148 : Budget r2559Packed 2559 r2559Den 2368 16 1 := by decide +kernel
private theorem r2559G149 : Budget r2559Packed 2559 r2559Den 2384 16 10 := by decide +kernel
private theorem r2559G150 : Budget r2559Packed 2559 r2559Den 2400 16 11 := by decide +kernel
private theorem r2559G151 : Budget r2559Packed 2559 r2559Den 2416 16 7 := by decide +kernel
private theorem r2559G152 : Budget r2559Packed 2559 r2559Den 2432 16 4 := by decide +kernel
private theorem r2559G153 : Budget r2559Packed 2559 r2559Den 2448 16 5 := by decide +kernel
private theorem r2559G154 : Budget r2559Packed 2559 r2559Den 2464 16 3 := by decide +kernel
private theorem r2559G155 : Budget r2559Packed 2559 r2559Den 2480 16 10 := by decide +kernel
private theorem r2559G156 : Budget r2559Packed 2559 r2559Den 2496 16 19 := by decide +kernel
private theorem r2559G157 : Budget r2559Packed 2559 r2559Den 2512 16 36 := by decide +kernel
private theorem r2559G158 : Budget r2559Packed 2559 r2559Den 2528 16 55 := by decide +kernel
private theorem r2559G159 : Budget r2559Packed 2559 r2559Den 2544 16 173 := by decide +kernel
private theorem r2559G160 : Budget r2559Packed 2559 r2559Den 2560 16 19 := by decide +kernel
private theorem r2559G161 : Budget r2559Packed 2559 r2559Den 2576 16 13 := by decide +kernel
private theorem r2559G162 : Budget r2559Packed 2559 r2559Den 2592 16 17 := by decide +kernel
private theorem r2559G163 : Budget r2559Packed 2559 r2559Den 2608 16 15 := by decide +kernel
private theorem r2559G164 : Budget r2559Packed 2559 r2559Den 2624 16 15 := by decide +kernel
private theorem r2559G165 : Budget r2559Packed 2559 r2559Den 2640 16 38 := by decide +kernel
private theorem r2559G166 : Budget r2559Packed 2559 r2559Den 2656 16 39 := by decide +kernel
private theorem r2559G167 : Budget r2559Packed 2559 r2559Den 2672 16 62 := by decide +kernel
private theorem r2559G168 : Budget r2559Packed 2559 r2559Den 2688 16 2 := by decide +kernel
private theorem r2559G169 : Budget r2559Packed 2559 r2559Den 2704 4 0 := by decide +kernel
private theorem r2559S2304N32 : Budget r2559Packed 2559 r2559Den 2304 32 2 := @join r2559Packed 2559 r2559Den 2304 16 16 1 1 r2559G144 r2559G145
private theorem r2559S2336N32 : Budget r2559Packed 2559 r2559Den 2336 32 2 := @join r2559Packed 2559 r2559Den 2336 16 16 1 1 r2559G146 r2559G147
private theorem r2559S2368N32 : Budget r2559Packed 2559 r2559Den 2368 32 11 := @join r2559Packed 2559 r2559Den 2368 16 16 1 10 r2559G148 r2559G149
private theorem r2559S2400N32 : Budget r2559Packed 2559 r2559Den 2400 32 18 := @join r2559Packed 2559 r2559Den 2400 16 16 11 7 r2559G150 r2559G151
private theorem r2559S2432N32 : Budget r2559Packed 2559 r2559Den 2432 32 9 := @join r2559Packed 2559 r2559Den 2432 16 16 4 5 r2559G152 r2559G153
private theorem r2559S2464N32 : Budget r2559Packed 2559 r2559Den 2464 32 13 := @join r2559Packed 2559 r2559Den 2464 16 16 3 10 r2559G154 r2559G155
private theorem r2559S2496N32 : Budget r2559Packed 2559 r2559Den 2496 32 55 := @join r2559Packed 2559 r2559Den 2496 16 16 19 36 r2559G156 r2559G157
private theorem r2559S2528N32 : Budget r2559Packed 2559 r2559Den 2528 32 228 := @join r2559Packed 2559 r2559Den 2528 16 16 55 173 r2559G158 r2559G159
private theorem r2559S2560N32 : Budget r2559Packed 2559 r2559Den 2560 32 32 := @join r2559Packed 2559 r2559Den 2560 16 16 19 13 r2559G160 r2559G161
private theorem r2559S2592N32 : Budget r2559Packed 2559 r2559Den 2592 32 32 := @join r2559Packed 2559 r2559Den 2592 16 16 17 15 r2559G162 r2559G163
private theorem r2559S2624N32 : Budget r2559Packed 2559 r2559Den 2624 32 53 := @join r2559Packed 2559 r2559Den 2624 16 16 15 38 r2559G164 r2559G165
private theorem r2559S2656N32 : Budget r2559Packed 2559 r2559Den 2656 32 101 := @join r2559Packed 2559 r2559Den 2656 16 16 39 62 r2559G166 r2559G167
private theorem r2559S2688N20 : Budget r2559Packed 2559 r2559Den 2688 20 2 := @join r2559Packed 2559 r2559Den 2688 16 4 2 0 r2559G168 r2559G169
private theorem r2559S2304N64 : Budget r2559Packed 2559 r2559Den 2304 64 4 := @join r2559Packed 2559 r2559Den 2304 32 32 2 2 r2559S2304N32 r2559S2336N32
private theorem r2559S2368N64 : Budget r2559Packed 2559 r2559Den 2368 64 29 := @join r2559Packed 2559 r2559Den 2368 32 32 11 18 r2559S2368N32 r2559S2400N32
private theorem r2559S2432N64 : Budget r2559Packed 2559 r2559Den 2432 64 22 := @join r2559Packed 2559 r2559Den 2432 32 32 9 13 r2559S2432N32 r2559S2464N32
private theorem r2559S2496N64 : Budget r2559Packed 2559 r2559Den 2496 64 283 := @join r2559Packed 2559 r2559Den 2496 32 32 55 228 r2559S2496N32 r2559S2528N32
private theorem r2559S2560N64 : Budget r2559Packed 2559 r2559Den 2560 64 64 := @join r2559Packed 2559 r2559Den 2560 32 32 32 32 r2559S2560N32 r2559S2592N32
private theorem r2559S2624N64 : Budget r2559Packed 2559 r2559Den 2624 64 154 := @join r2559Packed 2559 r2559Den 2624 32 32 53 101 r2559S2624N32 r2559S2656N32
private theorem r2559S2304N128 : Budget r2559Packed 2559 r2559Den 2304 128 33 := @join r2559Packed 2559 r2559Den 2304 64 64 4 29 r2559S2304N64 r2559S2368N64
private theorem r2559S2432N128 : Budget r2559Packed 2559 r2559Den 2432 128 305 := @join r2559Packed 2559 r2559Den 2432 64 64 22 283 r2559S2432N64 r2559S2496N64
private theorem r2559S2560N128 : Budget r2559Packed 2559 r2559Den 2560 128 218 := @join r2559Packed 2559 r2559Den 2560 64 64 64 154 r2559S2560N64 r2559S2624N64
private theorem r2559S2304N256 : Budget r2559Packed 2559 r2559Den 2304 256 338 := @join r2559Packed 2559 r2559Den 2304 128 128 33 305 r2559S2304N128 r2559S2432N128
private theorem r2559S2560N148 : Budget r2559Packed 2559 r2559Den 2560 148 220 := @join r2559Packed 2559 r2559Den 2560 128 20 218 2 r2559S2560N128 r2559S2688N20
private theorem r2559S2304N404 : Budget r2559Packed 2559 r2559Den 2304 404 558 := @join r2559Packed 2559 r2559Den 2304 256 148 338 220 r2559S2304N256 r2559S2560N148
theorem r2559Part3 : Budget r2559Packed 2559 r2559Den 2304 404 558 := r2559S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
