import Round2uBatch2261Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2261G144 : Budget r2261Packed 2261 r2261Den 2304 16 9 := by decide +kernel
private theorem r2261G145 : Budget r2261Packed 2261 r2261Den 2320 16 8 := by decide +kernel
private theorem r2261G146 : Budget r2261Packed 2261 r2261Den 2336 16 3 := by decide +kernel
private theorem r2261G147 : Budget r2261Packed 2261 r2261Den 2352 16 3 := by decide +kernel
private theorem r2261G148 : Budget r2261Packed 2261 r2261Den 2368 16 3 := by decide +kernel
private theorem r2261G149 : Budget r2261Packed 2261 r2261Den 2384 16 1 := by decide +kernel
private theorem r2261G150 : Budget r2261Packed 2261 r2261Den 2400 16 1 := by decide +kernel
private theorem r2261G151 : Budget r2261Packed 2261 r2261Den 2416 16 1 := by decide +kernel
private theorem r2261G152 : Budget r2261Packed 2261 r2261Den 2432 16 1 := by decide +kernel
private theorem r2261G153 : Budget r2261Packed 2261 r2261Den 2448 16 1 := by decide +kernel
private theorem r2261G154 : Budget r2261Packed 2261 r2261Den 2464 16 1 := by decide +kernel
private theorem r2261G155 : Budget r2261Packed 2261 r2261Den 2480 16 1 := by decide +kernel
private theorem r2261G156 : Budget r2261Packed 2261 r2261Den 2496 16 1 := by decide +kernel
private theorem r2261G157 : Budget r2261Packed 2261 r2261Den 2512 16 1 := by decide +kernel
private theorem r2261G158 : Budget r2261Packed 2261 r2261Den 2528 16 1 := by decide +kernel
private theorem r2261G159 : Budget r2261Packed 2261 r2261Den 2544 16 2 := by decide +kernel
private theorem r2261G160 : Budget r2261Packed 2261 r2261Den 2560 16 2 := by decide +kernel
private theorem r2261G161 : Budget r2261Packed 2261 r2261Den 2576 16 1 := by decide +kernel
private theorem r2261G162 : Budget r2261Packed 2261 r2261Den 2592 16 2 := by decide +kernel
private theorem r2261G163 : Budget r2261Packed 2261 r2261Den 2608 16 4 := by decide +kernel
private theorem r2261G164 : Budget r2261Packed 2261 r2261Den 2624 16 2 := by decide +kernel
private theorem r2261G165 : Budget r2261Packed 2261 r2261Den 2640 16 5 := by decide +kernel
private theorem r2261G166 : Budget r2261Packed 2261 r2261Den 2656 16 5 := by decide +kernel
private theorem r2261G167 : Budget r2261Packed 2261 r2261Den 2672 16 7 := by decide +kernel
private theorem r2261G168 : Budget r2261Packed 2261 r2261Den 2688 16 1 := by decide +kernel
private theorem r2261G169 : Budget r2261Packed 2261 r2261Den 2704 4 0 := by decide +kernel
private theorem r2261S2304N32 : Budget r2261Packed 2261 r2261Den 2304 32 17 := @join r2261Packed 2261 r2261Den 2304 16 16 9 8 r2261G144 r2261G145
private theorem r2261S2336N32 : Budget r2261Packed 2261 r2261Den 2336 32 6 := @join r2261Packed 2261 r2261Den 2336 16 16 3 3 r2261G146 r2261G147
private theorem r2261S2368N32 : Budget r2261Packed 2261 r2261Den 2368 32 4 := @join r2261Packed 2261 r2261Den 2368 16 16 3 1 r2261G148 r2261G149
private theorem r2261S2400N32 : Budget r2261Packed 2261 r2261Den 2400 32 2 := @join r2261Packed 2261 r2261Den 2400 16 16 1 1 r2261G150 r2261G151
private theorem r2261S2432N32 : Budget r2261Packed 2261 r2261Den 2432 32 2 := @join r2261Packed 2261 r2261Den 2432 16 16 1 1 r2261G152 r2261G153
private theorem r2261S2464N32 : Budget r2261Packed 2261 r2261Den 2464 32 2 := @join r2261Packed 2261 r2261Den 2464 16 16 1 1 r2261G154 r2261G155
private theorem r2261S2496N32 : Budget r2261Packed 2261 r2261Den 2496 32 2 := @join r2261Packed 2261 r2261Den 2496 16 16 1 1 r2261G156 r2261G157
private theorem r2261S2528N32 : Budget r2261Packed 2261 r2261Den 2528 32 3 := @join r2261Packed 2261 r2261Den 2528 16 16 1 2 r2261G158 r2261G159
private theorem r2261S2560N32 : Budget r2261Packed 2261 r2261Den 2560 32 3 := @join r2261Packed 2261 r2261Den 2560 16 16 2 1 r2261G160 r2261G161
private theorem r2261S2592N32 : Budget r2261Packed 2261 r2261Den 2592 32 6 := @join r2261Packed 2261 r2261Den 2592 16 16 2 4 r2261G162 r2261G163
private theorem r2261S2624N32 : Budget r2261Packed 2261 r2261Den 2624 32 7 := @join r2261Packed 2261 r2261Den 2624 16 16 2 5 r2261G164 r2261G165
private theorem r2261S2656N32 : Budget r2261Packed 2261 r2261Den 2656 32 12 := @join r2261Packed 2261 r2261Den 2656 16 16 5 7 r2261G166 r2261G167
private theorem r2261S2688N20 : Budget r2261Packed 2261 r2261Den 2688 20 1 := @join r2261Packed 2261 r2261Den 2688 16 4 1 0 r2261G168 r2261G169
private theorem r2261S2304N64 : Budget r2261Packed 2261 r2261Den 2304 64 23 := @join r2261Packed 2261 r2261Den 2304 32 32 17 6 r2261S2304N32 r2261S2336N32
private theorem r2261S2368N64 : Budget r2261Packed 2261 r2261Den 2368 64 6 := @join r2261Packed 2261 r2261Den 2368 32 32 4 2 r2261S2368N32 r2261S2400N32
private theorem r2261S2432N64 : Budget r2261Packed 2261 r2261Den 2432 64 4 := @join r2261Packed 2261 r2261Den 2432 32 32 2 2 r2261S2432N32 r2261S2464N32
private theorem r2261S2496N64 : Budget r2261Packed 2261 r2261Den 2496 64 5 := @join r2261Packed 2261 r2261Den 2496 32 32 2 3 r2261S2496N32 r2261S2528N32
private theorem r2261S2560N64 : Budget r2261Packed 2261 r2261Den 2560 64 9 := @join r2261Packed 2261 r2261Den 2560 32 32 3 6 r2261S2560N32 r2261S2592N32
private theorem r2261S2624N64 : Budget r2261Packed 2261 r2261Den 2624 64 19 := @join r2261Packed 2261 r2261Den 2624 32 32 7 12 r2261S2624N32 r2261S2656N32
private theorem r2261S2304N128 : Budget r2261Packed 2261 r2261Den 2304 128 29 := @join r2261Packed 2261 r2261Den 2304 64 64 23 6 r2261S2304N64 r2261S2368N64
private theorem r2261S2432N128 : Budget r2261Packed 2261 r2261Den 2432 128 9 := @join r2261Packed 2261 r2261Den 2432 64 64 4 5 r2261S2432N64 r2261S2496N64
private theorem r2261S2560N128 : Budget r2261Packed 2261 r2261Den 2560 128 28 := @join r2261Packed 2261 r2261Den 2560 64 64 9 19 r2261S2560N64 r2261S2624N64
private theorem r2261S2304N256 : Budget r2261Packed 2261 r2261Den 2304 256 38 := @join r2261Packed 2261 r2261Den 2304 128 128 29 9 r2261S2304N128 r2261S2432N128
private theorem r2261S2560N148 : Budget r2261Packed 2261 r2261Den 2560 148 29 := @join r2261Packed 2261 r2261Den 2560 128 20 28 1 r2261S2560N128 r2261S2688N20
private theorem r2261S2304N404 : Budget r2261Packed 2261 r2261Den 2304 404 67 := @join r2261Packed 2261 r2261Den 2304 256 148 38 29 r2261S2304N256 r2261S2560N148
theorem r2261Part3 : Budget r2261Packed 2261 r2261Den 2304 404 67 := r2261S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
