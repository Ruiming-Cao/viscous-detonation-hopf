import Round2uBatch2679Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2679G144 : Budget r2679Packed 2679 r2679Den 2304 16 1 := by decide +kernel
private theorem r2679G145 : Budget r2679Packed 2679 r2679Den 2320 16 1 := by decide +kernel
private theorem r2679G146 : Budget r2679Packed 2679 r2679Den 2336 16 1 := by decide +kernel
private theorem r2679G147 : Budget r2679Packed 2679 r2679Den 2352 16 1 := by decide +kernel
private theorem r2679G148 : Budget r2679Packed 2679 r2679Den 2368 16 1 := by decide +kernel
private theorem r2679G149 : Budget r2679Packed 2679 r2679Den 2384 16 28 := by decide +kernel
private theorem r2679G150 : Budget r2679Packed 2679 r2679Den 2400 16 13 := by decide +kernel
private theorem r2679G151 : Budget r2679Packed 2679 r2679Den 2416 16 11 := by decide +kernel
private theorem r2679G152 : Budget r2679Packed 2679 r2679Den 2432 16 12 := by decide +kernel
private theorem r2679G153 : Budget r2679Packed 2679 r2679Den 2448 16 11 := by decide +kernel
private theorem r2679G154 : Budget r2679Packed 2679 r2679Den 2464 16 9 := by decide +kernel
private theorem r2679G155 : Budget r2679Packed 2679 r2679Den 2480 16 8 := by decide +kernel
private theorem r2679G156 : Budget r2679Packed 2679 r2679Den 2496 16 7 := by decide +kernel
private theorem r2679G157 : Budget r2679Packed 2679 r2679Den 2512 16 10 := by decide +kernel
private theorem r2679G158 : Budget r2679Packed 2679 r2679Den 2528 16 7 := by decide +kernel
private theorem r2679G159 : Budget r2679Packed 2679 r2679Den 2544 16 15 := by decide +kernel
private theorem r2679G160 : Budget r2679Packed 2679 r2679Den 2560 16 21 := by decide +kernel
private theorem r2679G161 : Budget r2679Packed 2679 r2679Den 2576 16 24 := by decide +kernel
private theorem r2679G162 : Budget r2679Packed 2679 r2679Den 2592 16 29 := by decide +kernel
private theorem r2679G163 : Budget r2679Packed 2679 r2679Den 2608 16 71 := by decide +kernel
private theorem r2679G164 : Budget r2679Packed 2679 r2679Den 2624 16 137 := by decide +kernel
private theorem r2679G165 : Budget r2679Packed 2679 r2679Den 2640 16 187 := by decide +kernel
private theorem r2679G166 : Budget r2679Packed 2679 r2679Den 2656 16 366 := by decide +kernel
private theorem r2679G167 : Budget r2679Packed 2679 r2679Den 2672 16 120 := by decide +kernel
private theorem r2679G168 : Budget r2679Packed 2679 r2679Den 2688 16 3 := by decide +kernel
private theorem r2679G169 : Budget r2679Packed 2679 r2679Den 2704 4 0 := by decide +kernel
private theorem r2679S2304N32 : Budget r2679Packed 2679 r2679Den 2304 32 2 := @join r2679Packed 2679 r2679Den 2304 16 16 1 1 r2679G144 r2679G145
private theorem r2679S2336N32 : Budget r2679Packed 2679 r2679Den 2336 32 2 := @join r2679Packed 2679 r2679Den 2336 16 16 1 1 r2679G146 r2679G147
private theorem r2679S2368N32 : Budget r2679Packed 2679 r2679Den 2368 32 29 := @join r2679Packed 2679 r2679Den 2368 16 16 1 28 r2679G148 r2679G149
private theorem r2679S2400N32 : Budget r2679Packed 2679 r2679Den 2400 32 24 := @join r2679Packed 2679 r2679Den 2400 16 16 13 11 r2679G150 r2679G151
private theorem r2679S2432N32 : Budget r2679Packed 2679 r2679Den 2432 32 23 := @join r2679Packed 2679 r2679Den 2432 16 16 12 11 r2679G152 r2679G153
private theorem r2679S2464N32 : Budget r2679Packed 2679 r2679Den 2464 32 17 := @join r2679Packed 2679 r2679Den 2464 16 16 9 8 r2679G154 r2679G155
private theorem r2679S2496N32 : Budget r2679Packed 2679 r2679Den 2496 32 17 := @join r2679Packed 2679 r2679Den 2496 16 16 7 10 r2679G156 r2679G157
private theorem r2679S2528N32 : Budget r2679Packed 2679 r2679Den 2528 32 22 := @join r2679Packed 2679 r2679Den 2528 16 16 7 15 r2679G158 r2679G159
private theorem r2679S2560N32 : Budget r2679Packed 2679 r2679Den 2560 32 45 := @join r2679Packed 2679 r2679Den 2560 16 16 21 24 r2679G160 r2679G161
private theorem r2679S2592N32 : Budget r2679Packed 2679 r2679Den 2592 32 100 := @join r2679Packed 2679 r2679Den 2592 16 16 29 71 r2679G162 r2679G163
private theorem r2679S2624N32 : Budget r2679Packed 2679 r2679Den 2624 32 324 := @join r2679Packed 2679 r2679Den 2624 16 16 137 187 r2679G164 r2679G165
private theorem r2679S2656N32 : Budget r2679Packed 2679 r2679Den 2656 32 486 := @join r2679Packed 2679 r2679Den 2656 16 16 366 120 r2679G166 r2679G167
private theorem r2679S2688N20 : Budget r2679Packed 2679 r2679Den 2688 20 3 := @join r2679Packed 2679 r2679Den 2688 16 4 3 0 r2679G168 r2679G169
private theorem r2679S2304N64 : Budget r2679Packed 2679 r2679Den 2304 64 4 := @join r2679Packed 2679 r2679Den 2304 32 32 2 2 r2679S2304N32 r2679S2336N32
private theorem r2679S2368N64 : Budget r2679Packed 2679 r2679Den 2368 64 53 := @join r2679Packed 2679 r2679Den 2368 32 32 29 24 r2679S2368N32 r2679S2400N32
private theorem r2679S2432N64 : Budget r2679Packed 2679 r2679Den 2432 64 40 := @join r2679Packed 2679 r2679Den 2432 32 32 23 17 r2679S2432N32 r2679S2464N32
private theorem r2679S2496N64 : Budget r2679Packed 2679 r2679Den 2496 64 39 := @join r2679Packed 2679 r2679Den 2496 32 32 17 22 r2679S2496N32 r2679S2528N32
private theorem r2679S2560N64 : Budget r2679Packed 2679 r2679Den 2560 64 145 := @join r2679Packed 2679 r2679Den 2560 32 32 45 100 r2679S2560N32 r2679S2592N32
private theorem r2679S2624N64 : Budget r2679Packed 2679 r2679Den 2624 64 810 := @join r2679Packed 2679 r2679Den 2624 32 32 324 486 r2679S2624N32 r2679S2656N32
private theorem r2679S2304N128 : Budget r2679Packed 2679 r2679Den 2304 128 57 := @join r2679Packed 2679 r2679Den 2304 64 64 4 53 r2679S2304N64 r2679S2368N64
private theorem r2679S2432N128 : Budget r2679Packed 2679 r2679Den 2432 128 79 := @join r2679Packed 2679 r2679Den 2432 64 64 40 39 r2679S2432N64 r2679S2496N64
private theorem r2679S2560N128 : Budget r2679Packed 2679 r2679Den 2560 128 955 := @join r2679Packed 2679 r2679Den 2560 64 64 145 810 r2679S2560N64 r2679S2624N64
private theorem r2679S2304N256 : Budget r2679Packed 2679 r2679Den 2304 256 136 := @join r2679Packed 2679 r2679Den 2304 128 128 57 79 r2679S2304N128 r2679S2432N128
private theorem r2679S2560N148 : Budget r2679Packed 2679 r2679Den 2560 148 958 := @join r2679Packed 2679 r2679Den 2560 128 20 955 3 r2679S2560N128 r2679S2688N20
private theorem r2679S2304N404 : Budget r2679Packed 2679 r2679Den 2304 404 1094 := @join r2679Packed 2679 r2679Den 2304 256 148 136 958 r2679S2304N256 r2679S2560N148
theorem r2679Part3 : Budget r2679Packed 2679 r2679Den 2304 404 1094 := r2679S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
