import Round2uBatch2277Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2277G144 : Budget r2277Packed 2277 r2277Den 2304 16 11 := by decide +kernel
private theorem r2277G145 : Budget r2277Packed 2277 r2277Den 2320 16 8 := by decide +kernel
private theorem r2277G146 : Budget r2277Packed 2277 r2277Den 2336 16 6 := by decide +kernel
private theorem r2277G147 : Budget r2277Packed 2277 r2277Den 2352 16 3 := by decide +kernel
private theorem r2277G148 : Budget r2277Packed 2277 r2277Den 2368 16 3 := by decide +kernel
private theorem r2277G149 : Budget r2277Packed 2277 r2277Den 2384 16 2 := by decide +kernel
private theorem r2277G150 : Budget r2277Packed 2277 r2277Den 2400 16 2 := by decide +kernel
private theorem r2277G151 : Budget r2277Packed 2277 r2277Den 2416 16 2 := by decide +kernel
private theorem r2277G152 : Budget r2277Packed 2277 r2277Den 2432 16 1 := by decide +kernel
private theorem r2277G153 : Budget r2277Packed 2277 r2277Den 2448 16 1 := by decide +kernel
private theorem r2277G154 : Budget r2277Packed 2277 r2277Den 2464 16 1 := by decide +kernel
private theorem r2277G155 : Budget r2277Packed 2277 r2277Den 2480 16 1 := by decide +kernel
private theorem r2277G156 : Budget r2277Packed 2277 r2277Den 2496 16 2 := by decide +kernel
private theorem r2277G157 : Budget r2277Packed 2277 r2277Den 2512 16 1 := by decide +kernel
private theorem r2277G158 : Budget r2277Packed 2277 r2277Den 2528 16 2 := by decide +kernel
private theorem r2277G159 : Budget r2277Packed 2277 r2277Den 2544 16 2 := by decide +kernel
private theorem r2277G160 : Budget r2277Packed 2277 r2277Den 2560 16 2 := by decide +kernel
private theorem r2277G161 : Budget r2277Packed 2277 r2277Den 2576 16 3 := by decide +kernel
private theorem r2277G162 : Budget r2277Packed 2277 r2277Den 2592 16 4 := by decide +kernel
private theorem r2277G163 : Budget r2277Packed 2277 r2277Den 2608 16 5 := by decide +kernel
private theorem r2277G164 : Budget r2277Packed 2277 r2277Den 2624 16 5 := by decide +kernel
private theorem r2277G165 : Budget r2277Packed 2277 r2277Den 2640 16 8 := by decide +kernel
private theorem r2277G166 : Budget r2277Packed 2277 r2277Den 2656 16 8 := by decide +kernel
private theorem r2277G167 : Budget r2277Packed 2277 r2277Den 2672 16 5 := by decide +kernel
private theorem r2277G168 : Budget r2277Packed 2277 r2277Den 2688 16 1 := by decide +kernel
private theorem r2277G169 : Budget r2277Packed 2277 r2277Den 2704 4 0 := by decide +kernel
private theorem r2277S2304N32 : Budget r2277Packed 2277 r2277Den 2304 32 19 := @join r2277Packed 2277 r2277Den 2304 16 16 11 8 r2277G144 r2277G145
private theorem r2277S2336N32 : Budget r2277Packed 2277 r2277Den 2336 32 9 := @join r2277Packed 2277 r2277Den 2336 16 16 6 3 r2277G146 r2277G147
private theorem r2277S2368N32 : Budget r2277Packed 2277 r2277Den 2368 32 5 := @join r2277Packed 2277 r2277Den 2368 16 16 3 2 r2277G148 r2277G149
private theorem r2277S2400N32 : Budget r2277Packed 2277 r2277Den 2400 32 4 := @join r2277Packed 2277 r2277Den 2400 16 16 2 2 r2277G150 r2277G151
private theorem r2277S2432N32 : Budget r2277Packed 2277 r2277Den 2432 32 2 := @join r2277Packed 2277 r2277Den 2432 16 16 1 1 r2277G152 r2277G153
private theorem r2277S2464N32 : Budget r2277Packed 2277 r2277Den 2464 32 2 := @join r2277Packed 2277 r2277Den 2464 16 16 1 1 r2277G154 r2277G155
private theorem r2277S2496N32 : Budget r2277Packed 2277 r2277Den 2496 32 3 := @join r2277Packed 2277 r2277Den 2496 16 16 2 1 r2277G156 r2277G157
private theorem r2277S2528N32 : Budget r2277Packed 2277 r2277Den 2528 32 4 := @join r2277Packed 2277 r2277Den 2528 16 16 2 2 r2277G158 r2277G159
private theorem r2277S2560N32 : Budget r2277Packed 2277 r2277Den 2560 32 5 := @join r2277Packed 2277 r2277Den 2560 16 16 2 3 r2277G160 r2277G161
private theorem r2277S2592N32 : Budget r2277Packed 2277 r2277Den 2592 32 9 := @join r2277Packed 2277 r2277Den 2592 16 16 4 5 r2277G162 r2277G163
private theorem r2277S2624N32 : Budget r2277Packed 2277 r2277Den 2624 32 13 := @join r2277Packed 2277 r2277Den 2624 16 16 5 8 r2277G164 r2277G165
private theorem r2277S2656N32 : Budget r2277Packed 2277 r2277Den 2656 32 13 := @join r2277Packed 2277 r2277Den 2656 16 16 8 5 r2277G166 r2277G167
private theorem r2277S2688N20 : Budget r2277Packed 2277 r2277Den 2688 20 1 := @join r2277Packed 2277 r2277Den 2688 16 4 1 0 r2277G168 r2277G169
private theorem r2277S2304N64 : Budget r2277Packed 2277 r2277Den 2304 64 28 := @join r2277Packed 2277 r2277Den 2304 32 32 19 9 r2277S2304N32 r2277S2336N32
private theorem r2277S2368N64 : Budget r2277Packed 2277 r2277Den 2368 64 9 := @join r2277Packed 2277 r2277Den 2368 32 32 5 4 r2277S2368N32 r2277S2400N32
private theorem r2277S2432N64 : Budget r2277Packed 2277 r2277Den 2432 64 4 := @join r2277Packed 2277 r2277Den 2432 32 32 2 2 r2277S2432N32 r2277S2464N32
private theorem r2277S2496N64 : Budget r2277Packed 2277 r2277Den 2496 64 7 := @join r2277Packed 2277 r2277Den 2496 32 32 3 4 r2277S2496N32 r2277S2528N32
private theorem r2277S2560N64 : Budget r2277Packed 2277 r2277Den 2560 64 14 := @join r2277Packed 2277 r2277Den 2560 32 32 5 9 r2277S2560N32 r2277S2592N32
private theorem r2277S2624N64 : Budget r2277Packed 2277 r2277Den 2624 64 26 := @join r2277Packed 2277 r2277Den 2624 32 32 13 13 r2277S2624N32 r2277S2656N32
private theorem r2277S2304N128 : Budget r2277Packed 2277 r2277Den 2304 128 37 := @join r2277Packed 2277 r2277Den 2304 64 64 28 9 r2277S2304N64 r2277S2368N64
private theorem r2277S2432N128 : Budget r2277Packed 2277 r2277Den 2432 128 11 := @join r2277Packed 2277 r2277Den 2432 64 64 4 7 r2277S2432N64 r2277S2496N64
private theorem r2277S2560N128 : Budget r2277Packed 2277 r2277Den 2560 128 40 := @join r2277Packed 2277 r2277Den 2560 64 64 14 26 r2277S2560N64 r2277S2624N64
private theorem r2277S2304N256 : Budget r2277Packed 2277 r2277Den 2304 256 48 := @join r2277Packed 2277 r2277Den 2304 128 128 37 11 r2277S2304N128 r2277S2432N128
private theorem r2277S2560N148 : Budget r2277Packed 2277 r2277Den 2560 148 41 := @join r2277Packed 2277 r2277Den 2560 128 20 40 1 r2277S2560N128 r2277S2688N20
private theorem r2277S2304N404 : Budget r2277Packed 2277 r2277Den 2304 404 89 := @join r2277Packed 2277 r2277Den 2304 256 148 48 41 r2277S2304N256 r2277S2560N148
theorem r2277Part3 : Budget r2277Packed 2277 r2277Den 2304 404 89 := r2277S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
