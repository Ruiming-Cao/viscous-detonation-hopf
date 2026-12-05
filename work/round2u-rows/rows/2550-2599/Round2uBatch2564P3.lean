import Round2uBatch2564Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2564G144 : Budget r2564Packed 2564 r2564Den 2304 16 1 := by decide +kernel
private theorem r2564G145 : Budget r2564Packed 2564 r2564Den 2320 16 1 := by decide +kernel
private theorem r2564G146 : Budget r2564Packed 2564 r2564Den 2336 16 1 := by decide +kernel
private theorem r2564G147 : Budget r2564Packed 2564 r2564Den 2352 16 1 := by decide +kernel
private theorem r2564G148 : Budget r2564Packed 2564 r2564Den 2368 16 1 := by decide +kernel
private theorem r2564G149 : Budget r2564Packed 2564 r2564Den 2384 16 28 := by decide +kernel
private theorem r2564G150 : Budget r2564Packed 2564 r2564Den 2400 16 16 := by decide +kernel
private theorem r2564G151 : Budget r2564Packed 2564 r2564Den 2416 16 22 := by decide +kernel
private theorem r2564G152 : Budget r2564Packed 2564 r2564Den 2432 16 11 := by decide +kernel
private theorem r2564G153 : Budget r2564Packed 2564 r2564Den 2448 16 11 := by decide +kernel
private theorem r2564G154 : Budget r2564Packed 2564 r2564Den 2464 16 13 := by decide +kernel
private theorem r2564G155 : Budget r2564Packed 2564 r2564Den 2480 16 14 := by decide +kernel
private theorem r2564G156 : Budget r2564Packed 2564 r2564Den 2496 16 19 := by decide +kernel
private theorem r2564G157 : Budget r2564Packed 2564 r2564Den 2512 16 14 := by decide +kernel
private theorem r2564G158 : Budget r2564Packed 2564 r2564Den 2528 16 9 := by decide +kernel
private theorem r2564G159 : Budget r2564Packed 2564 r2564Den 2544 16 41 := by decide +kernel
private theorem r2564G160 : Budget r2564Packed 2564 r2564Den 2560 16 39 := by decide +kernel
private theorem r2564G161 : Budget r2564Packed 2564 r2564Den 2576 16 36 := by decide +kernel
private theorem r2564G162 : Budget r2564Packed 2564 r2564Den 2592 16 47 := by decide +kernel
private theorem r2564G163 : Budget r2564Packed 2564 r2564Den 2608 16 58 := by decide +kernel
private theorem r2564G164 : Budget r2564Packed 2564 r2564Den 2624 16 62 := by decide +kernel
private theorem r2564G165 : Budget r2564Packed 2564 r2564Den 2640 16 96 := by decide +kernel
private theorem r2564G166 : Budget r2564Packed 2564 r2564Den 2656 16 101 := by decide +kernel
private theorem r2564G167 : Budget r2564Packed 2564 r2564Den 2672 16 107 := by decide +kernel
private theorem r2564G168 : Budget r2564Packed 2564 r2564Den 2688 16 3 := by decide +kernel
private theorem r2564G169 : Budget r2564Packed 2564 r2564Den 2704 4 0 := by decide +kernel
private theorem r2564S2304N32 : Budget r2564Packed 2564 r2564Den 2304 32 2 := @join r2564Packed 2564 r2564Den 2304 16 16 1 1 r2564G144 r2564G145
private theorem r2564S2336N32 : Budget r2564Packed 2564 r2564Den 2336 32 2 := @join r2564Packed 2564 r2564Den 2336 16 16 1 1 r2564G146 r2564G147
private theorem r2564S2368N32 : Budget r2564Packed 2564 r2564Den 2368 32 29 := @join r2564Packed 2564 r2564Den 2368 16 16 1 28 r2564G148 r2564G149
private theorem r2564S2400N32 : Budget r2564Packed 2564 r2564Den 2400 32 38 := @join r2564Packed 2564 r2564Den 2400 16 16 16 22 r2564G150 r2564G151
private theorem r2564S2432N32 : Budget r2564Packed 2564 r2564Den 2432 32 22 := @join r2564Packed 2564 r2564Den 2432 16 16 11 11 r2564G152 r2564G153
private theorem r2564S2464N32 : Budget r2564Packed 2564 r2564Den 2464 32 27 := @join r2564Packed 2564 r2564Den 2464 16 16 13 14 r2564G154 r2564G155
private theorem r2564S2496N32 : Budget r2564Packed 2564 r2564Den 2496 32 33 := @join r2564Packed 2564 r2564Den 2496 16 16 19 14 r2564G156 r2564G157
private theorem r2564S2528N32 : Budget r2564Packed 2564 r2564Den 2528 32 50 := @join r2564Packed 2564 r2564Den 2528 16 16 9 41 r2564G158 r2564G159
private theorem r2564S2560N32 : Budget r2564Packed 2564 r2564Den 2560 32 75 := @join r2564Packed 2564 r2564Den 2560 16 16 39 36 r2564G160 r2564G161
private theorem r2564S2592N32 : Budget r2564Packed 2564 r2564Den 2592 32 105 := @join r2564Packed 2564 r2564Den 2592 16 16 47 58 r2564G162 r2564G163
private theorem r2564S2624N32 : Budget r2564Packed 2564 r2564Den 2624 32 158 := @join r2564Packed 2564 r2564Den 2624 16 16 62 96 r2564G164 r2564G165
private theorem r2564S2656N32 : Budget r2564Packed 2564 r2564Den 2656 32 208 := @join r2564Packed 2564 r2564Den 2656 16 16 101 107 r2564G166 r2564G167
private theorem r2564S2688N20 : Budget r2564Packed 2564 r2564Den 2688 20 3 := @join r2564Packed 2564 r2564Den 2688 16 4 3 0 r2564G168 r2564G169
private theorem r2564S2304N64 : Budget r2564Packed 2564 r2564Den 2304 64 4 := @join r2564Packed 2564 r2564Den 2304 32 32 2 2 r2564S2304N32 r2564S2336N32
private theorem r2564S2368N64 : Budget r2564Packed 2564 r2564Den 2368 64 67 := @join r2564Packed 2564 r2564Den 2368 32 32 29 38 r2564S2368N32 r2564S2400N32
private theorem r2564S2432N64 : Budget r2564Packed 2564 r2564Den 2432 64 49 := @join r2564Packed 2564 r2564Den 2432 32 32 22 27 r2564S2432N32 r2564S2464N32
private theorem r2564S2496N64 : Budget r2564Packed 2564 r2564Den 2496 64 83 := @join r2564Packed 2564 r2564Den 2496 32 32 33 50 r2564S2496N32 r2564S2528N32
private theorem r2564S2560N64 : Budget r2564Packed 2564 r2564Den 2560 64 180 := @join r2564Packed 2564 r2564Den 2560 32 32 75 105 r2564S2560N32 r2564S2592N32
private theorem r2564S2624N64 : Budget r2564Packed 2564 r2564Den 2624 64 366 := @join r2564Packed 2564 r2564Den 2624 32 32 158 208 r2564S2624N32 r2564S2656N32
private theorem r2564S2304N128 : Budget r2564Packed 2564 r2564Den 2304 128 71 := @join r2564Packed 2564 r2564Den 2304 64 64 4 67 r2564S2304N64 r2564S2368N64
private theorem r2564S2432N128 : Budget r2564Packed 2564 r2564Den 2432 128 132 := @join r2564Packed 2564 r2564Den 2432 64 64 49 83 r2564S2432N64 r2564S2496N64
private theorem r2564S2560N128 : Budget r2564Packed 2564 r2564Den 2560 128 546 := @join r2564Packed 2564 r2564Den 2560 64 64 180 366 r2564S2560N64 r2564S2624N64
private theorem r2564S2304N256 : Budget r2564Packed 2564 r2564Den 2304 256 203 := @join r2564Packed 2564 r2564Den 2304 128 128 71 132 r2564S2304N128 r2564S2432N128
private theorem r2564S2560N148 : Budget r2564Packed 2564 r2564Den 2560 148 549 := @join r2564Packed 2564 r2564Den 2560 128 20 546 3 r2564S2560N128 r2564S2688N20
private theorem r2564S2304N404 : Budget r2564Packed 2564 r2564Den 2304 404 752 := @join r2564Packed 2564 r2564Den 2304 256 148 203 549 r2564S2304N256 r2564S2560N148
theorem r2564Part3 : Budget r2564Packed 2564 r2564Den 2304 404 752 := r2564S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
