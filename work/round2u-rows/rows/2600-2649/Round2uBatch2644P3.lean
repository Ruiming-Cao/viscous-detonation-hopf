import Round2uBatch2644Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2644G144 : Budget r2644Packed 2644 r2644Den 2304 16 1 := by decide +kernel
private theorem r2644G145 : Budget r2644Packed 2644 r2644Den 2320 16 1 := by decide +kernel
private theorem r2644G146 : Budget r2644Packed 2644 r2644Den 2336 16 1 := by decide +kernel
private theorem r2644G147 : Budget r2644Packed 2644 r2644Den 2352 16 1 := by decide +kernel
private theorem r2644G148 : Budget r2644Packed 2644 r2644Den 2368 16 1 := by decide +kernel
private theorem r2644G149 : Budget r2644Packed 2644 r2644Den 2384 16 12 := by decide +kernel
private theorem r2644G150 : Budget r2644Packed 2644 r2644Den 2400 16 10 := by decide +kernel
private theorem r2644G151 : Budget r2644Packed 2644 r2644Den 2416 16 6 := by decide +kernel
private theorem r2644G152 : Budget r2644Packed 2644 r2644Den 2432 16 8 := by decide +kernel
private theorem r2644G153 : Budget r2644Packed 2644 r2644Den 2448 16 8 := by decide +kernel
private theorem r2644G154 : Budget r2644Packed 2644 r2644Den 2464 16 9 := by decide +kernel
private theorem r2644G155 : Budget r2644Packed 2644 r2644Den 2480 16 5 := by decide +kernel
private theorem r2644G156 : Budget r2644Packed 2644 r2644Den 2496 16 7 := by decide +kernel
private theorem r2644G157 : Budget r2644Packed 2644 r2644Den 2512 16 12 := by decide +kernel
private theorem r2644G158 : Budget r2644Packed 2644 r2644Den 2528 16 13 := by decide +kernel
private theorem r2644G159 : Budget r2644Packed 2644 r2644Den 2544 16 9 := by decide +kernel
private theorem r2644G160 : Budget r2644Packed 2644 r2644Den 2560 16 13 := by decide +kernel
private theorem r2644G161 : Budget r2644Packed 2644 r2644Den 2576 16 17 := by decide +kernel
private theorem r2644G162 : Budget r2644Packed 2644 r2644Den 2592 16 21 := by decide +kernel
private theorem r2644G163 : Budget r2644Packed 2644 r2644Den 2608 16 31 := by decide +kernel
private theorem r2644G164 : Budget r2644Packed 2644 r2644Den 2624 16 41 := by decide +kernel
private theorem r2644G165 : Budget r2644Packed 2644 r2644Den 2640 16 35 := by decide +kernel
private theorem r2644G166 : Budget r2644Packed 2644 r2644Den 2656 16 44 := by decide +kernel
private theorem r2644G167 : Budget r2644Packed 2644 r2644Den 2672 16 50 := by decide +kernel
private theorem r2644G168 : Budget r2644Packed 2644 r2644Den 2688 16 1 := by decide +kernel
private theorem r2644G169 : Budget r2644Packed 2644 r2644Den 2704 4 0 := by decide +kernel
private theorem r2644S2304N32 : Budget r2644Packed 2644 r2644Den 2304 32 2 := @join r2644Packed 2644 r2644Den 2304 16 16 1 1 r2644G144 r2644G145
private theorem r2644S2336N32 : Budget r2644Packed 2644 r2644Den 2336 32 2 := @join r2644Packed 2644 r2644Den 2336 16 16 1 1 r2644G146 r2644G147
private theorem r2644S2368N32 : Budget r2644Packed 2644 r2644Den 2368 32 13 := @join r2644Packed 2644 r2644Den 2368 16 16 1 12 r2644G148 r2644G149
private theorem r2644S2400N32 : Budget r2644Packed 2644 r2644Den 2400 32 16 := @join r2644Packed 2644 r2644Den 2400 16 16 10 6 r2644G150 r2644G151
private theorem r2644S2432N32 : Budget r2644Packed 2644 r2644Den 2432 32 16 := @join r2644Packed 2644 r2644Den 2432 16 16 8 8 r2644G152 r2644G153
private theorem r2644S2464N32 : Budget r2644Packed 2644 r2644Den 2464 32 14 := @join r2644Packed 2644 r2644Den 2464 16 16 9 5 r2644G154 r2644G155
private theorem r2644S2496N32 : Budget r2644Packed 2644 r2644Den 2496 32 19 := @join r2644Packed 2644 r2644Den 2496 16 16 7 12 r2644G156 r2644G157
private theorem r2644S2528N32 : Budget r2644Packed 2644 r2644Den 2528 32 22 := @join r2644Packed 2644 r2644Den 2528 16 16 13 9 r2644G158 r2644G159
private theorem r2644S2560N32 : Budget r2644Packed 2644 r2644Den 2560 32 30 := @join r2644Packed 2644 r2644Den 2560 16 16 13 17 r2644G160 r2644G161
private theorem r2644S2592N32 : Budget r2644Packed 2644 r2644Den 2592 32 52 := @join r2644Packed 2644 r2644Den 2592 16 16 21 31 r2644G162 r2644G163
private theorem r2644S2624N32 : Budget r2644Packed 2644 r2644Den 2624 32 76 := @join r2644Packed 2644 r2644Den 2624 16 16 41 35 r2644G164 r2644G165
private theorem r2644S2656N32 : Budget r2644Packed 2644 r2644Den 2656 32 94 := @join r2644Packed 2644 r2644Den 2656 16 16 44 50 r2644G166 r2644G167
private theorem r2644S2688N20 : Budget r2644Packed 2644 r2644Den 2688 20 1 := @join r2644Packed 2644 r2644Den 2688 16 4 1 0 r2644G168 r2644G169
private theorem r2644S2304N64 : Budget r2644Packed 2644 r2644Den 2304 64 4 := @join r2644Packed 2644 r2644Den 2304 32 32 2 2 r2644S2304N32 r2644S2336N32
private theorem r2644S2368N64 : Budget r2644Packed 2644 r2644Den 2368 64 29 := @join r2644Packed 2644 r2644Den 2368 32 32 13 16 r2644S2368N32 r2644S2400N32
private theorem r2644S2432N64 : Budget r2644Packed 2644 r2644Den 2432 64 30 := @join r2644Packed 2644 r2644Den 2432 32 32 16 14 r2644S2432N32 r2644S2464N32
private theorem r2644S2496N64 : Budget r2644Packed 2644 r2644Den 2496 64 41 := @join r2644Packed 2644 r2644Den 2496 32 32 19 22 r2644S2496N32 r2644S2528N32
private theorem r2644S2560N64 : Budget r2644Packed 2644 r2644Den 2560 64 82 := @join r2644Packed 2644 r2644Den 2560 32 32 30 52 r2644S2560N32 r2644S2592N32
private theorem r2644S2624N64 : Budget r2644Packed 2644 r2644Den 2624 64 170 := @join r2644Packed 2644 r2644Den 2624 32 32 76 94 r2644S2624N32 r2644S2656N32
private theorem r2644S2304N128 : Budget r2644Packed 2644 r2644Den 2304 128 33 := @join r2644Packed 2644 r2644Den 2304 64 64 4 29 r2644S2304N64 r2644S2368N64
private theorem r2644S2432N128 : Budget r2644Packed 2644 r2644Den 2432 128 71 := @join r2644Packed 2644 r2644Den 2432 64 64 30 41 r2644S2432N64 r2644S2496N64
private theorem r2644S2560N128 : Budget r2644Packed 2644 r2644Den 2560 128 252 := @join r2644Packed 2644 r2644Den 2560 64 64 82 170 r2644S2560N64 r2644S2624N64
private theorem r2644S2304N256 : Budget r2644Packed 2644 r2644Den 2304 256 104 := @join r2644Packed 2644 r2644Den 2304 128 128 33 71 r2644S2304N128 r2644S2432N128
private theorem r2644S2560N148 : Budget r2644Packed 2644 r2644Den 2560 148 253 := @join r2644Packed 2644 r2644Den 2560 128 20 252 1 r2644S2560N128 r2644S2688N20
private theorem r2644S2304N404 : Budget r2644Packed 2644 r2644Den 2304 404 357 := @join r2644Packed 2644 r2644Den 2304 256 148 104 253 r2644S2304N256 r2644S2560N148
theorem r2644Part3 : Budget r2644Packed 2644 r2644Den 2304 404 357 := r2644S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
