import Round2uBatch2371Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2371G144 : Budget r2371Packed 2371 r2371Den 2304 16 1 := by decide +kernel
private theorem r2371G145 : Budget r2371Packed 2371 r2371Den 2320 16 2 := by decide +kernel
private theorem r2371G146 : Budget r2371Packed 2371 r2371Den 2336 16 6 := by decide +kernel
private theorem r2371G147 : Budget r2371Packed 2371 r2371Den 2352 16 49 := by decide +kernel
private theorem r2371G148 : Budget r2371Packed 2371 r2371Den 2368 16 24 := by decide +kernel
private theorem r2371G149 : Budget r2371Packed 2371 r2371Den 2384 16 10 := by decide +kernel
private theorem r2371G150 : Budget r2371Packed 2371 r2371Den 2400 16 9 := by decide +kernel
private theorem r2371G151 : Budget r2371Packed 2371 r2371Den 2416 16 4 := by decide +kernel
private theorem r2371G152 : Budget r2371Packed 2371 r2371Den 2432 16 6 := by decide +kernel
private theorem r2371G153 : Budget r2371Packed 2371 r2371Den 2448 16 7 := by decide +kernel
private theorem r2371G154 : Budget r2371Packed 2371 r2371Den 2464 16 3 := by decide +kernel
private theorem r2371G155 : Budget r2371Packed 2371 r2371Den 2480 16 2 := by decide +kernel
private theorem r2371G156 : Budget r2371Packed 2371 r2371Den 2496 16 4 := by decide +kernel
private theorem r2371G157 : Budget r2371Packed 2371 r2371Den 2512 16 8 := by decide +kernel
private theorem r2371G158 : Budget r2371Packed 2371 r2371Den 2528 16 9 := by decide +kernel
private theorem r2371G159 : Budget r2371Packed 2371 r2371Den 2544 16 11 := by decide +kernel
private theorem r2371G160 : Budget r2371Packed 2371 r2371Den 2560 16 13 := by decide +kernel
private theorem r2371G161 : Budget r2371Packed 2371 r2371Den 2576 16 9 := by decide +kernel
private theorem r2371G162 : Budget r2371Packed 2371 r2371Den 2592 16 15 := by decide +kernel
private theorem r2371G163 : Budget r2371Packed 2371 r2371Den 2608 16 27 := by decide +kernel
private theorem r2371G164 : Budget r2371Packed 2371 r2371Den 2624 16 22 := by decide +kernel
private theorem r2371G165 : Budget r2371Packed 2371 r2371Den 2640 16 21 := by decide +kernel
private theorem r2371G166 : Budget r2371Packed 2371 r2371Den 2656 16 59 := by decide +kernel
private theorem r2371G167 : Budget r2371Packed 2371 r2371Den 2672 16 52 := by decide +kernel
private theorem r2371G168 : Budget r2371Packed 2371 r2371Den 2688 16 1 := by decide +kernel
private theorem r2371G169 : Budget r2371Packed 2371 r2371Den 2704 4 0 := by decide +kernel
private theorem r2371S2304N32 : Budget r2371Packed 2371 r2371Den 2304 32 3 := @join r2371Packed 2371 r2371Den 2304 16 16 1 2 r2371G144 r2371G145
private theorem r2371S2336N32 : Budget r2371Packed 2371 r2371Den 2336 32 55 := @join r2371Packed 2371 r2371Den 2336 16 16 6 49 r2371G146 r2371G147
private theorem r2371S2368N32 : Budget r2371Packed 2371 r2371Den 2368 32 34 := @join r2371Packed 2371 r2371Den 2368 16 16 24 10 r2371G148 r2371G149
private theorem r2371S2400N32 : Budget r2371Packed 2371 r2371Den 2400 32 13 := @join r2371Packed 2371 r2371Den 2400 16 16 9 4 r2371G150 r2371G151
private theorem r2371S2432N32 : Budget r2371Packed 2371 r2371Den 2432 32 13 := @join r2371Packed 2371 r2371Den 2432 16 16 6 7 r2371G152 r2371G153
private theorem r2371S2464N32 : Budget r2371Packed 2371 r2371Den 2464 32 5 := @join r2371Packed 2371 r2371Den 2464 16 16 3 2 r2371G154 r2371G155
private theorem r2371S2496N32 : Budget r2371Packed 2371 r2371Den 2496 32 12 := @join r2371Packed 2371 r2371Den 2496 16 16 4 8 r2371G156 r2371G157
private theorem r2371S2528N32 : Budget r2371Packed 2371 r2371Den 2528 32 20 := @join r2371Packed 2371 r2371Den 2528 16 16 9 11 r2371G158 r2371G159
private theorem r2371S2560N32 : Budget r2371Packed 2371 r2371Den 2560 32 22 := @join r2371Packed 2371 r2371Den 2560 16 16 13 9 r2371G160 r2371G161
private theorem r2371S2592N32 : Budget r2371Packed 2371 r2371Den 2592 32 42 := @join r2371Packed 2371 r2371Den 2592 16 16 15 27 r2371G162 r2371G163
private theorem r2371S2624N32 : Budget r2371Packed 2371 r2371Den 2624 32 43 := @join r2371Packed 2371 r2371Den 2624 16 16 22 21 r2371G164 r2371G165
private theorem r2371S2656N32 : Budget r2371Packed 2371 r2371Den 2656 32 111 := @join r2371Packed 2371 r2371Den 2656 16 16 59 52 r2371G166 r2371G167
private theorem r2371S2688N20 : Budget r2371Packed 2371 r2371Den 2688 20 1 := @join r2371Packed 2371 r2371Den 2688 16 4 1 0 r2371G168 r2371G169
private theorem r2371S2304N64 : Budget r2371Packed 2371 r2371Den 2304 64 58 := @join r2371Packed 2371 r2371Den 2304 32 32 3 55 r2371S2304N32 r2371S2336N32
private theorem r2371S2368N64 : Budget r2371Packed 2371 r2371Den 2368 64 47 := @join r2371Packed 2371 r2371Den 2368 32 32 34 13 r2371S2368N32 r2371S2400N32
private theorem r2371S2432N64 : Budget r2371Packed 2371 r2371Den 2432 64 18 := @join r2371Packed 2371 r2371Den 2432 32 32 13 5 r2371S2432N32 r2371S2464N32
private theorem r2371S2496N64 : Budget r2371Packed 2371 r2371Den 2496 64 32 := @join r2371Packed 2371 r2371Den 2496 32 32 12 20 r2371S2496N32 r2371S2528N32
private theorem r2371S2560N64 : Budget r2371Packed 2371 r2371Den 2560 64 64 := @join r2371Packed 2371 r2371Den 2560 32 32 22 42 r2371S2560N32 r2371S2592N32
private theorem r2371S2624N64 : Budget r2371Packed 2371 r2371Den 2624 64 154 := @join r2371Packed 2371 r2371Den 2624 32 32 43 111 r2371S2624N32 r2371S2656N32
private theorem r2371S2304N128 : Budget r2371Packed 2371 r2371Den 2304 128 105 := @join r2371Packed 2371 r2371Den 2304 64 64 58 47 r2371S2304N64 r2371S2368N64
private theorem r2371S2432N128 : Budget r2371Packed 2371 r2371Den 2432 128 50 := @join r2371Packed 2371 r2371Den 2432 64 64 18 32 r2371S2432N64 r2371S2496N64
private theorem r2371S2560N128 : Budget r2371Packed 2371 r2371Den 2560 128 218 := @join r2371Packed 2371 r2371Den 2560 64 64 64 154 r2371S2560N64 r2371S2624N64
private theorem r2371S2304N256 : Budget r2371Packed 2371 r2371Den 2304 256 155 := @join r2371Packed 2371 r2371Den 2304 128 128 105 50 r2371S2304N128 r2371S2432N128
private theorem r2371S2560N148 : Budget r2371Packed 2371 r2371Den 2560 148 219 := @join r2371Packed 2371 r2371Den 2560 128 20 218 1 r2371S2560N128 r2371S2688N20
private theorem r2371S2304N404 : Budget r2371Packed 2371 r2371Den 2304 404 374 := @join r2371Packed 2371 r2371Den 2304 256 148 155 219 r2371S2304N256 r2371S2560N148
theorem r2371Part3 : Budget r2371Packed 2371 r2371Den 2304 404 374 := r2371S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
