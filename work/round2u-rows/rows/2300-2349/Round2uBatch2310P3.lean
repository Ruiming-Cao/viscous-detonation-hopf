import Round2uBatch2310Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2310G144 : Budget r2310Packed 2310 r2310Den 2304 16 69 := by decide +kernel
private theorem r2310G145 : Budget r2310Packed 2310 r2310Den 2320 16 33 := by decide +kernel
private theorem r2310G146 : Budget r2310Packed 2310 r2310Den 2336 16 13 := by decide +kernel
private theorem r2310G147 : Budget r2310Packed 2310 r2310Den 2352 16 10 := by decide +kernel
private theorem r2310G148 : Budget r2310Packed 2310 r2310Den 2368 16 15 := by decide +kernel
private theorem r2310G149 : Budget r2310Packed 2310 r2310Den 2384 16 8 := by decide +kernel
private theorem r2310G150 : Budget r2310Packed 2310 r2310Den 2400 16 4 := by decide +kernel
private theorem r2310G151 : Budget r2310Packed 2310 r2310Den 2416 16 5 := by decide +kernel
private theorem r2310G152 : Budget r2310Packed 2310 r2310Den 2432 16 3 := by decide +kernel
private theorem r2310G153 : Budget r2310Packed 2310 r2310Den 2448 16 3 := by decide +kernel
private theorem r2310G154 : Budget r2310Packed 2310 r2310Den 2464 16 4 := by decide +kernel
private theorem r2310G155 : Budget r2310Packed 2310 r2310Den 2480 16 3 := by decide +kernel
private theorem r2310G156 : Budget r2310Packed 2310 r2310Den 2496 16 5 := by decide +kernel
private theorem r2310G157 : Budget r2310Packed 2310 r2310Den 2512 16 4 := by decide +kernel
private theorem r2310G158 : Budget r2310Packed 2310 r2310Den 2528 16 5 := by decide +kernel
private theorem r2310G159 : Budget r2310Packed 2310 r2310Den 2544 16 5 := by decide +kernel
private theorem r2310G160 : Budget r2310Packed 2310 r2310Den 2560 16 7 := by decide +kernel
private theorem r2310G161 : Budget r2310Packed 2310 r2310Den 2576 16 8 := by decide +kernel
private theorem r2310G162 : Budget r2310Packed 2310 r2310Den 2592 16 16 := by decide +kernel
private theorem r2310G163 : Budget r2310Packed 2310 r2310Den 2608 16 14 := by decide +kernel
private theorem r2310G164 : Budget r2310Packed 2310 r2310Den 2624 16 34 := by decide +kernel
private theorem r2310G165 : Budget r2310Packed 2310 r2310Den 2640 16 24 := by decide +kernel
private theorem r2310G166 : Budget r2310Packed 2310 r2310Den 2656 16 35 := by decide +kernel
private theorem r2310G167 : Budget r2310Packed 2310 r2310Den 2672 16 17 := by decide +kernel
private theorem r2310G168 : Budget r2310Packed 2310 r2310Den 2688 16 1 := by decide +kernel
private theorem r2310G169 : Budget r2310Packed 2310 r2310Den 2704 4 0 := by decide +kernel
private theorem r2310S2304N32 : Budget r2310Packed 2310 r2310Den 2304 32 102 := @join r2310Packed 2310 r2310Den 2304 16 16 69 33 r2310G144 r2310G145
private theorem r2310S2336N32 : Budget r2310Packed 2310 r2310Den 2336 32 23 := @join r2310Packed 2310 r2310Den 2336 16 16 13 10 r2310G146 r2310G147
private theorem r2310S2368N32 : Budget r2310Packed 2310 r2310Den 2368 32 23 := @join r2310Packed 2310 r2310Den 2368 16 16 15 8 r2310G148 r2310G149
private theorem r2310S2400N32 : Budget r2310Packed 2310 r2310Den 2400 32 9 := @join r2310Packed 2310 r2310Den 2400 16 16 4 5 r2310G150 r2310G151
private theorem r2310S2432N32 : Budget r2310Packed 2310 r2310Den 2432 32 6 := @join r2310Packed 2310 r2310Den 2432 16 16 3 3 r2310G152 r2310G153
private theorem r2310S2464N32 : Budget r2310Packed 2310 r2310Den 2464 32 7 := @join r2310Packed 2310 r2310Den 2464 16 16 4 3 r2310G154 r2310G155
private theorem r2310S2496N32 : Budget r2310Packed 2310 r2310Den 2496 32 9 := @join r2310Packed 2310 r2310Den 2496 16 16 5 4 r2310G156 r2310G157
private theorem r2310S2528N32 : Budget r2310Packed 2310 r2310Den 2528 32 10 := @join r2310Packed 2310 r2310Den 2528 16 16 5 5 r2310G158 r2310G159
private theorem r2310S2560N32 : Budget r2310Packed 2310 r2310Den 2560 32 15 := @join r2310Packed 2310 r2310Den 2560 16 16 7 8 r2310G160 r2310G161
private theorem r2310S2592N32 : Budget r2310Packed 2310 r2310Den 2592 32 30 := @join r2310Packed 2310 r2310Den 2592 16 16 16 14 r2310G162 r2310G163
private theorem r2310S2624N32 : Budget r2310Packed 2310 r2310Den 2624 32 58 := @join r2310Packed 2310 r2310Den 2624 16 16 34 24 r2310G164 r2310G165
private theorem r2310S2656N32 : Budget r2310Packed 2310 r2310Den 2656 32 52 := @join r2310Packed 2310 r2310Den 2656 16 16 35 17 r2310G166 r2310G167
private theorem r2310S2688N20 : Budget r2310Packed 2310 r2310Den 2688 20 1 := @join r2310Packed 2310 r2310Den 2688 16 4 1 0 r2310G168 r2310G169
private theorem r2310S2304N64 : Budget r2310Packed 2310 r2310Den 2304 64 125 := @join r2310Packed 2310 r2310Den 2304 32 32 102 23 r2310S2304N32 r2310S2336N32
private theorem r2310S2368N64 : Budget r2310Packed 2310 r2310Den 2368 64 32 := @join r2310Packed 2310 r2310Den 2368 32 32 23 9 r2310S2368N32 r2310S2400N32
private theorem r2310S2432N64 : Budget r2310Packed 2310 r2310Den 2432 64 13 := @join r2310Packed 2310 r2310Den 2432 32 32 6 7 r2310S2432N32 r2310S2464N32
private theorem r2310S2496N64 : Budget r2310Packed 2310 r2310Den 2496 64 19 := @join r2310Packed 2310 r2310Den 2496 32 32 9 10 r2310S2496N32 r2310S2528N32
private theorem r2310S2560N64 : Budget r2310Packed 2310 r2310Den 2560 64 45 := @join r2310Packed 2310 r2310Den 2560 32 32 15 30 r2310S2560N32 r2310S2592N32
private theorem r2310S2624N64 : Budget r2310Packed 2310 r2310Den 2624 64 110 := @join r2310Packed 2310 r2310Den 2624 32 32 58 52 r2310S2624N32 r2310S2656N32
private theorem r2310S2304N128 : Budget r2310Packed 2310 r2310Den 2304 128 157 := @join r2310Packed 2310 r2310Den 2304 64 64 125 32 r2310S2304N64 r2310S2368N64
private theorem r2310S2432N128 : Budget r2310Packed 2310 r2310Den 2432 128 32 := @join r2310Packed 2310 r2310Den 2432 64 64 13 19 r2310S2432N64 r2310S2496N64
private theorem r2310S2560N128 : Budget r2310Packed 2310 r2310Den 2560 128 155 := @join r2310Packed 2310 r2310Den 2560 64 64 45 110 r2310S2560N64 r2310S2624N64
private theorem r2310S2304N256 : Budget r2310Packed 2310 r2310Den 2304 256 189 := @join r2310Packed 2310 r2310Den 2304 128 128 157 32 r2310S2304N128 r2310S2432N128
private theorem r2310S2560N148 : Budget r2310Packed 2310 r2310Den 2560 148 156 := @join r2310Packed 2310 r2310Den 2560 128 20 155 1 r2310S2560N128 r2310S2688N20
private theorem r2310S2304N404 : Budget r2310Packed 2310 r2310Den 2304 404 345 := @join r2310Packed 2310 r2310Den 2304 256 148 189 156 r2310S2304N256 r2310S2560N148
theorem r2310Part3 : Budget r2310Packed 2310 r2310Den 2304 404 345 := r2310S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
