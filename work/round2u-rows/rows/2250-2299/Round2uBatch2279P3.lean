import Round2uBatch2279Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2279G144 : Budget r2279Packed 2279 r2279Den 2304 16 12 := by decide +kernel
private theorem r2279G145 : Budget r2279Packed 2279 r2279Den 2320 16 8 := by decide +kernel
private theorem r2279G146 : Budget r2279Packed 2279 r2279Den 2336 16 3 := by decide +kernel
private theorem r2279G147 : Budget r2279Packed 2279 r2279Den 2352 16 2 := by decide +kernel
private theorem r2279G148 : Budget r2279Packed 2279 r2279Den 2368 16 2 := by decide +kernel
private theorem r2279G149 : Budget r2279Packed 2279 r2279Den 2384 16 1 := by decide +kernel
private theorem r2279G150 : Budget r2279Packed 2279 r2279Den 2400 16 1 := by decide +kernel
private theorem r2279G151 : Budget r2279Packed 2279 r2279Den 2416 16 1 := by decide +kernel
private theorem r2279G152 : Budget r2279Packed 2279 r2279Den 2432 16 1 := by decide +kernel
private theorem r2279G153 : Budget r2279Packed 2279 r2279Den 2448 16 1 := by decide +kernel
private theorem r2279G154 : Budget r2279Packed 2279 r2279Den 2464 16 1 := by decide +kernel
private theorem r2279G155 : Budget r2279Packed 2279 r2279Den 2480 16 1 := by decide +kernel
private theorem r2279G156 : Budget r2279Packed 2279 r2279Den 2496 16 1 := by decide +kernel
private theorem r2279G157 : Budget r2279Packed 2279 r2279Den 2512 16 1 := by decide +kernel
private theorem r2279G158 : Budget r2279Packed 2279 r2279Den 2528 16 1 := by decide +kernel
private theorem r2279G159 : Budget r2279Packed 2279 r2279Den 2544 16 1 := by decide +kernel
private theorem r2279G160 : Budget r2279Packed 2279 r2279Den 2560 16 2 := by decide +kernel
private theorem r2279G161 : Budget r2279Packed 2279 r2279Den 2576 16 2 := by decide +kernel
private theorem r2279G162 : Budget r2279Packed 2279 r2279Den 2592 16 2 := by decide +kernel
private theorem r2279G163 : Budget r2279Packed 2279 r2279Den 2608 16 2 := by decide +kernel
private theorem r2279G164 : Budget r2279Packed 2279 r2279Den 2624 16 2 := by decide +kernel
private theorem r2279G165 : Budget r2279Packed 2279 r2279Den 2640 16 5 := by decide +kernel
private theorem r2279G166 : Budget r2279Packed 2279 r2279Den 2656 16 4 := by decide +kernel
private theorem r2279G167 : Budget r2279Packed 2279 r2279Den 2672 16 3 := by decide +kernel
private theorem r2279G168 : Budget r2279Packed 2279 r2279Den 2688 16 1 := by decide +kernel
private theorem r2279G169 : Budget r2279Packed 2279 r2279Den 2704 4 0 := by decide +kernel
private theorem r2279S2304N32 : Budget r2279Packed 2279 r2279Den 2304 32 20 := @join r2279Packed 2279 r2279Den 2304 16 16 12 8 r2279G144 r2279G145
private theorem r2279S2336N32 : Budget r2279Packed 2279 r2279Den 2336 32 5 := @join r2279Packed 2279 r2279Den 2336 16 16 3 2 r2279G146 r2279G147
private theorem r2279S2368N32 : Budget r2279Packed 2279 r2279Den 2368 32 3 := @join r2279Packed 2279 r2279Den 2368 16 16 2 1 r2279G148 r2279G149
private theorem r2279S2400N32 : Budget r2279Packed 2279 r2279Den 2400 32 2 := @join r2279Packed 2279 r2279Den 2400 16 16 1 1 r2279G150 r2279G151
private theorem r2279S2432N32 : Budget r2279Packed 2279 r2279Den 2432 32 2 := @join r2279Packed 2279 r2279Den 2432 16 16 1 1 r2279G152 r2279G153
private theorem r2279S2464N32 : Budget r2279Packed 2279 r2279Den 2464 32 2 := @join r2279Packed 2279 r2279Den 2464 16 16 1 1 r2279G154 r2279G155
private theorem r2279S2496N32 : Budget r2279Packed 2279 r2279Den 2496 32 2 := @join r2279Packed 2279 r2279Den 2496 16 16 1 1 r2279G156 r2279G157
private theorem r2279S2528N32 : Budget r2279Packed 2279 r2279Den 2528 32 2 := @join r2279Packed 2279 r2279Den 2528 16 16 1 1 r2279G158 r2279G159
private theorem r2279S2560N32 : Budget r2279Packed 2279 r2279Den 2560 32 4 := @join r2279Packed 2279 r2279Den 2560 16 16 2 2 r2279G160 r2279G161
private theorem r2279S2592N32 : Budget r2279Packed 2279 r2279Den 2592 32 4 := @join r2279Packed 2279 r2279Den 2592 16 16 2 2 r2279G162 r2279G163
private theorem r2279S2624N32 : Budget r2279Packed 2279 r2279Den 2624 32 7 := @join r2279Packed 2279 r2279Den 2624 16 16 2 5 r2279G164 r2279G165
private theorem r2279S2656N32 : Budget r2279Packed 2279 r2279Den 2656 32 7 := @join r2279Packed 2279 r2279Den 2656 16 16 4 3 r2279G166 r2279G167
private theorem r2279S2688N20 : Budget r2279Packed 2279 r2279Den 2688 20 1 := @join r2279Packed 2279 r2279Den 2688 16 4 1 0 r2279G168 r2279G169
private theorem r2279S2304N64 : Budget r2279Packed 2279 r2279Den 2304 64 25 := @join r2279Packed 2279 r2279Den 2304 32 32 20 5 r2279S2304N32 r2279S2336N32
private theorem r2279S2368N64 : Budget r2279Packed 2279 r2279Den 2368 64 5 := @join r2279Packed 2279 r2279Den 2368 32 32 3 2 r2279S2368N32 r2279S2400N32
private theorem r2279S2432N64 : Budget r2279Packed 2279 r2279Den 2432 64 4 := @join r2279Packed 2279 r2279Den 2432 32 32 2 2 r2279S2432N32 r2279S2464N32
private theorem r2279S2496N64 : Budget r2279Packed 2279 r2279Den 2496 64 4 := @join r2279Packed 2279 r2279Den 2496 32 32 2 2 r2279S2496N32 r2279S2528N32
private theorem r2279S2560N64 : Budget r2279Packed 2279 r2279Den 2560 64 8 := @join r2279Packed 2279 r2279Den 2560 32 32 4 4 r2279S2560N32 r2279S2592N32
private theorem r2279S2624N64 : Budget r2279Packed 2279 r2279Den 2624 64 14 := @join r2279Packed 2279 r2279Den 2624 32 32 7 7 r2279S2624N32 r2279S2656N32
private theorem r2279S2304N128 : Budget r2279Packed 2279 r2279Den 2304 128 30 := @join r2279Packed 2279 r2279Den 2304 64 64 25 5 r2279S2304N64 r2279S2368N64
private theorem r2279S2432N128 : Budget r2279Packed 2279 r2279Den 2432 128 8 := @join r2279Packed 2279 r2279Den 2432 64 64 4 4 r2279S2432N64 r2279S2496N64
private theorem r2279S2560N128 : Budget r2279Packed 2279 r2279Den 2560 128 22 := @join r2279Packed 2279 r2279Den 2560 64 64 8 14 r2279S2560N64 r2279S2624N64
private theorem r2279S2304N256 : Budget r2279Packed 2279 r2279Den 2304 256 38 := @join r2279Packed 2279 r2279Den 2304 128 128 30 8 r2279S2304N128 r2279S2432N128
private theorem r2279S2560N148 : Budget r2279Packed 2279 r2279Den 2560 148 23 := @join r2279Packed 2279 r2279Den 2560 128 20 22 1 r2279S2560N128 r2279S2688N20
private theorem r2279S2304N404 : Budget r2279Packed 2279 r2279Den 2304 404 61 := @join r2279Packed 2279 r2279Den 2304 256 148 38 23 r2279S2304N256 r2279S2560N148
theorem r2279Part3 : Budget r2279Packed 2279 r2279Den 2304 404 61 := r2279S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
