import Round2uBatch2331Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2331G144 : Budget r2331Packed 2331 r2331Den 2304 16 12 := by decide +kernel
private theorem r2331G145 : Budget r2331Packed 2331 r2331Den 2320 16 29 := by decide +kernel
private theorem r2331G146 : Budget r2331Packed 2331 r2331Den 2336 16 18 := by decide +kernel
private theorem r2331G147 : Budget r2331Packed 2331 r2331Den 2352 16 7 := by decide +kernel
private theorem r2331G148 : Budget r2331Packed 2331 r2331Den 2368 16 5 := by decide +kernel
private theorem r2331G149 : Budget r2331Packed 2331 r2331Den 2384 16 3 := by decide +kernel
private theorem r2331G150 : Budget r2331Packed 2331 r2331Den 2400 16 4 := by decide +kernel
private theorem r2331G151 : Budget r2331Packed 2331 r2331Den 2416 16 3 := by decide +kernel
private theorem r2331G152 : Budget r2331Packed 2331 r2331Den 2432 16 2 := by decide +kernel
private theorem r2331G153 : Budget r2331Packed 2331 r2331Den 2448 16 2 := by decide +kernel
private theorem r2331G154 : Budget r2331Packed 2331 r2331Den 2464 16 2 := by decide +kernel
private theorem r2331G155 : Budget r2331Packed 2331 r2331Den 2480 16 2 := by decide +kernel
private theorem r2331G156 : Budget r2331Packed 2331 r2331Den 2496 16 2 := by decide +kernel
private theorem r2331G157 : Budget r2331Packed 2331 r2331Den 2512 16 4 := by decide +kernel
private theorem r2331G158 : Budget r2331Packed 2331 r2331Den 2528 16 2 := by decide +kernel
private theorem r2331G159 : Budget r2331Packed 2331 r2331Den 2544 16 5 := by decide +kernel
private theorem r2331G160 : Budget r2331Packed 2331 r2331Den 2560 16 8 := by decide +kernel
private theorem r2331G161 : Budget r2331Packed 2331 r2331Den 2576 16 4 := by decide +kernel
private theorem r2331G162 : Budget r2331Packed 2331 r2331Den 2592 16 7 := by decide +kernel
private theorem r2331G163 : Budget r2331Packed 2331 r2331Den 2608 16 10 := by decide +kernel
private theorem r2331G164 : Budget r2331Packed 2331 r2331Den 2624 16 7 := by decide +kernel
private theorem r2331G165 : Budget r2331Packed 2331 r2331Den 2640 16 13 := by decide +kernel
private theorem r2331G166 : Budget r2331Packed 2331 r2331Den 2656 16 17 := by decide +kernel
private theorem r2331G167 : Budget r2331Packed 2331 r2331Den 2672 16 17 := by decide +kernel
private theorem r2331G168 : Budget r2331Packed 2331 r2331Den 2688 16 1 := by decide +kernel
private theorem r2331G169 : Budget r2331Packed 2331 r2331Den 2704 4 0 := by decide +kernel
private theorem r2331S2304N32 : Budget r2331Packed 2331 r2331Den 2304 32 41 := @join r2331Packed 2331 r2331Den 2304 16 16 12 29 r2331G144 r2331G145
private theorem r2331S2336N32 : Budget r2331Packed 2331 r2331Den 2336 32 25 := @join r2331Packed 2331 r2331Den 2336 16 16 18 7 r2331G146 r2331G147
private theorem r2331S2368N32 : Budget r2331Packed 2331 r2331Den 2368 32 8 := @join r2331Packed 2331 r2331Den 2368 16 16 5 3 r2331G148 r2331G149
private theorem r2331S2400N32 : Budget r2331Packed 2331 r2331Den 2400 32 7 := @join r2331Packed 2331 r2331Den 2400 16 16 4 3 r2331G150 r2331G151
private theorem r2331S2432N32 : Budget r2331Packed 2331 r2331Den 2432 32 4 := @join r2331Packed 2331 r2331Den 2432 16 16 2 2 r2331G152 r2331G153
private theorem r2331S2464N32 : Budget r2331Packed 2331 r2331Den 2464 32 4 := @join r2331Packed 2331 r2331Den 2464 16 16 2 2 r2331G154 r2331G155
private theorem r2331S2496N32 : Budget r2331Packed 2331 r2331Den 2496 32 6 := @join r2331Packed 2331 r2331Den 2496 16 16 2 4 r2331G156 r2331G157
private theorem r2331S2528N32 : Budget r2331Packed 2331 r2331Den 2528 32 7 := @join r2331Packed 2331 r2331Den 2528 16 16 2 5 r2331G158 r2331G159
private theorem r2331S2560N32 : Budget r2331Packed 2331 r2331Den 2560 32 12 := @join r2331Packed 2331 r2331Den 2560 16 16 8 4 r2331G160 r2331G161
private theorem r2331S2592N32 : Budget r2331Packed 2331 r2331Den 2592 32 17 := @join r2331Packed 2331 r2331Den 2592 16 16 7 10 r2331G162 r2331G163
private theorem r2331S2624N32 : Budget r2331Packed 2331 r2331Den 2624 32 20 := @join r2331Packed 2331 r2331Den 2624 16 16 7 13 r2331G164 r2331G165
private theorem r2331S2656N32 : Budget r2331Packed 2331 r2331Den 2656 32 34 := @join r2331Packed 2331 r2331Den 2656 16 16 17 17 r2331G166 r2331G167
private theorem r2331S2688N20 : Budget r2331Packed 2331 r2331Den 2688 20 1 := @join r2331Packed 2331 r2331Den 2688 16 4 1 0 r2331G168 r2331G169
private theorem r2331S2304N64 : Budget r2331Packed 2331 r2331Den 2304 64 66 := @join r2331Packed 2331 r2331Den 2304 32 32 41 25 r2331S2304N32 r2331S2336N32
private theorem r2331S2368N64 : Budget r2331Packed 2331 r2331Den 2368 64 15 := @join r2331Packed 2331 r2331Den 2368 32 32 8 7 r2331S2368N32 r2331S2400N32
private theorem r2331S2432N64 : Budget r2331Packed 2331 r2331Den 2432 64 8 := @join r2331Packed 2331 r2331Den 2432 32 32 4 4 r2331S2432N32 r2331S2464N32
private theorem r2331S2496N64 : Budget r2331Packed 2331 r2331Den 2496 64 13 := @join r2331Packed 2331 r2331Den 2496 32 32 6 7 r2331S2496N32 r2331S2528N32
private theorem r2331S2560N64 : Budget r2331Packed 2331 r2331Den 2560 64 29 := @join r2331Packed 2331 r2331Den 2560 32 32 12 17 r2331S2560N32 r2331S2592N32
private theorem r2331S2624N64 : Budget r2331Packed 2331 r2331Den 2624 64 54 := @join r2331Packed 2331 r2331Den 2624 32 32 20 34 r2331S2624N32 r2331S2656N32
private theorem r2331S2304N128 : Budget r2331Packed 2331 r2331Den 2304 128 81 := @join r2331Packed 2331 r2331Den 2304 64 64 66 15 r2331S2304N64 r2331S2368N64
private theorem r2331S2432N128 : Budget r2331Packed 2331 r2331Den 2432 128 21 := @join r2331Packed 2331 r2331Den 2432 64 64 8 13 r2331S2432N64 r2331S2496N64
private theorem r2331S2560N128 : Budget r2331Packed 2331 r2331Den 2560 128 83 := @join r2331Packed 2331 r2331Den 2560 64 64 29 54 r2331S2560N64 r2331S2624N64
private theorem r2331S2304N256 : Budget r2331Packed 2331 r2331Den 2304 256 102 := @join r2331Packed 2331 r2331Den 2304 128 128 81 21 r2331S2304N128 r2331S2432N128
private theorem r2331S2560N148 : Budget r2331Packed 2331 r2331Den 2560 148 84 := @join r2331Packed 2331 r2331Den 2560 128 20 83 1 r2331S2560N128 r2331S2688N20
private theorem r2331S2304N404 : Budget r2331Packed 2331 r2331Den 2304 404 186 := @join r2331Packed 2331 r2331Den 2304 256 148 102 84 r2331S2304N256 r2331S2560N148
theorem r2331Part3 : Budget r2331Packed 2331 r2331Den 2304 404 186 := r2331S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
