import Round2uBatch2240Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2240G144 : Budget r2240Packed 2240 r2240Den 2304 16 2 := by decide +kernel
private theorem r2240G145 : Budget r2240Packed 2240 r2240Den 2320 16 2 := by decide +kernel
private theorem r2240G146 : Budget r2240Packed 2240 r2240Den 2336 16 1 := by decide +kernel
private theorem r2240G147 : Budget r2240Packed 2240 r2240Den 2352 16 1 := by decide +kernel
private theorem r2240G148 : Budget r2240Packed 2240 r2240Den 2368 16 1 := by decide +kernel
private theorem r2240G149 : Budget r2240Packed 2240 r2240Den 2384 16 1 := by decide +kernel
private theorem r2240G150 : Budget r2240Packed 2240 r2240Den 2400 16 1 := by decide +kernel
private theorem r2240G151 : Budget r2240Packed 2240 r2240Den 2416 16 1 := by decide +kernel
private theorem r2240G152 : Budget r2240Packed 2240 r2240Den 2432 16 1 := by decide +kernel
private theorem r2240G153 : Budget r2240Packed 2240 r2240Den 2448 16 1 := by decide +kernel
private theorem r2240G154 : Budget r2240Packed 2240 r2240Den 2464 16 1 := by decide +kernel
private theorem r2240G155 : Budget r2240Packed 2240 r2240Den 2480 16 1 := by decide +kernel
private theorem r2240G156 : Budget r2240Packed 2240 r2240Den 2496 16 1 := by decide +kernel
private theorem r2240G157 : Budget r2240Packed 2240 r2240Den 2512 16 1 := by decide +kernel
private theorem r2240G158 : Budget r2240Packed 2240 r2240Den 2528 16 1 := by decide +kernel
private theorem r2240G159 : Budget r2240Packed 2240 r2240Den 2544 16 1 := by decide +kernel
private theorem r2240G160 : Budget r2240Packed 2240 r2240Den 2560 16 1 := by decide +kernel
private theorem r2240G161 : Budget r2240Packed 2240 r2240Den 2576 16 1 := by decide +kernel
private theorem r2240G162 : Budget r2240Packed 2240 r2240Den 2592 16 1 := by decide +kernel
private theorem r2240G163 : Budget r2240Packed 2240 r2240Den 2608 16 1 := by decide +kernel
private theorem r2240G164 : Budget r2240Packed 2240 r2240Den 2624 16 1 := by decide +kernel
private theorem r2240G165 : Budget r2240Packed 2240 r2240Den 2640 16 2 := by decide +kernel
private theorem r2240G166 : Budget r2240Packed 2240 r2240Den 2656 16 2 := by decide +kernel
private theorem r2240G167 : Budget r2240Packed 2240 r2240Den 2672 16 1 := by decide +kernel
private theorem r2240G168 : Budget r2240Packed 2240 r2240Den 2688 16 1 := by decide +kernel
private theorem r2240G169 : Budget r2240Packed 2240 r2240Den 2704 4 0 := by decide +kernel
private theorem r2240S2304N32 : Budget r2240Packed 2240 r2240Den 2304 32 4 := @join r2240Packed 2240 r2240Den 2304 16 16 2 2 r2240G144 r2240G145
private theorem r2240S2336N32 : Budget r2240Packed 2240 r2240Den 2336 32 2 := @join r2240Packed 2240 r2240Den 2336 16 16 1 1 r2240G146 r2240G147
private theorem r2240S2368N32 : Budget r2240Packed 2240 r2240Den 2368 32 2 := @join r2240Packed 2240 r2240Den 2368 16 16 1 1 r2240G148 r2240G149
private theorem r2240S2400N32 : Budget r2240Packed 2240 r2240Den 2400 32 2 := @join r2240Packed 2240 r2240Den 2400 16 16 1 1 r2240G150 r2240G151
private theorem r2240S2432N32 : Budget r2240Packed 2240 r2240Den 2432 32 2 := @join r2240Packed 2240 r2240Den 2432 16 16 1 1 r2240G152 r2240G153
private theorem r2240S2464N32 : Budget r2240Packed 2240 r2240Den 2464 32 2 := @join r2240Packed 2240 r2240Den 2464 16 16 1 1 r2240G154 r2240G155
private theorem r2240S2496N32 : Budget r2240Packed 2240 r2240Den 2496 32 2 := @join r2240Packed 2240 r2240Den 2496 16 16 1 1 r2240G156 r2240G157
private theorem r2240S2528N32 : Budget r2240Packed 2240 r2240Den 2528 32 2 := @join r2240Packed 2240 r2240Den 2528 16 16 1 1 r2240G158 r2240G159
private theorem r2240S2560N32 : Budget r2240Packed 2240 r2240Den 2560 32 2 := @join r2240Packed 2240 r2240Den 2560 16 16 1 1 r2240G160 r2240G161
private theorem r2240S2592N32 : Budget r2240Packed 2240 r2240Den 2592 32 2 := @join r2240Packed 2240 r2240Den 2592 16 16 1 1 r2240G162 r2240G163
private theorem r2240S2624N32 : Budget r2240Packed 2240 r2240Den 2624 32 3 := @join r2240Packed 2240 r2240Den 2624 16 16 1 2 r2240G164 r2240G165
private theorem r2240S2656N32 : Budget r2240Packed 2240 r2240Den 2656 32 3 := @join r2240Packed 2240 r2240Den 2656 16 16 2 1 r2240G166 r2240G167
private theorem r2240S2688N20 : Budget r2240Packed 2240 r2240Den 2688 20 1 := @join r2240Packed 2240 r2240Den 2688 16 4 1 0 r2240G168 r2240G169
private theorem r2240S2304N64 : Budget r2240Packed 2240 r2240Den 2304 64 6 := @join r2240Packed 2240 r2240Den 2304 32 32 4 2 r2240S2304N32 r2240S2336N32
private theorem r2240S2368N64 : Budget r2240Packed 2240 r2240Den 2368 64 4 := @join r2240Packed 2240 r2240Den 2368 32 32 2 2 r2240S2368N32 r2240S2400N32
private theorem r2240S2432N64 : Budget r2240Packed 2240 r2240Den 2432 64 4 := @join r2240Packed 2240 r2240Den 2432 32 32 2 2 r2240S2432N32 r2240S2464N32
private theorem r2240S2496N64 : Budget r2240Packed 2240 r2240Den 2496 64 4 := @join r2240Packed 2240 r2240Den 2496 32 32 2 2 r2240S2496N32 r2240S2528N32
private theorem r2240S2560N64 : Budget r2240Packed 2240 r2240Den 2560 64 4 := @join r2240Packed 2240 r2240Den 2560 32 32 2 2 r2240S2560N32 r2240S2592N32
private theorem r2240S2624N64 : Budget r2240Packed 2240 r2240Den 2624 64 6 := @join r2240Packed 2240 r2240Den 2624 32 32 3 3 r2240S2624N32 r2240S2656N32
private theorem r2240S2304N128 : Budget r2240Packed 2240 r2240Den 2304 128 10 := @join r2240Packed 2240 r2240Den 2304 64 64 6 4 r2240S2304N64 r2240S2368N64
private theorem r2240S2432N128 : Budget r2240Packed 2240 r2240Den 2432 128 8 := @join r2240Packed 2240 r2240Den 2432 64 64 4 4 r2240S2432N64 r2240S2496N64
private theorem r2240S2560N128 : Budget r2240Packed 2240 r2240Den 2560 128 10 := @join r2240Packed 2240 r2240Den 2560 64 64 4 6 r2240S2560N64 r2240S2624N64
private theorem r2240S2304N256 : Budget r2240Packed 2240 r2240Den 2304 256 18 := @join r2240Packed 2240 r2240Den 2304 128 128 10 8 r2240S2304N128 r2240S2432N128
private theorem r2240S2560N148 : Budget r2240Packed 2240 r2240Den 2560 148 11 := @join r2240Packed 2240 r2240Den 2560 128 20 10 1 r2240S2560N128 r2240S2688N20
private theorem r2240S2304N404 : Budget r2240Packed 2240 r2240Den 2304 404 29 := @join r2240Packed 2240 r2240Den 2304 256 148 18 11 r2240S2304N256 r2240S2560N148
theorem r2240Part3 : Budget r2240Packed 2240 r2240Den 2304 404 29 := r2240S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
