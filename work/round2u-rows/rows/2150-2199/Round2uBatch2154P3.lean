import Round2uBatch2154Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2154G144 : Budget r2154Packed 2154 r2154Den 2304 16 1 := by decide +kernel
private theorem r2154G145 : Budget r2154Packed 2154 r2154Den 2320 16 2 := by decide +kernel
private theorem r2154G146 : Budget r2154Packed 2154 r2154Den 2336 16 1 := by decide +kernel
private theorem r2154G147 : Budget r2154Packed 2154 r2154Den 2352 16 1 := by decide +kernel
private theorem r2154G148 : Budget r2154Packed 2154 r2154Den 2368 16 1 := by decide +kernel
private theorem r2154G149 : Budget r2154Packed 2154 r2154Den 2384 16 1 := by decide +kernel
private theorem r2154G150 : Budget r2154Packed 2154 r2154Den 2400 16 1 := by decide +kernel
private theorem r2154G151 : Budget r2154Packed 2154 r2154Den 2416 16 1 := by decide +kernel
private theorem r2154G152 : Budget r2154Packed 2154 r2154Den 2432 16 1 := by decide +kernel
private theorem r2154G153 : Budget r2154Packed 2154 r2154Den 2448 16 1 := by decide +kernel
private theorem r2154G154 : Budget r2154Packed 2154 r2154Den 2464 16 1 := by decide +kernel
private theorem r2154G155 : Budget r2154Packed 2154 r2154Den 2480 16 1 := by decide +kernel
private theorem r2154G156 : Budget r2154Packed 2154 r2154Den 2496 16 1 := by decide +kernel
private theorem r2154G157 : Budget r2154Packed 2154 r2154Den 2512 16 1 := by decide +kernel
private theorem r2154G158 : Budget r2154Packed 2154 r2154Den 2528 16 1 := by decide +kernel
private theorem r2154G159 : Budget r2154Packed 2154 r2154Den 2544 16 1 := by decide +kernel
private theorem r2154G160 : Budget r2154Packed 2154 r2154Den 2560 16 1 := by decide +kernel
private theorem r2154G161 : Budget r2154Packed 2154 r2154Den 2576 16 1 := by decide +kernel
private theorem r2154G162 : Budget r2154Packed 2154 r2154Den 2592 16 1 := by decide +kernel
private theorem r2154G163 : Budget r2154Packed 2154 r2154Den 2608 16 1 := by decide +kernel
private theorem r2154G164 : Budget r2154Packed 2154 r2154Den 2624 16 1 := by decide +kernel
private theorem r2154G165 : Budget r2154Packed 2154 r2154Den 2640 16 1 := by decide +kernel
private theorem r2154G166 : Budget r2154Packed 2154 r2154Den 2656 16 1 := by decide +kernel
private theorem r2154G167 : Budget r2154Packed 2154 r2154Den 2672 16 1 := by decide +kernel
private theorem r2154G168 : Budget r2154Packed 2154 r2154Den 2688 16 1 := by decide +kernel
private theorem r2154G169 : Budget r2154Packed 2154 r2154Den 2704 4 0 := by decide +kernel
private theorem r2154S2304N32 : Budget r2154Packed 2154 r2154Den 2304 32 3 := @join r2154Packed 2154 r2154Den 2304 16 16 1 2 r2154G144 r2154G145
private theorem r2154S2336N32 : Budget r2154Packed 2154 r2154Den 2336 32 2 := @join r2154Packed 2154 r2154Den 2336 16 16 1 1 r2154G146 r2154G147
private theorem r2154S2368N32 : Budget r2154Packed 2154 r2154Den 2368 32 2 := @join r2154Packed 2154 r2154Den 2368 16 16 1 1 r2154G148 r2154G149
private theorem r2154S2400N32 : Budget r2154Packed 2154 r2154Den 2400 32 2 := @join r2154Packed 2154 r2154Den 2400 16 16 1 1 r2154G150 r2154G151
private theorem r2154S2432N32 : Budget r2154Packed 2154 r2154Den 2432 32 2 := @join r2154Packed 2154 r2154Den 2432 16 16 1 1 r2154G152 r2154G153
private theorem r2154S2464N32 : Budget r2154Packed 2154 r2154Den 2464 32 2 := @join r2154Packed 2154 r2154Den 2464 16 16 1 1 r2154G154 r2154G155
private theorem r2154S2496N32 : Budget r2154Packed 2154 r2154Den 2496 32 2 := @join r2154Packed 2154 r2154Den 2496 16 16 1 1 r2154G156 r2154G157
private theorem r2154S2528N32 : Budget r2154Packed 2154 r2154Den 2528 32 2 := @join r2154Packed 2154 r2154Den 2528 16 16 1 1 r2154G158 r2154G159
private theorem r2154S2560N32 : Budget r2154Packed 2154 r2154Den 2560 32 2 := @join r2154Packed 2154 r2154Den 2560 16 16 1 1 r2154G160 r2154G161
private theorem r2154S2592N32 : Budget r2154Packed 2154 r2154Den 2592 32 2 := @join r2154Packed 2154 r2154Den 2592 16 16 1 1 r2154G162 r2154G163
private theorem r2154S2624N32 : Budget r2154Packed 2154 r2154Den 2624 32 2 := @join r2154Packed 2154 r2154Den 2624 16 16 1 1 r2154G164 r2154G165
private theorem r2154S2656N32 : Budget r2154Packed 2154 r2154Den 2656 32 2 := @join r2154Packed 2154 r2154Den 2656 16 16 1 1 r2154G166 r2154G167
private theorem r2154S2688N20 : Budget r2154Packed 2154 r2154Den 2688 20 1 := @join r2154Packed 2154 r2154Den 2688 16 4 1 0 r2154G168 r2154G169
private theorem r2154S2304N64 : Budget r2154Packed 2154 r2154Den 2304 64 5 := @join r2154Packed 2154 r2154Den 2304 32 32 3 2 r2154S2304N32 r2154S2336N32
private theorem r2154S2368N64 : Budget r2154Packed 2154 r2154Den 2368 64 4 := @join r2154Packed 2154 r2154Den 2368 32 32 2 2 r2154S2368N32 r2154S2400N32
private theorem r2154S2432N64 : Budget r2154Packed 2154 r2154Den 2432 64 4 := @join r2154Packed 2154 r2154Den 2432 32 32 2 2 r2154S2432N32 r2154S2464N32
private theorem r2154S2496N64 : Budget r2154Packed 2154 r2154Den 2496 64 4 := @join r2154Packed 2154 r2154Den 2496 32 32 2 2 r2154S2496N32 r2154S2528N32
private theorem r2154S2560N64 : Budget r2154Packed 2154 r2154Den 2560 64 4 := @join r2154Packed 2154 r2154Den 2560 32 32 2 2 r2154S2560N32 r2154S2592N32
private theorem r2154S2624N64 : Budget r2154Packed 2154 r2154Den 2624 64 4 := @join r2154Packed 2154 r2154Den 2624 32 32 2 2 r2154S2624N32 r2154S2656N32
private theorem r2154S2304N128 : Budget r2154Packed 2154 r2154Den 2304 128 9 := @join r2154Packed 2154 r2154Den 2304 64 64 5 4 r2154S2304N64 r2154S2368N64
private theorem r2154S2432N128 : Budget r2154Packed 2154 r2154Den 2432 128 8 := @join r2154Packed 2154 r2154Den 2432 64 64 4 4 r2154S2432N64 r2154S2496N64
private theorem r2154S2560N128 : Budget r2154Packed 2154 r2154Den 2560 128 8 := @join r2154Packed 2154 r2154Den 2560 64 64 4 4 r2154S2560N64 r2154S2624N64
private theorem r2154S2304N256 : Budget r2154Packed 2154 r2154Den 2304 256 17 := @join r2154Packed 2154 r2154Den 2304 128 128 9 8 r2154S2304N128 r2154S2432N128
private theorem r2154S2560N148 : Budget r2154Packed 2154 r2154Den 2560 148 9 := @join r2154Packed 2154 r2154Den 2560 128 20 8 1 r2154S2560N128 r2154S2688N20
private theorem r2154S2304N404 : Budget r2154Packed 2154 r2154Den 2304 404 26 := @join r2154Packed 2154 r2154Den 2304 256 148 17 9 r2154S2304N256 r2154S2560N148
theorem r2154Part3 : Budget r2154Packed 2154 r2154Den 2304 404 26 := r2154S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
