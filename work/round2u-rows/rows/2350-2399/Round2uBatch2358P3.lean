import Round2uBatch2358Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2358G144 : Budget r2358Packed 2358 r2358Den 2304 16 1 := by decide +kernel
private theorem r2358G145 : Budget r2358Packed 2358 r2358Den 2320 16 3 := by decide +kernel
private theorem r2358G146 : Budget r2358Packed 2358 r2358Den 2336 16 16 := by decide +kernel
private theorem r2358G147 : Budget r2358Packed 2358 r2358Den 2352 16 41 := by decide +kernel
private theorem r2358G148 : Budget r2358Packed 2358 r2358Den 2368 16 34 := by decide +kernel
private theorem r2358G149 : Budget r2358Packed 2358 r2358Den 2384 16 14 := by decide +kernel
private theorem r2358G150 : Budget r2358Packed 2358 r2358Den 2400 16 22 := by decide +kernel
private theorem r2358G151 : Budget r2358Packed 2358 r2358Den 2416 16 11 := by decide +kernel
private theorem r2358G152 : Budget r2358Packed 2358 r2358Den 2432 16 21 := by decide +kernel
private theorem r2358G153 : Budget r2358Packed 2358 r2358Den 2448 16 11 := by decide +kernel
private theorem r2358G154 : Budget r2358Packed 2358 r2358Den 2464 16 12 := by decide +kernel
private theorem r2358G155 : Budget r2358Packed 2358 r2358Den 2480 16 9 := by decide +kernel
private theorem r2358G156 : Budget r2358Packed 2358 r2358Den 2496 16 12 := by decide +kernel
private theorem r2358G157 : Budget r2358Packed 2358 r2358Den 2512 16 10 := by decide +kernel
private theorem r2358G158 : Budget r2358Packed 2358 r2358Den 2528 16 10 := by decide +kernel
private theorem r2358G159 : Budget r2358Packed 2358 r2358Den 2544 16 21 := by decide +kernel
private theorem r2358G160 : Budget r2358Packed 2358 r2358Den 2560 16 19 := by decide +kernel
private theorem r2358G161 : Budget r2358Packed 2358 r2358Den 2576 16 55 := by decide +kernel
private theorem r2358G162 : Budget r2358Packed 2358 r2358Den 2592 16 38 := by decide +kernel
private theorem r2358G163 : Budget r2358Packed 2358 r2358Den 2608 16 44 := by decide +kernel
private theorem r2358G164 : Budget r2358Packed 2358 r2358Den 2624 16 33 := by decide +kernel
private theorem r2358G165 : Budget r2358Packed 2358 r2358Den 2640 16 93 := by decide +kernel
private theorem r2358G166 : Budget r2358Packed 2358 r2358Den 2656 16 80 := by decide +kernel
private theorem r2358G167 : Budget r2358Packed 2358 r2358Den 2672 16 82 := by decide +kernel
private theorem r2358G168 : Budget r2358Packed 2358 r2358Den 2688 16 3 := by decide +kernel
private theorem r2358G169 : Budget r2358Packed 2358 r2358Den 2704 4 0 := by decide +kernel
private theorem r2358S2304N32 : Budget r2358Packed 2358 r2358Den 2304 32 4 := @join r2358Packed 2358 r2358Den 2304 16 16 1 3 r2358G144 r2358G145
private theorem r2358S2336N32 : Budget r2358Packed 2358 r2358Den 2336 32 57 := @join r2358Packed 2358 r2358Den 2336 16 16 16 41 r2358G146 r2358G147
private theorem r2358S2368N32 : Budget r2358Packed 2358 r2358Den 2368 32 48 := @join r2358Packed 2358 r2358Den 2368 16 16 34 14 r2358G148 r2358G149
private theorem r2358S2400N32 : Budget r2358Packed 2358 r2358Den 2400 32 33 := @join r2358Packed 2358 r2358Den 2400 16 16 22 11 r2358G150 r2358G151
private theorem r2358S2432N32 : Budget r2358Packed 2358 r2358Den 2432 32 32 := @join r2358Packed 2358 r2358Den 2432 16 16 21 11 r2358G152 r2358G153
private theorem r2358S2464N32 : Budget r2358Packed 2358 r2358Den 2464 32 21 := @join r2358Packed 2358 r2358Den 2464 16 16 12 9 r2358G154 r2358G155
private theorem r2358S2496N32 : Budget r2358Packed 2358 r2358Den 2496 32 22 := @join r2358Packed 2358 r2358Den 2496 16 16 12 10 r2358G156 r2358G157
private theorem r2358S2528N32 : Budget r2358Packed 2358 r2358Den 2528 32 31 := @join r2358Packed 2358 r2358Den 2528 16 16 10 21 r2358G158 r2358G159
private theorem r2358S2560N32 : Budget r2358Packed 2358 r2358Den 2560 32 74 := @join r2358Packed 2358 r2358Den 2560 16 16 19 55 r2358G160 r2358G161
private theorem r2358S2592N32 : Budget r2358Packed 2358 r2358Den 2592 32 82 := @join r2358Packed 2358 r2358Den 2592 16 16 38 44 r2358G162 r2358G163
private theorem r2358S2624N32 : Budget r2358Packed 2358 r2358Den 2624 32 126 := @join r2358Packed 2358 r2358Den 2624 16 16 33 93 r2358G164 r2358G165
private theorem r2358S2656N32 : Budget r2358Packed 2358 r2358Den 2656 32 162 := @join r2358Packed 2358 r2358Den 2656 16 16 80 82 r2358G166 r2358G167
private theorem r2358S2688N20 : Budget r2358Packed 2358 r2358Den 2688 20 3 := @join r2358Packed 2358 r2358Den 2688 16 4 3 0 r2358G168 r2358G169
private theorem r2358S2304N64 : Budget r2358Packed 2358 r2358Den 2304 64 61 := @join r2358Packed 2358 r2358Den 2304 32 32 4 57 r2358S2304N32 r2358S2336N32
private theorem r2358S2368N64 : Budget r2358Packed 2358 r2358Den 2368 64 81 := @join r2358Packed 2358 r2358Den 2368 32 32 48 33 r2358S2368N32 r2358S2400N32
private theorem r2358S2432N64 : Budget r2358Packed 2358 r2358Den 2432 64 53 := @join r2358Packed 2358 r2358Den 2432 32 32 32 21 r2358S2432N32 r2358S2464N32
private theorem r2358S2496N64 : Budget r2358Packed 2358 r2358Den 2496 64 53 := @join r2358Packed 2358 r2358Den 2496 32 32 22 31 r2358S2496N32 r2358S2528N32
private theorem r2358S2560N64 : Budget r2358Packed 2358 r2358Den 2560 64 156 := @join r2358Packed 2358 r2358Den 2560 32 32 74 82 r2358S2560N32 r2358S2592N32
private theorem r2358S2624N64 : Budget r2358Packed 2358 r2358Den 2624 64 288 := @join r2358Packed 2358 r2358Den 2624 32 32 126 162 r2358S2624N32 r2358S2656N32
private theorem r2358S2304N128 : Budget r2358Packed 2358 r2358Den 2304 128 142 := @join r2358Packed 2358 r2358Den 2304 64 64 61 81 r2358S2304N64 r2358S2368N64
private theorem r2358S2432N128 : Budget r2358Packed 2358 r2358Den 2432 128 106 := @join r2358Packed 2358 r2358Den 2432 64 64 53 53 r2358S2432N64 r2358S2496N64
private theorem r2358S2560N128 : Budget r2358Packed 2358 r2358Den 2560 128 444 := @join r2358Packed 2358 r2358Den 2560 64 64 156 288 r2358S2560N64 r2358S2624N64
private theorem r2358S2304N256 : Budget r2358Packed 2358 r2358Den 2304 256 248 := @join r2358Packed 2358 r2358Den 2304 128 128 142 106 r2358S2304N128 r2358S2432N128
private theorem r2358S2560N148 : Budget r2358Packed 2358 r2358Den 2560 148 447 := @join r2358Packed 2358 r2358Den 2560 128 20 444 3 r2358S2560N128 r2358S2688N20
private theorem r2358S2304N404 : Budget r2358Packed 2358 r2358Den 2304 404 695 := @join r2358Packed 2358 r2358Den 2304 256 148 248 447 r2358S2304N256 r2358S2560N148
theorem r2358Part3 : Budget r2358Packed 2358 r2358Den 2304 404 695 := r2358S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
