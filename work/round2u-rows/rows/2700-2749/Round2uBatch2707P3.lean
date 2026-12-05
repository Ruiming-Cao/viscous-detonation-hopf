import Round2uBatch2707Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2707G144 : Budget r2707Packed 2707 r2707Den 2304 16 1 := by decide +kernel
private theorem r2707G145 : Budget r2707Packed 2707 r2707Den 2320 16 1 := by decide +kernel
private theorem r2707G146 : Budget r2707Packed 2707 r2707Den 2336 16 1 := by decide +kernel
private theorem r2707G147 : Budget r2707Packed 2707 r2707Den 2352 16 1 := by decide +kernel
private theorem r2707G148 : Budget r2707Packed 2707 r2707Den 2368 16 1 := by decide +kernel
private theorem r2707G149 : Budget r2707Packed 2707 r2707Den 2384 16 5 := by decide +kernel
private theorem r2707G150 : Budget r2707Packed 2707 r2707Den 2400 16 5 := by decide +kernel
private theorem r2707G151 : Budget r2707Packed 2707 r2707Den 2416 16 4 := by decide +kernel
private theorem r2707G152 : Budget r2707Packed 2707 r2707Den 2432 16 3 := by decide +kernel
private theorem r2707G153 : Budget r2707Packed 2707 r2707Den 2448 16 5 := by decide +kernel
private theorem r2707G154 : Budget r2707Packed 2707 r2707Den 2464 16 3 := by decide +kernel
private theorem r2707G155 : Budget r2707Packed 2707 r2707Den 2480 16 2 := by decide +kernel
private theorem r2707G156 : Budget r2707Packed 2707 r2707Den 2496 16 3 := by decide +kernel
private theorem r2707G157 : Budget r2707Packed 2707 r2707Den 2512 16 4 := by decide +kernel
private theorem r2707G158 : Budget r2707Packed 2707 r2707Den 2528 16 6 := by decide +kernel
private theorem r2707G159 : Budget r2707Packed 2707 r2707Den 2544 16 3 := by decide +kernel
private theorem r2707G160 : Budget r2707Packed 2707 r2707Den 2560 16 5 := by decide +kernel
private theorem r2707G161 : Budget r2707Packed 2707 r2707Den 2576 16 8 := by decide +kernel
private theorem r2707G162 : Budget r2707Packed 2707 r2707Den 2592 16 13 := by decide +kernel
private theorem r2707G163 : Budget r2707Packed 2707 r2707Den 2608 16 16 := by decide +kernel
private theorem r2707G164 : Budget r2707Packed 2707 r2707Den 2624 16 20 := by decide +kernel
private theorem r2707G165 : Budget r2707Packed 2707 r2707Den 2640 16 14 := by decide +kernel
private theorem r2707G166 : Budget r2707Packed 2707 r2707Den 2656 16 21 := by decide +kernel
private theorem r2707G167 : Budget r2707Packed 2707 r2707Den 2672 16 20 := by decide +kernel
private theorem r2707G168 : Budget r2707Packed 2707 r2707Den 2688 16 751167 := by decide +kernel
private theorem r2707G169 : Budget r2707Packed 2707 r2707Den 2704 4 0 := by decide +kernel
private theorem r2707S2304N32 : Budget r2707Packed 2707 r2707Den 2304 32 2 := @join r2707Packed 2707 r2707Den 2304 16 16 1 1 r2707G144 r2707G145
private theorem r2707S2336N32 : Budget r2707Packed 2707 r2707Den 2336 32 2 := @join r2707Packed 2707 r2707Den 2336 16 16 1 1 r2707G146 r2707G147
private theorem r2707S2368N32 : Budget r2707Packed 2707 r2707Den 2368 32 6 := @join r2707Packed 2707 r2707Den 2368 16 16 1 5 r2707G148 r2707G149
private theorem r2707S2400N32 : Budget r2707Packed 2707 r2707Den 2400 32 9 := @join r2707Packed 2707 r2707Den 2400 16 16 5 4 r2707G150 r2707G151
private theorem r2707S2432N32 : Budget r2707Packed 2707 r2707Den 2432 32 8 := @join r2707Packed 2707 r2707Den 2432 16 16 3 5 r2707G152 r2707G153
private theorem r2707S2464N32 : Budget r2707Packed 2707 r2707Den 2464 32 5 := @join r2707Packed 2707 r2707Den 2464 16 16 3 2 r2707G154 r2707G155
private theorem r2707S2496N32 : Budget r2707Packed 2707 r2707Den 2496 32 7 := @join r2707Packed 2707 r2707Den 2496 16 16 3 4 r2707G156 r2707G157
private theorem r2707S2528N32 : Budget r2707Packed 2707 r2707Den 2528 32 9 := @join r2707Packed 2707 r2707Den 2528 16 16 6 3 r2707G158 r2707G159
private theorem r2707S2560N32 : Budget r2707Packed 2707 r2707Den 2560 32 13 := @join r2707Packed 2707 r2707Den 2560 16 16 5 8 r2707G160 r2707G161
private theorem r2707S2592N32 : Budget r2707Packed 2707 r2707Den 2592 32 29 := @join r2707Packed 2707 r2707Den 2592 16 16 13 16 r2707G162 r2707G163
private theorem r2707S2624N32 : Budget r2707Packed 2707 r2707Den 2624 32 34 := @join r2707Packed 2707 r2707Den 2624 16 16 20 14 r2707G164 r2707G165
private theorem r2707S2656N32 : Budget r2707Packed 2707 r2707Den 2656 32 41 := @join r2707Packed 2707 r2707Den 2656 16 16 21 20 r2707G166 r2707G167
private theorem r2707S2688N20 : Budget r2707Packed 2707 r2707Den 2688 20 751167 := @join r2707Packed 2707 r2707Den 2688 16 4 751167 0 r2707G168 r2707G169
private theorem r2707S2304N64 : Budget r2707Packed 2707 r2707Den 2304 64 4 := @join r2707Packed 2707 r2707Den 2304 32 32 2 2 r2707S2304N32 r2707S2336N32
private theorem r2707S2368N64 : Budget r2707Packed 2707 r2707Den 2368 64 15 := @join r2707Packed 2707 r2707Den 2368 32 32 6 9 r2707S2368N32 r2707S2400N32
private theorem r2707S2432N64 : Budget r2707Packed 2707 r2707Den 2432 64 13 := @join r2707Packed 2707 r2707Den 2432 32 32 8 5 r2707S2432N32 r2707S2464N32
private theorem r2707S2496N64 : Budget r2707Packed 2707 r2707Den 2496 64 16 := @join r2707Packed 2707 r2707Den 2496 32 32 7 9 r2707S2496N32 r2707S2528N32
private theorem r2707S2560N64 : Budget r2707Packed 2707 r2707Den 2560 64 42 := @join r2707Packed 2707 r2707Den 2560 32 32 13 29 r2707S2560N32 r2707S2592N32
private theorem r2707S2624N64 : Budget r2707Packed 2707 r2707Den 2624 64 75 := @join r2707Packed 2707 r2707Den 2624 32 32 34 41 r2707S2624N32 r2707S2656N32
private theorem r2707S2304N128 : Budget r2707Packed 2707 r2707Den 2304 128 19 := @join r2707Packed 2707 r2707Den 2304 64 64 4 15 r2707S2304N64 r2707S2368N64
private theorem r2707S2432N128 : Budget r2707Packed 2707 r2707Den 2432 128 29 := @join r2707Packed 2707 r2707Den 2432 64 64 13 16 r2707S2432N64 r2707S2496N64
private theorem r2707S2560N128 : Budget r2707Packed 2707 r2707Den 2560 128 117 := @join r2707Packed 2707 r2707Den 2560 64 64 42 75 r2707S2560N64 r2707S2624N64
private theorem r2707S2304N256 : Budget r2707Packed 2707 r2707Den 2304 256 48 := @join r2707Packed 2707 r2707Den 2304 128 128 19 29 r2707S2304N128 r2707S2432N128
private theorem r2707S2560N148 : Budget r2707Packed 2707 r2707Den 2560 148 751284 := @join r2707Packed 2707 r2707Den 2560 128 20 117 751167 r2707S2560N128 r2707S2688N20
private theorem r2707S2304N404 : Budget r2707Packed 2707 r2707Den 2304 404 751332 := @join r2707Packed 2707 r2707Den 2304 256 148 48 751284 r2707S2304N256 r2707S2560N148
theorem r2707Part3 : Budget r2707Packed 2707 r2707Den 2304 404 751332 := r2707S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
