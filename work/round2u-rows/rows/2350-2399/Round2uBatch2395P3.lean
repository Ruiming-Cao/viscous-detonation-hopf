import Round2uBatch2395Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2395G144 : Budget r2395Packed 2395 r2395Den 2304 16 1 := by decide +kernel
private theorem r2395G145 : Budget r2395Packed 2395 r2395Den 2320 16 1 := by decide +kernel
private theorem r2395G146 : Budget r2395Packed 2395 r2395Den 2336 16 1 := by decide +kernel
private theorem r2395G147 : Budget r2395Packed 2395 r2395Den 2352 16 6 := by decide +kernel
private theorem r2395G148 : Budget r2395Packed 2395 r2395Den 2368 16 29 := by decide +kernel
private theorem r2395G149 : Budget r2395Packed 2395 r2395Den 2384 16 45 := by decide +kernel
private theorem r2395G150 : Budget r2395Packed 2395 r2395Den 2400 16 16 := by decide +kernel
private theorem r2395G151 : Budget r2395Packed 2395 r2395Den 2416 16 7 := by decide +kernel
private theorem r2395G152 : Budget r2395Packed 2395 r2395Den 2432 16 12 := by decide +kernel
private theorem r2395G153 : Budget r2395Packed 2395 r2395Den 2448 16 7 := by decide +kernel
private theorem r2395G154 : Budget r2395Packed 2395 r2395Den 2464 16 7 := by decide +kernel
private theorem r2395G155 : Budget r2395Packed 2395 r2395Den 2480 16 4 := by decide +kernel
private theorem r2395G156 : Budget r2395Packed 2395 r2395Den 2496 16 6 := by decide +kernel
private theorem r2395G157 : Budget r2395Packed 2395 r2395Den 2512 16 9 := by decide +kernel
private theorem r2395G158 : Budget r2395Packed 2395 r2395Den 2528 16 7 := by decide +kernel
private theorem r2395G159 : Budget r2395Packed 2395 r2395Den 2544 16 14 := by decide +kernel
private theorem r2395G160 : Budget r2395Packed 2395 r2395Den 2560 16 16 := by decide +kernel
private theorem r2395G161 : Budget r2395Packed 2395 r2395Den 2576 16 23 := by decide +kernel
private theorem r2395G162 : Budget r2395Packed 2395 r2395Den 2592 16 29 := by decide +kernel
private theorem r2395G163 : Budget r2395Packed 2395 r2395Den 2608 16 26 := by decide +kernel
private theorem r2395G164 : Budget r2395Packed 2395 r2395Den 2624 16 34 := by decide +kernel
private theorem r2395G165 : Budget r2395Packed 2395 r2395Den 2640 16 63 := by decide +kernel
private theorem r2395G166 : Budget r2395Packed 2395 r2395Den 2656 16 125 := by decide +kernel
private theorem r2395G167 : Budget r2395Packed 2395 r2395Den 2672 16 105 := by decide +kernel
private theorem r2395G168 : Budget r2395Packed 2395 r2395Den 2688 16 3 := by decide +kernel
private theorem r2395G169 : Budget r2395Packed 2395 r2395Den 2704 4 0 := by decide +kernel
private theorem r2395S2304N32 : Budget r2395Packed 2395 r2395Den 2304 32 2 := @join r2395Packed 2395 r2395Den 2304 16 16 1 1 r2395G144 r2395G145
private theorem r2395S2336N32 : Budget r2395Packed 2395 r2395Den 2336 32 7 := @join r2395Packed 2395 r2395Den 2336 16 16 1 6 r2395G146 r2395G147
private theorem r2395S2368N32 : Budget r2395Packed 2395 r2395Den 2368 32 74 := @join r2395Packed 2395 r2395Den 2368 16 16 29 45 r2395G148 r2395G149
private theorem r2395S2400N32 : Budget r2395Packed 2395 r2395Den 2400 32 23 := @join r2395Packed 2395 r2395Den 2400 16 16 16 7 r2395G150 r2395G151
private theorem r2395S2432N32 : Budget r2395Packed 2395 r2395Den 2432 32 19 := @join r2395Packed 2395 r2395Den 2432 16 16 12 7 r2395G152 r2395G153
private theorem r2395S2464N32 : Budget r2395Packed 2395 r2395Den 2464 32 11 := @join r2395Packed 2395 r2395Den 2464 16 16 7 4 r2395G154 r2395G155
private theorem r2395S2496N32 : Budget r2395Packed 2395 r2395Den 2496 32 15 := @join r2395Packed 2395 r2395Den 2496 16 16 6 9 r2395G156 r2395G157
private theorem r2395S2528N32 : Budget r2395Packed 2395 r2395Den 2528 32 21 := @join r2395Packed 2395 r2395Den 2528 16 16 7 14 r2395G158 r2395G159
private theorem r2395S2560N32 : Budget r2395Packed 2395 r2395Den 2560 32 39 := @join r2395Packed 2395 r2395Den 2560 16 16 16 23 r2395G160 r2395G161
private theorem r2395S2592N32 : Budget r2395Packed 2395 r2395Den 2592 32 55 := @join r2395Packed 2395 r2395Den 2592 16 16 29 26 r2395G162 r2395G163
private theorem r2395S2624N32 : Budget r2395Packed 2395 r2395Den 2624 32 97 := @join r2395Packed 2395 r2395Den 2624 16 16 34 63 r2395G164 r2395G165
private theorem r2395S2656N32 : Budget r2395Packed 2395 r2395Den 2656 32 230 := @join r2395Packed 2395 r2395Den 2656 16 16 125 105 r2395G166 r2395G167
private theorem r2395S2688N20 : Budget r2395Packed 2395 r2395Den 2688 20 3 := @join r2395Packed 2395 r2395Den 2688 16 4 3 0 r2395G168 r2395G169
private theorem r2395S2304N64 : Budget r2395Packed 2395 r2395Den 2304 64 9 := @join r2395Packed 2395 r2395Den 2304 32 32 2 7 r2395S2304N32 r2395S2336N32
private theorem r2395S2368N64 : Budget r2395Packed 2395 r2395Den 2368 64 97 := @join r2395Packed 2395 r2395Den 2368 32 32 74 23 r2395S2368N32 r2395S2400N32
private theorem r2395S2432N64 : Budget r2395Packed 2395 r2395Den 2432 64 30 := @join r2395Packed 2395 r2395Den 2432 32 32 19 11 r2395S2432N32 r2395S2464N32
private theorem r2395S2496N64 : Budget r2395Packed 2395 r2395Den 2496 64 36 := @join r2395Packed 2395 r2395Den 2496 32 32 15 21 r2395S2496N32 r2395S2528N32
private theorem r2395S2560N64 : Budget r2395Packed 2395 r2395Den 2560 64 94 := @join r2395Packed 2395 r2395Den 2560 32 32 39 55 r2395S2560N32 r2395S2592N32
private theorem r2395S2624N64 : Budget r2395Packed 2395 r2395Den 2624 64 327 := @join r2395Packed 2395 r2395Den 2624 32 32 97 230 r2395S2624N32 r2395S2656N32
private theorem r2395S2304N128 : Budget r2395Packed 2395 r2395Den 2304 128 106 := @join r2395Packed 2395 r2395Den 2304 64 64 9 97 r2395S2304N64 r2395S2368N64
private theorem r2395S2432N128 : Budget r2395Packed 2395 r2395Den 2432 128 66 := @join r2395Packed 2395 r2395Den 2432 64 64 30 36 r2395S2432N64 r2395S2496N64
private theorem r2395S2560N128 : Budget r2395Packed 2395 r2395Den 2560 128 421 := @join r2395Packed 2395 r2395Den 2560 64 64 94 327 r2395S2560N64 r2395S2624N64
private theorem r2395S2304N256 : Budget r2395Packed 2395 r2395Den 2304 256 172 := @join r2395Packed 2395 r2395Den 2304 128 128 106 66 r2395S2304N128 r2395S2432N128
private theorem r2395S2560N148 : Budget r2395Packed 2395 r2395Den 2560 148 424 := @join r2395Packed 2395 r2395Den 2560 128 20 421 3 r2395S2560N128 r2395S2688N20
private theorem r2395S2304N404 : Budget r2395Packed 2395 r2395Den 2304 404 596 := @join r2395Packed 2395 r2395Den 2304 256 148 172 424 r2395S2304N256 r2395S2560N148
theorem r2395Part3 : Budget r2395Packed 2395 r2395Den 2304 404 596 := r2395S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
