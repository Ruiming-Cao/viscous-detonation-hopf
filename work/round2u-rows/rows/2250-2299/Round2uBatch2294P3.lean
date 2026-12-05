import Round2uBatch2294Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2294G144 : Budget r2294Packed 2294 r2294Den 2304 16 32 := by decide +kernel
private theorem r2294G145 : Budget r2294Packed 2294 r2294Den 2320 16 25 := by decide +kernel
private theorem r2294G146 : Budget r2294Packed 2294 r2294Den 2336 16 8 := by decide +kernel
private theorem r2294G147 : Budget r2294Packed 2294 r2294Den 2352 16 8 := by decide +kernel
private theorem r2294G148 : Budget r2294Packed 2294 r2294Den 2368 16 7 := by decide +kernel
private theorem r2294G149 : Budget r2294Packed 2294 r2294Den 2384 16 5 := by decide +kernel
private theorem r2294G150 : Budget r2294Packed 2294 r2294Den 2400 16 5 := by decide +kernel
private theorem r2294G151 : Budget r2294Packed 2294 r2294Den 2416 16 3 := by decide +kernel
private theorem r2294G152 : Budget r2294Packed 2294 r2294Den 2432 16 3 := by decide +kernel
private theorem r2294G153 : Budget r2294Packed 2294 r2294Den 2448 16 2 := by decide +kernel
private theorem r2294G154 : Budget r2294Packed 2294 r2294Den 2464 16 2 := by decide +kernel
private theorem r2294G155 : Budget r2294Packed 2294 r2294Den 2480 16 2 := by decide +kernel
private theorem r2294G156 : Budget r2294Packed 2294 r2294Den 2496 16 2 := by decide +kernel
private theorem r2294G157 : Budget r2294Packed 2294 r2294Den 2512 16 2 := by decide +kernel
private theorem r2294G158 : Budget r2294Packed 2294 r2294Den 2528 16 4 := by decide +kernel
private theorem r2294G159 : Budget r2294Packed 2294 r2294Den 2544 16 5 := by decide +kernel
private theorem r2294G160 : Budget r2294Packed 2294 r2294Den 2560 16 6 := by decide +kernel
private theorem r2294G161 : Budget r2294Packed 2294 r2294Den 2576 16 8 := by decide +kernel
private theorem r2294G162 : Budget r2294Packed 2294 r2294Den 2592 16 9 := by decide +kernel
private theorem r2294G163 : Budget r2294Packed 2294 r2294Den 2608 16 11 := by decide +kernel
private theorem r2294G164 : Budget r2294Packed 2294 r2294Den 2624 16 7 := by decide +kernel
private theorem r2294G165 : Budget r2294Packed 2294 r2294Den 2640 16 16 := by decide +kernel
private theorem r2294G166 : Budget r2294Packed 2294 r2294Den 2656 16 17 := by decide +kernel
private theorem r2294G167 : Budget r2294Packed 2294 r2294Den 2672 16 18 := by decide +kernel
private theorem r2294G168 : Budget r2294Packed 2294 r2294Den 2688 16 1 := by decide +kernel
private theorem r2294G169 : Budget r2294Packed 2294 r2294Den 2704 4 0 := by decide +kernel
private theorem r2294S2304N32 : Budget r2294Packed 2294 r2294Den 2304 32 57 := @join r2294Packed 2294 r2294Den 2304 16 16 32 25 r2294G144 r2294G145
private theorem r2294S2336N32 : Budget r2294Packed 2294 r2294Den 2336 32 16 := @join r2294Packed 2294 r2294Den 2336 16 16 8 8 r2294G146 r2294G147
private theorem r2294S2368N32 : Budget r2294Packed 2294 r2294Den 2368 32 12 := @join r2294Packed 2294 r2294Den 2368 16 16 7 5 r2294G148 r2294G149
private theorem r2294S2400N32 : Budget r2294Packed 2294 r2294Den 2400 32 8 := @join r2294Packed 2294 r2294Den 2400 16 16 5 3 r2294G150 r2294G151
private theorem r2294S2432N32 : Budget r2294Packed 2294 r2294Den 2432 32 5 := @join r2294Packed 2294 r2294Den 2432 16 16 3 2 r2294G152 r2294G153
private theorem r2294S2464N32 : Budget r2294Packed 2294 r2294Den 2464 32 4 := @join r2294Packed 2294 r2294Den 2464 16 16 2 2 r2294G154 r2294G155
private theorem r2294S2496N32 : Budget r2294Packed 2294 r2294Den 2496 32 4 := @join r2294Packed 2294 r2294Den 2496 16 16 2 2 r2294G156 r2294G157
private theorem r2294S2528N32 : Budget r2294Packed 2294 r2294Den 2528 32 9 := @join r2294Packed 2294 r2294Den 2528 16 16 4 5 r2294G158 r2294G159
private theorem r2294S2560N32 : Budget r2294Packed 2294 r2294Den 2560 32 14 := @join r2294Packed 2294 r2294Den 2560 16 16 6 8 r2294G160 r2294G161
private theorem r2294S2592N32 : Budget r2294Packed 2294 r2294Den 2592 32 20 := @join r2294Packed 2294 r2294Den 2592 16 16 9 11 r2294G162 r2294G163
private theorem r2294S2624N32 : Budget r2294Packed 2294 r2294Den 2624 32 23 := @join r2294Packed 2294 r2294Den 2624 16 16 7 16 r2294G164 r2294G165
private theorem r2294S2656N32 : Budget r2294Packed 2294 r2294Den 2656 32 35 := @join r2294Packed 2294 r2294Den 2656 16 16 17 18 r2294G166 r2294G167
private theorem r2294S2688N20 : Budget r2294Packed 2294 r2294Den 2688 20 1 := @join r2294Packed 2294 r2294Den 2688 16 4 1 0 r2294G168 r2294G169
private theorem r2294S2304N64 : Budget r2294Packed 2294 r2294Den 2304 64 73 := @join r2294Packed 2294 r2294Den 2304 32 32 57 16 r2294S2304N32 r2294S2336N32
private theorem r2294S2368N64 : Budget r2294Packed 2294 r2294Den 2368 64 20 := @join r2294Packed 2294 r2294Den 2368 32 32 12 8 r2294S2368N32 r2294S2400N32
private theorem r2294S2432N64 : Budget r2294Packed 2294 r2294Den 2432 64 9 := @join r2294Packed 2294 r2294Den 2432 32 32 5 4 r2294S2432N32 r2294S2464N32
private theorem r2294S2496N64 : Budget r2294Packed 2294 r2294Den 2496 64 13 := @join r2294Packed 2294 r2294Den 2496 32 32 4 9 r2294S2496N32 r2294S2528N32
private theorem r2294S2560N64 : Budget r2294Packed 2294 r2294Den 2560 64 34 := @join r2294Packed 2294 r2294Den 2560 32 32 14 20 r2294S2560N32 r2294S2592N32
private theorem r2294S2624N64 : Budget r2294Packed 2294 r2294Den 2624 64 58 := @join r2294Packed 2294 r2294Den 2624 32 32 23 35 r2294S2624N32 r2294S2656N32
private theorem r2294S2304N128 : Budget r2294Packed 2294 r2294Den 2304 128 93 := @join r2294Packed 2294 r2294Den 2304 64 64 73 20 r2294S2304N64 r2294S2368N64
private theorem r2294S2432N128 : Budget r2294Packed 2294 r2294Den 2432 128 22 := @join r2294Packed 2294 r2294Den 2432 64 64 9 13 r2294S2432N64 r2294S2496N64
private theorem r2294S2560N128 : Budget r2294Packed 2294 r2294Den 2560 128 92 := @join r2294Packed 2294 r2294Den 2560 64 64 34 58 r2294S2560N64 r2294S2624N64
private theorem r2294S2304N256 : Budget r2294Packed 2294 r2294Den 2304 256 115 := @join r2294Packed 2294 r2294Den 2304 128 128 93 22 r2294S2304N128 r2294S2432N128
private theorem r2294S2560N148 : Budget r2294Packed 2294 r2294Den 2560 148 93 := @join r2294Packed 2294 r2294Den 2560 128 20 92 1 r2294S2560N128 r2294S2688N20
private theorem r2294S2304N404 : Budget r2294Packed 2294 r2294Den 2304 404 208 := @join r2294Packed 2294 r2294Den 2304 256 148 115 93 r2294S2304N256 r2294S2560N148
theorem r2294Part3 : Budget r2294Packed 2294 r2294Den 2304 404 208 := r2294S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
