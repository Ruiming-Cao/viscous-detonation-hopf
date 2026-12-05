import Round2uBatch1279Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1279G144 : Budget r1279Packed 1279 r1279Den 2304 16 1 := by decide +kernel
private theorem r1279G145 : Budget r1279Packed 1279 r1279Den 2320 16 1 := by decide +kernel
private theorem r1279G146 : Budget r1279Packed 1279 r1279Den 2336 16 1 := by decide +kernel
private theorem r1279G147 : Budget r1279Packed 1279 r1279Den 2352 16 1 := by decide +kernel
private theorem r1279G148 : Budget r1279Packed 1279 r1279Den 2368 16 1 := by decide +kernel
private theorem r1279G149 : Budget r1279Packed 1279 r1279Den 2384 16 1 := by decide +kernel
private theorem r1279G150 : Budget r1279Packed 1279 r1279Den 2400 16 1 := by decide +kernel
private theorem r1279G151 : Budget r1279Packed 1279 r1279Den 2416 16 1 := by decide +kernel
private theorem r1279G152 : Budget r1279Packed 1279 r1279Den 2432 16 1 := by decide +kernel
private theorem r1279G153 : Budget r1279Packed 1279 r1279Den 2448 16 1 := by decide +kernel
private theorem r1279G154 : Budget r1279Packed 1279 r1279Den 2464 16 1 := by decide +kernel
private theorem r1279G155 : Budget r1279Packed 1279 r1279Den 2480 16 1 := by decide +kernel
private theorem r1279G156 : Budget r1279Packed 1279 r1279Den 2496 16 1 := by decide +kernel
private theorem r1279G157 : Budget r1279Packed 1279 r1279Den 2512 16 1 := by decide +kernel
private theorem r1279G158 : Budget r1279Packed 1279 r1279Den 2528 16 1 := by decide +kernel
private theorem r1279G159 : Budget r1279Packed 1279 r1279Den 2544 16 1 := by decide +kernel
private theorem r1279G160 : Budget r1279Packed 1279 r1279Den 2560 16 1 := by decide +kernel
private theorem r1279G161 : Budget r1279Packed 1279 r1279Den 2576 16 1 := by decide +kernel
private theorem r1279G162 : Budget r1279Packed 1279 r1279Den 2592 16 1 := by decide +kernel
private theorem r1279G163 : Budget r1279Packed 1279 r1279Den 2608 16 1 := by decide +kernel
private theorem r1279G164 : Budget r1279Packed 1279 r1279Den 2624 16 1 := by decide +kernel
private theorem r1279G165 : Budget r1279Packed 1279 r1279Den 2640 16 1 := by decide +kernel
private theorem r1279G166 : Budget r1279Packed 1279 r1279Den 2656 16 1 := by decide +kernel
private theorem r1279G167 : Budget r1279Packed 1279 r1279Den 2672 16 1 := by decide +kernel
private theorem r1279G168 : Budget r1279Packed 1279 r1279Den 2688 16 1 := by decide +kernel
private theorem r1279G169 : Budget r1279Packed 1279 r1279Den 2704 4 0 := by decide +kernel
private theorem r1279S2304N32 : Budget r1279Packed 1279 r1279Den 2304 32 2 := @join r1279Packed 1279 r1279Den 2304 16 16 1 1 r1279G144 r1279G145
private theorem r1279S2336N32 : Budget r1279Packed 1279 r1279Den 2336 32 2 := @join r1279Packed 1279 r1279Den 2336 16 16 1 1 r1279G146 r1279G147
private theorem r1279S2368N32 : Budget r1279Packed 1279 r1279Den 2368 32 2 := @join r1279Packed 1279 r1279Den 2368 16 16 1 1 r1279G148 r1279G149
private theorem r1279S2400N32 : Budget r1279Packed 1279 r1279Den 2400 32 2 := @join r1279Packed 1279 r1279Den 2400 16 16 1 1 r1279G150 r1279G151
private theorem r1279S2432N32 : Budget r1279Packed 1279 r1279Den 2432 32 2 := @join r1279Packed 1279 r1279Den 2432 16 16 1 1 r1279G152 r1279G153
private theorem r1279S2464N32 : Budget r1279Packed 1279 r1279Den 2464 32 2 := @join r1279Packed 1279 r1279Den 2464 16 16 1 1 r1279G154 r1279G155
private theorem r1279S2496N32 : Budget r1279Packed 1279 r1279Den 2496 32 2 := @join r1279Packed 1279 r1279Den 2496 16 16 1 1 r1279G156 r1279G157
private theorem r1279S2528N32 : Budget r1279Packed 1279 r1279Den 2528 32 2 := @join r1279Packed 1279 r1279Den 2528 16 16 1 1 r1279G158 r1279G159
private theorem r1279S2560N32 : Budget r1279Packed 1279 r1279Den 2560 32 2 := @join r1279Packed 1279 r1279Den 2560 16 16 1 1 r1279G160 r1279G161
private theorem r1279S2592N32 : Budget r1279Packed 1279 r1279Den 2592 32 2 := @join r1279Packed 1279 r1279Den 2592 16 16 1 1 r1279G162 r1279G163
private theorem r1279S2624N32 : Budget r1279Packed 1279 r1279Den 2624 32 2 := @join r1279Packed 1279 r1279Den 2624 16 16 1 1 r1279G164 r1279G165
private theorem r1279S2656N32 : Budget r1279Packed 1279 r1279Den 2656 32 2 := @join r1279Packed 1279 r1279Den 2656 16 16 1 1 r1279G166 r1279G167
private theorem r1279S2688N20 : Budget r1279Packed 1279 r1279Den 2688 20 1 := @join r1279Packed 1279 r1279Den 2688 16 4 1 0 r1279G168 r1279G169
private theorem r1279S2304N64 : Budget r1279Packed 1279 r1279Den 2304 64 4 := @join r1279Packed 1279 r1279Den 2304 32 32 2 2 r1279S2304N32 r1279S2336N32
private theorem r1279S2368N64 : Budget r1279Packed 1279 r1279Den 2368 64 4 := @join r1279Packed 1279 r1279Den 2368 32 32 2 2 r1279S2368N32 r1279S2400N32
private theorem r1279S2432N64 : Budget r1279Packed 1279 r1279Den 2432 64 4 := @join r1279Packed 1279 r1279Den 2432 32 32 2 2 r1279S2432N32 r1279S2464N32
private theorem r1279S2496N64 : Budget r1279Packed 1279 r1279Den 2496 64 4 := @join r1279Packed 1279 r1279Den 2496 32 32 2 2 r1279S2496N32 r1279S2528N32
private theorem r1279S2560N64 : Budget r1279Packed 1279 r1279Den 2560 64 4 := @join r1279Packed 1279 r1279Den 2560 32 32 2 2 r1279S2560N32 r1279S2592N32
private theorem r1279S2624N64 : Budget r1279Packed 1279 r1279Den 2624 64 4 := @join r1279Packed 1279 r1279Den 2624 32 32 2 2 r1279S2624N32 r1279S2656N32
private theorem r1279S2304N128 : Budget r1279Packed 1279 r1279Den 2304 128 8 := @join r1279Packed 1279 r1279Den 2304 64 64 4 4 r1279S2304N64 r1279S2368N64
private theorem r1279S2432N128 : Budget r1279Packed 1279 r1279Den 2432 128 8 := @join r1279Packed 1279 r1279Den 2432 64 64 4 4 r1279S2432N64 r1279S2496N64
private theorem r1279S2560N128 : Budget r1279Packed 1279 r1279Den 2560 128 8 := @join r1279Packed 1279 r1279Den 2560 64 64 4 4 r1279S2560N64 r1279S2624N64
private theorem r1279S2304N256 : Budget r1279Packed 1279 r1279Den 2304 256 16 := @join r1279Packed 1279 r1279Den 2304 128 128 8 8 r1279S2304N128 r1279S2432N128
private theorem r1279S2560N148 : Budget r1279Packed 1279 r1279Den 2560 148 9 := @join r1279Packed 1279 r1279Den 2560 128 20 8 1 r1279S2560N128 r1279S2688N20
private theorem r1279S2304N404 : Budget r1279Packed 1279 r1279Den 2304 404 25 := @join r1279Packed 1279 r1279Den 2304 256 148 16 9 r1279S2304N256 r1279S2560N148
theorem r1279Part3 : Budget r1279Packed 1279 r1279Den 2304 404 25 := r1279S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
