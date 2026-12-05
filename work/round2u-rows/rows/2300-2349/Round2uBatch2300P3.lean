import Round2uBatch2300Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2300G144 : Budget r2300Packed 2300 r2300Den 2304 16 9 := by decide +kernel
private theorem r2300G145 : Budget r2300Packed 2300 r2300Den 2320 16 6 := by decide +kernel
private theorem r2300G146 : Budget r2300Packed 2300 r2300Den 2336 16 4 := by decide +kernel
private theorem r2300G147 : Budget r2300Packed 2300 r2300Den 2352 16 4 := by decide +kernel
private theorem r2300G148 : Budget r2300Packed 2300 r2300Den 2368 16 2 := by decide +kernel
private theorem r2300G149 : Budget r2300Packed 2300 r2300Den 2384 16 2 := by decide +kernel
private theorem r2300G150 : Budget r2300Packed 2300 r2300Den 2400 16 1 := by decide +kernel
private theorem r2300G151 : Budget r2300Packed 2300 r2300Den 2416 16 1 := by decide +kernel
private theorem r2300G152 : Budget r2300Packed 2300 r2300Den 2432 16 1 := by decide +kernel
private theorem r2300G153 : Budget r2300Packed 2300 r2300Den 2448 16 1 := by decide +kernel
private theorem r2300G154 : Budget r2300Packed 2300 r2300Den 2464 16 1 := by decide +kernel
private theorem r2300G155 : Budget r2300Packed 2300 r2300Den 2480 16 1 := by decide +kernel
private theorem r2300G156 : Budget r2300Packed 2300 r2300Den 2496 16 1 := by decide +kernel
private theorem r2300G157 : Budget r2300Packed 2300 r2300Den 2512 16 1 := by decide +kernel
private theorem r2300G158 : Budget r2300Packed 2300 r2300Den 2528 16 2 := by decide +kernel
private theorem r2300G159 : Budget r2300Packed 2300 r2300Den 2544 16 2 := by decide +kernel
private theorem r2300G160 : Budget r2300Packed 2300 r2300Den 2560 16 3 := by decide +kernel
private theorem r2300G161 : Budget r2300Packed 2300 r2300Den 2576 16 3 := by decide +kernel
private theorem r2300G162 : Budget r2300Packed 2300 r2300Den 2592 16 3 := by decide +kernel
private theorem r2300G163 : Budget r2300Packed 2300 r2300Den 2608 16 2 := by decide +kernel
private theorem r2300G164 : Budget r2300Packed 2300 r2300Den 2624 16 3 := by decide +kernel
private theorem r2300G165 : Budget r2300Packed 2300 r2300Den 2640 16 5 := by decide +kernel
private theorem r2300G166 : Budget r2300Packed 2300 r2300Den 2656 16 5 := by decide +kernel
private theorem r2300G167 : Budget r2300Packed 2300 r2300Den 2672 16 4 := by decide +kernel
private theorem r2300G168 : Budget r2300Packed 2300 r2300Den 2688 16 1 := by decide +kernel
private theorem r2300G169 : Budget r2300Packed 2300 r2300Den 2704 4 0 := by decide +kernel
private theorem r2300S2304N32 : Budget r2300Packed 2300 r2300Den 2304 32 15 := @join r2300Packed 2300 r2300Den 2304 16 16 9 6 r2300G144 r2300G145
private theorem r2300S2336N32 : Budget r2300Packed 2300 r2300Den 2336 32 8 := @join r2300Packed 2300 r2300Den 2336 16 16 4 4 r2300G146 r2300G147
private theorem r2300S2368N32 : Budget r2300Packed 2300 r2300Den 2368 32 4 := @join r2300Packed 2300 r2300Den 2368 16 16 2 2 r2300G148 r2300G149
private theorem r2300S2400N32 : Budget r2300Packed 2300 r2300Den 2400 32 2 := @join r2300Packed 2300 r2300Den 2400 16 16 1 1 r2300G150 r2300G151
private theorem r2300S2432N32 : Budget r2300Packed 2300 r2300Den 2432 32 2 := @join r2300Packed 2300 r2300Den 2432 16 16 1 1 r2300G152 r2300G153
private theorem r2300S2464N32 : Budget r2300Packed 2300 r2300Den 2464 32 2 := @join r2300Packed 2300 r2300Den 2464 16 16 1 1 r2300G154 r2300G155
private theorem r2300S2496N32 : Budget r2300Packed 2300 r2300Den 2496 32 2 := @join r2300Packed 2300 r2300Den 2496 16 16 1 1 r2300G156 r2300G157
private theorem r2300S2528N32 : Budget r2300Packed 2300 r2300Den 2528 32 4 := @join r2300Packed 2300 r2300Den 2528 16 16 2 2 r2300G158 r2300G159
private theorem r2300S2560N32 : Budget r2300Packed 2300 r2300Den 2560 32 6 := @join r2300Packed 2300 r2300Den 2560 16 16 3 3 r2300G160 r2300G161
private theorem r2300S2592N32 : Budget r2300Packed 2300 r2300Den 2592 32 5 := @join r2300Packed 2300 r2300Den 2592 16 16 3 2 r2300G162 r2300G163
private theorem r2300S2624N32 : Budget r2300Packed 2300 r2300Den 2624 32 8 := @join r2300Packed 2300 r2300Den 2624 16 16 3 5 r2300G164 r2300G165
private theorem r2300S2656N32 : Budget r2300Packed 2300 r2300Den 2656 32 9 := @join r2300Packed 2300 r2300Den 2656 16 16 5 4 r2300G166 r2300G167
private theorem r2300S2688N20 : Budget r2300Packed 2300 r2300Den 2688 20 1 := @join r2300Packed 2300 r2300Den 2688 16 4 1 0 r2300G168 r2300G169
private theorem r2300S2304N64 : Budget r2300Packed 2300 r2300Den 2304 64 23 := @join r2300Packed 2300 r2300Den 2304 32 32 15 8 r2300S2304N32 r2300S2336N32
private theorem r2300S2368N64 : Budget r2300Packed 2300 r2300Den 2368 64 6 := @join r2300Packed 2300 r2300Den 2368 32 32 4 2 r2300S2368N32 r2300S2400N32
private theorem r2300S2432N64 : Budget r2300Packed 2300 r2300Den 2432 64 4 := @join r2300Packed 2300 r2300Den 2432 32 32 2 2 r2300S2432N32 r2300S2464N32
private theorem r2300S2496N64 : Budget r2300Packed 2300 r2300Den 2496 64 6 := @join r2300Packed 2300 r2300Den 2496 32 32 2 4 r2300S2496N32 r2300S2528N32
private theorem r2300S2560N64 : Budget r2300Packed 2300 r2300Den 2560 64 11 := @join r2300Packed 2300 r2300Den 2560 32 32 6 5 r2300S2560N32 r2300S2592N32
private theorem r2300S2624N64 : Budget r2300Packed 2300 r2300Den 2624 64 17 := @join r2300Packed 2300 r2300Den 2624 32 32 8 9 r2300S2624N32 r2300S2656N32
private theorem r2300S2304N128 : Budget r2300Packed 2300 r2300Den 2304 128 29 := @join r2300Packed 2300 r2300Den 2304 64 64 23 6 r2300S2304N64 r2300S2368N64
private theorem r2300S2432N128 : Budget r2300Packed 2300 r2300Den 2432 128 10 := @join r2300Packed 2300 r2300Den 2432 64 64 4 6 r2300S2432N64 r2300S2496N64
private theorem r2300S2560N128 : Budget r2300Packed 2300 r2300Den 2560 128 28 := @join r2300Packed 2300 r2300Den 2560 64 64 11 17 r2300S2560N64 r2300S2624N64
private theorem r2300S2304N256 : Budget r2300Packed 2300 r2300Den 2304 256 39 := @join r2300Packed 2300 r2300Den 2304 128 128 29 10 r2300S2304N128 r2300S2432N128
private theorem r2300S2560N148 : Budget r2300Packed 2300 r2300Den 2560 148 29 := @join r2300Packed 2300 r2300Den 2560 128 20 28 1 r2300S2560N128 r2300S2688N20
private theorem r2300S2304N404 : Budget r2300Packed 2300 r2300Den 2304 404 68 := @join r2300Packed 2300 r2300Den 2304 256 148 39 29 r2300S2304N256 r2300S2560N148
theorem r2300Part3 : Budget r2300Packed 2300 r2300Den 2304 404 68 := r2300S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
