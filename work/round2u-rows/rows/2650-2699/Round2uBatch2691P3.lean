import Round2uBatch2691Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2691G144 : Budget r2691Packed 2691 r2691Den 2304 16 1 := by decide +kernel
private theorem r2691G145 : Budget r2691Packed 2691 r2691Den 2320 16 1 := by decide +kernel
private theorem r2691G146 : Budget r2691Packed 2691 r2691Den 2336 16 1 := by decide +kernel
private theorem r2691G147 : Budget r2691Packed 2691 r2691Den 2352 16 1 := by decide +kernel
private theorem r2691G148 : Budget r2691Packed 2691 r2691Den 2368 16 1 := by decide +kernel
private theorem r2691G149 : Budget r2691Packed 2691 r2691Den 2384 16 8 := by decide +kernel
private theorem r2691G150 : Budget r2691Packed 2691 r2691Den 2400 16 8 := by decide +kernel
private theorem r2691G151 : Budget r2691Packed 2691 r2691Den 2416 16 7 := by decide +kernel
private theorem r2691G152 : Budget r2691Packed 2691 r2691Den 2432 16 8 := by decide +kernel
private theorem r2691G153 : Budget r2691Packed 2691 r2691Den 2448 16 6 := by decide +kernel
private theorem r2691G154 : Budget r2691Packed 2691 r2691Den 2464 16 4 := by decide +kernel
private theorem r2691G155 : Budget r2691Packed 2691 r2691Den 2480 16 5 := by decide +kernel
private theorem r2691G156 : Budget r2691Packed 2691 r2691Den 2496 16 6 := by decide +kernel
private theorem r2691G157 : Budget r2691Packed 2691 r2691Den 2512 16 7 := by decide +kernel
private theorem r2691G158 : Budget r2691Packed 2691 r2691Den 2528 16 6 := by decide +kernel
private theorem r2691G159 : Budget r2691Packed 2691 r2691Den 2544 16 14 := by decide +kernel
private theorem r2691G160 : Budget r2691Packed 2691 r2691Den 2560 16 11 := by decide +kernel
private theorem r2691G161 : Budget r2691Packed 2691 r2691Den 2576 16 16 := by decide +kernel
private theorem r2691G162 : Budget r2691Packed 2691 r2691Den 2592 16 35 := by decide +kernel
private theorem r2691G163 : Budget r2691Packed 2691 r2691Den 2608 16 36 := by decide +kernel
private theorem r2691G164 : Budget r2691Packed 2691 r2691Den 2624 16 85 := by decide +kernel
private theorem r2691G165 : Budget r2691Packed 2691 r2691Den 2640 16 59 := by decide +kernel
private theorem r2691G166 : Budget r2691Packed 2691 r2691Den 2656 16 110 := by decide +kernel
private theorem r2691G167 : Budget r2691Packed 2691 r2691Den 2672 16 70 := by decide +kernel
private theorem r2691G168 : Budget r2691Packed 2691 r2691Den 2688 16 2 := by decide +kernel
private theorem r2691G169 : Budget r2691Packed 2691 r2691Den 2704 4 0 := by decide +kernel
private theorem r2691S2304N32 : Budget r2691Packed 2691 r2691Den 2304 32 2 := @join r2691Packed 2691 r2691Den 2304 16 16 1 1 r2691G144 r2691G145
private theorem r2691S2336N32 : Budget r2691Packed 2691 r2691Den 2336 32 2 := @join r2691Packed 2691 r2691Den 2336 16 16 1 1 r2691G146 r2691G147
private theorem r2691S2368N32 : Budget r2691Packed 2691 r2691Den 2368 32 9 := @join r2691Packed 2691 r2691Den 2368 16 16 1 8 r2691G148 r2691G149
private theorem r2691S2400N32 : Budget r2691Packed 2691 r2691Den 2400 32 15 := @join r2691Packed 2691 r2691Den 2400 16 16 8 7 r2691G150 r2691G151
private theorem r2691S2432N32 : Budget r2691Packed 2691 r2691Den 2432 32 14 := @join r2691Packed 2691 r2691Den 2432 16 16 8 6 r2691G152 r2691G153
private theorem r2691S2464N32 : Budget r2691Packed 2691 r2691Den 2464 32 9 := @join r2691Packed 2691 r2691Den 2464 16 16 4 5 r2691G154 r2691G155
private theorem r2691S2496N32 : Budget r2691Packed 2691 r2691Den 2496 32 13 := @join r2691Packed 2691 r2691Den 2496 16 16 6 7 r2691G156 r2691G157
private theorem r2691S2528N32 : Budget r2691Packed 2691 r2691Den 2528 32 20 := @join r2691Packed 2691 r2691Den 2528 16 16 6 14 r2691G158 r2691G159
private theorem r2691S2560N32 : Budget r2691Packed 2691 r2691Den 2560 32 27 := @join r2691Packed 2691 r2691Den 2560 16 16 11 16 r2691G160 r2691G161
private theorem r2691S2592N32 : Budget r2691Packed 2691 r2691Den 2592 32 71 := @join r2691Packed 2691 r2691Den 2592 16 16 35 36 r2691G162 r2691G163
private theorem r2691S2624N32 : Budget r2691Packed 2691 r2691Den 2624 32 144 := @join r2691Packed 2691 r2691Den 2624 16 16 85 59 r2691G164 r2691G165
private theorem r2691S2656N32 : Budget r2691Packed 2691 r2691Den 2656 32 180 := @join r2691Packed 2691 r2691Den 2656 16 16 110 70 r2691G166 r2691G167
private theorem r2691S2688N20 : Budget r2691Packed 2691 r2691Den 2688 20 2 := @join r2691Packed 2691 r2691Den 2688 16 4 2 0 r2691G168 r2691G169
private theorem r2691S2304N64 : Budget r2691Packed 2691 r2691Den 2304 64 4 := @join r2691Packed 2691 r2691Den 2304 32 32 2 2 r2691S2304N32 r2691S2336N32
private theorem r2691S2368N64 : Budget r2691Packed 2691 r2691Den 2368 64 24 := @join r2691Packed 2691 r2691Den 2368 32 32 9 15 r2691S2368N32 r2691S2400N32
private theorem r2691S2432N64 : Budget r2691Packed 2691 r2691Den 2432 64 23 := @join r2691Packed 2691 r2691Den 2432 32 32 14 9 r2691S2432N32 r2691S2464N32
private theorem r2691S2496N64 : Budget r2691Packed 2691 r2691Den 2496 64 33 := @join r2691Packed 2691 r2691Den 2496 32 32 13 20 r2691S2496N32 r2691S2528N32
private theorem r2691S2560N64 : Budget r2691Packed 2691 r2691Den 2560 64 98 := @join r2691Packed 2691 r2691Den 2560 32 32 27 71 r2691S2560N32 r2691S2592N32
private theorem r2691S2624N64 : Budget r2691Packed 2691 r2691Den 2624 64 324 := @join r2691Packed 2691 r2691Den 2624 32 32 144 180 r2691S2624N32 r2691S2656N32
private theorem r2691S2304N128 : Budget r2691Packed 2691 r2691Den 2304 128 28 := @join r2691Packed 2691 r2691Den 2304 64 64 4 24 r2691S2304N64 r2691S2368N64
private theorem r2691S2432N128 : Budget r2691Packed 2691 r2691Den 2432 128 56 := @join r2691Packed 2691 r2691Den 2432 64 64 23 33 r2691S2432N64 r2691S2496N64
private theorem r2691S2560N128 : Budget r2691Packed 2691 r2691Den 2560 128 422 := @join r2691Packed 2691 r2691Den 2560 64 64 98 324 r2691S2560N64 r2691S2624N64
private theorem r2691S2304N256 : Budget r2691Packed 2691 r2691Den 2304 256 84 := @join r2691Packed 2691 r2691Den 2304 128 128 28 56 r2691S2304N128 r2691S2432N128
private theorem r2691S2560N148 : Budget r2691Packed 2691 r2691Den 2560 148 424 := @join r2691Packed 2691 r2691Den 2560 128 20 422 2 r2691S2560N128 r2691S2688N20
private theorem r2691S2304N404 : Budget r2691Packed 2691 r2691Den 2304 404 508 := @join r2691Packed 2691 r2691Den 2304 256 148 84 424 r2691S2304N256 r2691S2560N148
theorem r2691Part3 : Budget r2691Packed 2691 r2691Den 2304 404 508 := r2691S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
