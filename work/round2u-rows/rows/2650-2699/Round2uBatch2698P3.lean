import Round2uBatch2698Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2698G144 : Budget r2698Packed 2698 r2698Den 2304 16 1 := by decide +kernel
private theorem r2698G145 : Budget r2698Packed 2698 r2698Den 2320 16 1 := by decide +kernel
private theorem r2698G146 : Budget r2698Packed 2698 r2698Den 2336 16 1 := by decide +kernel
private theorem r2698G147 : Budget r2698Packed 2698 r2698Den 2352 16 1 := by decide +kernel
private theorem r2698G148 : Budget r2698Packed 2698 r2698Den 2368 16 1 := by decide +kernel
private theorem r2698G149 : Budget r2698Packed 2698 r2698Den 2384 16 1 := by decide +kernel
private theorem r2698G150 : Budget r2698Packed 2698 r2698Den 2400 16 1 := by decide +kernel
private theorem r2698G151 : Budget r2698Packed 2698 r2698Den 2416 16 1 := by decide +kernel
private theorem r2698G152 : Budget r2698Packed 2698 r2698Den 2432 16 1 := by decide +kernel
private theorem r2698G153 : Budget r2698Packed 2698 r2698Den 2448 16 1 := by decide +kernel
private theorem r2698G154 : Budget r2698Packed 2698 r2698Den 2464 16 1 := by decide +kernel
private theorem r2698G155 : Budget r2698Packed 2698 r2698Den 2480 16 1 := by decide +kernel
private theorem r2698G156 : Budget r2698Packed 2698 r2698Den 2496 16 1 := by decide +kernel
private theorem r2698G157 : Budget r2698Packed 2698 r2698Den 2512 16 1 := by decide +kernel
private theorem r2698G158 : Budget r2698Packed 2698 r2698Den 2528 16 1 := by decide +kernel
private theorem r2698G159 : Budget r2698Packed 2698 r2698Den 2544 16 1 := by decide +kernel
private theorem r2698G160 : Budget r2698Packed 2698 r2698Den 2560 16 1 := by decide +kernel
private theorem r2698G161 : Budget r2698Packed 2698 r2698Den 2576 16 1 := by decide +kernel
private theorem r2698G162 : Budget r2698Packed 2698 r2698Den 2592 16 1 := by decide +kernel
private theorem r2698G163 : Budget r2698Packed 2698 r2698Den 2608 16 2 := by decide +kernel
private theorem r2698G164 : Budget r2698Packed 2698 r2698Den 2624 16 3 := by decide +kernel
private theorem r2698G165 : Budget r2698Packed 2698 r2698Den 2640 16 2 := by decide +kernel
private theorem r2698G166 : Budget r2698Packed 2698 r2698Den 2656 16 2 := by decide +kernel
private theorem r2698G167 : Budget r2698Packed 2698 r2698Den 2672 16 2 := by decide +kernel
private theorem r2698G168 : Budget r2698Packed 2698 r2698Den 2688 16 6 := by decide +kernel
private theorem r2698G169 : Budget r2698Packed 2698 r2698Den 2704 4 0 := by decide +kernel
private theorem r2698S2304N32 : Budget r2698Packed 2698 r2698Den 2304 32 2 := @join r2698Packed 2698 r2698Den 2304 16 16 1 1 r2698G144 r2698G145
private theorem r2698S2336N32 : Budget r2698Packed 2698 r2698Den 2336 32 2 := @join r2698Packed 2698 r2698Den 2336 16 16 1 1 r2698G146 r2698G147
private theorem r2698S2368N32 : Budget r2698Packed 2698 r2698Den 2368 32 2 := @join r2698Packed 2698 r2698Den 2368 16 16 1 1 r2698G148 r2698G149
private theorem r2698S2400N32 : Budget r2698Packed 2698 r2698Den 2400 32 2 := @join r2698Packed 2698 r2698Den 2400 16 16 1 1 r2698G150 r2698G151
private theorem r2698S2432N32 : Budget r2698Packed 2698 r2698Den 2432 32 2 := @join r2698Packed 2698 r2698Den 2432 16 16 1 1 r2698G152 r2698G153
private theorem r2698S2464N32 : Budget r2698Packed 2698 r2698Den 2464 32 2 := @join r2698Packed 2698 r2698Den 2464 16 16 1 1 r2698G154 r2698G155
private theorem r2698S2496N32 : Budget r2698Packed 2698 r2698Den 2496 32 2 := @join r2698Packed 2698 r2698Den 2496 16 16 1 1 r2698G156 r2698G157
private theorem r2698S2528N32 : Budget r2698Packed 2698 r2698Den 2528 32 2 := @join r2698Packed 2698 r2698Den 2528 16 16 1 1 r2698G158 r2698G159
private theorem r2698S2560N32 : Budget r2698Packed 2698 r2698Den 2560 32 2 := @join r2698Packed 2698 r2698Den 2560 16 16 1 1 r2698G160 r2698G161
private theorem r2698S2592N32 : Budget r2698Packed 2698 r2698Den 2592 32 3 := @join r2698Packed 2698 r2698Den 2592 16 16 1 2 r2698G162 r2698G163
private theorem r2698S2624N32 : Budget r2698Packed 2698 r2698Den 2624 32 5 := @join r2698Packed 2698 r2698Den 2624 16 16 3 2 r2698G164 r2698G165
private theorem r2698S2656N32 : Budget r2698Packed 2698 r2698Den 2656 32 4 := @join r2698Packed 2698 r2698Den 2656 16 16 2 2 r2698G166 r2698G167
private theorem r2698S2688N20 : Budget r2698Packed 2698 r2698Den 2688 20 6 := @join r2698Packed 2698 r2698Den 2688 16 4 6 0 r2698G168 r2698G169
private theorem r2698S2304N64 : Budget r2698Packed 2698 r2698Den 2304 64 4 := @join r2698Packed 2698 r2698Den 2304 32 32 2 2 r2698S2304N32 r2698S2336N32
private theorem r2698S2368N64 : Budget r2698Packed 2698 r2698Den 2368 64 4 := @join r2698Packed 2698 r2698Den 2368 32 32 2 2 r2698S2368N32 r2698S2400N32
private theorem r2698S2432N64 : Budget r2698Packed 2698 r2698Den 2432 64 4 := @join r2698Packed 2698 r2698Den 2432 32 32 2 2 r2698S2432N32 r2698S2464N32
private theorem r2698S2496N64 : Budget r2698Packed 2698 r2698Den 2496 64 4 := @join r2698Packed 2698 r2698Den 2496 32 32 2 2 r2698S2496N32 r2698S2528N32
private theorem r2698S2560N64 : Budget r2698Packed 2698 r2698Den 2560 64 5 := @join r2698Packed 2698 r2698Den 2560 32 32 2 3 r2698S2560N32 r2698S2592N32
private theorem r2698S2624N64 : Budget r2698Packed 2698 r2698Den 2624 64 9 := @join r2698Packed 2698 r2698Den 2624 32 32 5 4 r2698S2624N32 r2698S2656N32
private theorem r2698S2304N128 : Budget r2698Packed 2698 r2698Den 2304 128 8 := @join r2698Packed 2698 r2698Den 2304 64 64 4 4 r2698S2304N64 r2698S2368N64
private theorem r2698S2432N128 : Budget r2698Packed 2698 r2698Den 2432 128 8 := @join r2698Packed 2698 r2698Den 2432 64 64 4 4 r2698S2432N64 r2698S2496N64
private theorem r2698S2560N128 : Budget r2698Packed 2698 r2698Den 2560 128 14 := @join r2698Packed 2698 r2698Den 2560 64 64 5 9 r2698S2560N64 r2698S2624N64
private theorem r2698S2304N256 : Budget r2698Packed 2698 r2698Den 2304 256 16 := @join r2698Packed 2698 r2698Den 2304 128 128 8 8 r2698S2304N128 r2698S2432N128
private theorem r2698S2560N148 : Budget r2698Packed 2698 r2698Den 2560 148 20 := @join r2698Packed 2698 r2698Den 2560 128 20 14 6 r2698S2560N128 r2698S2688N20
private theorem r2698S2304N404 : Budget r2698Packed 2698 r2698Den 2304 404 36 := @join r2698Packed 2698 r2698Den 2304 256 148 16 20 r2698S2304N256 r2698S2560N148
theorem r2698Part3 : Budget r2698Packed 2698 r2698Den 2304 404 36 := r2698S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
