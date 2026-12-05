import Round2uBatch2412Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2412G144 : Budget r2412Packed 2412 r2412Den 2304 16 1 := by decide +kernel
private theorem r2412G145 : Budget r2412Packed 2412 r2412Den 2320 16 1 := by decide +kernel
private theorem r2412G146 : Budget r2412Packed 2412 r2412Den 2336 16 1 := by decide +kernel
private theorem r2412G147 : Budget r2412Packed 2412 r2412Den 2352 16 1 := by decide +kernel
private theorem r2412G148 : Budget r2412Packed 2412 r2412Den 2368 16 1 := by decide +kernel
private theorem r2412G149 : Budget r2412Packed 2412 r2412Den 2384 16 13 := by decide +kernel
private theorem r2412G150 : Budget r2412Packed 2412 r2412Den 2400 16 21 := by decide +kernel
private theorem r2412G151 : Budget r2412Packed 2412 r2412Den 2416 16 7 := by decide +kernel
private theorem r2412G152 : Budget r2412Packed 2412 r2412Den 2432 16 9 := by decide +kernel
private theorem r2412G153 : Budget r2412Packed 2412 r2412Den 2448 16 14 := by decide +kernel
private theorem r2412G154 : Budget r2412Packed 2412 r2412Den 2464 16 6 := by decide +kernel
private theorem r2412G155 : Budget r2412Packed 2412 r2412Den 2480 16 7 := by decide +kernel
private theorem r2412G156 : Budget r2412Packed 2412 r2412Den 2496 16 11 := by decide +kernel
private theorem r2412G157 : Budget r2412Packed 2412 r2412Den 2512 16 9 := by decide +kernel
private theorem r2412G158 : Budget r2412Packed 2412 r2412Den 2528 16 16 := by decide +kernel
private theorem r2412G159 : Budget r2412Packed 2412 r2412Den 2544 16 17 := by decide +kernel
private theorem r2412G160 : Budget r2412Packed 2412 r2412Den 2560 16 33 := by decide +kernel
private theorem r2412G161 : Budget r2412Packed 2412 r2412Den 2576 16 29 := by decide +kernel
private theorem r2412G162 : Budget r2412Packed 2412 r2412Den 2592 16 58 := by decide +kernel
private theorem r2412G163 : Budget r2412Packed 2412 r2412Den 2608 16 64 := by decide +kernel
private theorem r2412G164 : Budget r2412Packed 2412 r2412Den 2624 16 48 := by decide +kernel
private theorem r2412G165 : Budget r2412Packed 2412 r2412Den 2640 16 62 := by decide +kernel
private theorem r2412G166 : Budget r2412Packed 2412 r2412Den 2656 16 108 := by decide +kernel
private theorem r2412G167 : Budget r2412Packed 2412 r2412Den 2672 16 95 := by decide +kernel
private theorem r2412G168 : Budget r2412Packed 2412 r2412Den 2688 16 2 := by decide +kernel
private theorem r2412G169 : Budget r2412Packed 2412 r2412Den 2704 4 0 := by decide +kernel
private theorem r2412S2304N32 : Budget r2412Packed 2412 r2412Den 2304 32 2 := @join r2412Packed 2412 r2412Den 2304 16 16 1 1 r2412G144 r2412G145
private theorem r2412S2336N32 : Budget r2412Packed 2412 r2412Den 2336 32 2 := @join r2412Packed 2412 r2412Den 2336 16 16 1 1 r2412G146 r2412G147
private theorem r2412S2368N32 : Budget r2412Packed 2412 r2412Den 2368 32 14 := @join r2412Packed 2412 r2412Den 2368 16 16 1 13 r2412G148 r2412G149
private theorem r2412S2400N32 : Budget r2412Packed 2412 r2412Den 2400 32 28 := @join r2412Packed 2412 r2412Den 2400 16 16 21 7 r2412G150 r2412G151
private theorem r2412S2432N32 : Budget r2412Packed 2412 r2412Den 2432 32 23 := @join r2412Packed 2412 r2412Den 2432 16 16 9 14 r2412G152 r2412G153
private theorem r2412S2464N32 : Budget r2412Packed 2412 r2412Den 2464 32 13 := @join r2412Packed 2412 r2412Den 2464 16 16 6 7 r2412G154 r2412G155
private theorem r2412S2496N32 : Budget r2412Packed 2412 r2412Den 2496 32 20 := @join r2412Packed 2412 r2412Den 2496 16 16 11 9 r2412G156 r2412G157
private theorem r2412S2528N32 : Budget r2412Packed 2412 r2412Den 2528 32 33 := @join r2412Packed 2412 r2412Den 2528 16 16 16 17 r2412G158 r2412G159
private theorem r2412S2560N32 : Budget r2412Packed 2412 r2412Den 2560 32 62 := @join r2412Packed 2412 r2412Den 2560 16 16 33 29 r2412G160 r2412G161
private theorem r2412S2592N32 : Budget r2412Packed 2412 r2412Den 2592 32 122 := @join r2412Packed 2412 r2412Den 2592 16 16 58 64 r2412G162 r2412G163
private theorem r2412S2624N32 : Budget r2412Packed 2412 r2412Den 2624 32 110 := @join r2412Packed 2412 r2412Den 2624 16 16 48 62 r2412G164 r2412G165
private theorem r2412S2656N32 : Budget r2412Packed 2412 r2412Den 2656 32 203 := @join r2412Packed 2412 r2412Den 2656 16 16 108 95 r2412G166 r2412G167
private theorem r2412S2688N20 : Budget r2412Packed 2412 r2412Den 2688 20 2 := @join r2412Packed 2412 r2412Den 2688 16 4 2 0 r2412G168 r2412G169
private theorem r2412S2304N64 : Budget r2412Packed 2412 r2412Den 2304 64 4 := @join r2412Packed 2412 r2412Den 2304 32 32 2 2 r2412S2304N32 r2412S2336N32
private theorem r2412S2368N64 : Budget r2412Packed 2412 r2412Den 2368 64 42 := @join r2412Packed 2412 r2412Den 2368 32 32 14 28 r2412S2368N32 r2412S2400N32
private theorem r2412S2432N64 : Budget r2412Packed 2412 r2412Den 2432 64 36 := @join r2412Packed 2412 r2412Den 2432 32 32 23 13 r2412S2432N32 r2412S2464N32
private theorem r2412S2496N64 : Budget r2412Packed 2412 r2412Den 2496 64 53 := @join r2412Packed 2412 r2412Den 2496 32 32 20 33 r2412S2496N32 r2412S2528N32
private theorem r2412S2560N64 : Budget r2412Packed 2412 r2412Den 2560 64 184 := @join r2412Packed 2412 r2412Den 2560 32 32 62 122 r2412S2560N32 r2412S2592N32
private theorem r2412S2624N64 : Budget r2412Packed 2412 r2412Den 2624 64 313 := @join r2412Packed 2412 r2412Den 2624 32 32 110 203 r2412S2624N32 r2412S2656N32
private theorem r2412S2304N128 : Budget r2412Packed 2412 r2412Den 2304 128 46 := @join r2412Packed 2412 r2412Den 2304 64 64 4 42 r2412S2304N64 r2412S2368N64
private theorem r2412S2432N128 : Budget r2412Packed 2412 r2412Den 2432 128 89 := @join r2412Packed 2412 r2412Den 2432 64 64 36 53 r2412S2432N64 r2412S2496N64
private theorem r2412S2560N128 : Budget r2412Packed 2412 r2412Den 2560 128 497 := @join r2412Packed 2412 r2412Den 2560 64 64 184 313 r2412S2560N64 r2412S2624N64
private theorem r2412S2304N256 : Budget r2412Packed 2412 r2412Den 2304 256 135 := @join r2412Packed 2412 r2412Den 2304 128 128 46 89 r2412S2304N128 r2412S2432N128
private theorem r2412S2560N148 : Budget r2412Packed 2412 r2412Den 2560 148 499 := @join r2412Packed 2412 r2412Den 2560 128 20 497 2 r2412S2560N128 r2412S2688N20
private theorem r2412S2304N404 : Budget r2412Packed 2412 r2412Den 2304 404 634 := @join r2412Packed 2412 r2412Den 2304 256 148 135 499 r2412S2304N256 r2412S2560N148
theorem r2412Part3 : Budget r2412Packed 2412 r2412Den 2304 404 634 := r2412S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
