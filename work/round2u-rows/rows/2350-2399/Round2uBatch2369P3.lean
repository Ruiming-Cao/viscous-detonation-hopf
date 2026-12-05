import Round2uBatch2369Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2369G144 : Budget r2369Packed 2369 r2369Den 2304 16 1 := by decide +kernel
private theorem r2369G145 : Budget r2369Packed 2369 r2369Den 2320 16 1 := by decide +kernel
private theorem r2369G146 : Budget r2369Packed 2369 r2369Den 2336 16 1 := by decide +kernel
private theorem r2369G147 : Budget r2369Packed 2369 r2369Den 2352 16 22 := by decide +kernel
private theorem r2369G148 : Budget r2369Packed 2369 r2369Den 2368 16 46 := by decide +kernel
private theorem r2369G149 : Budget r2369Packed 2369 r2369Den 2384 16 19 := by decide +kernel
private theorem r2369G150 : Budget r2369Packed 2369 r2369Den 2400 16 12 := by decide +kernel
private theorem r2369G151 : Budget r2369Packed 2369 r2369Den 2416 16 11 := by decide +kernel
private theorem r2369G152 : Budget r2369Packed 2369 r2369Den 2432 16 9 := by decide +kernel
private theorem r2369G153 : Budget r2369Packed 2369 r2369Den 2448 16 9 := by decide +kernel
private theorem r2369G154 : Budget r2369Packed 2369 r2369Den 2464 16 11 := by decide +kernel
private theorem r2369G155 : Budget r2369Packed 2369 r2369Den 2480 16 4 := by decide +kernel
private theorem r2369G156 : Budget r2369Packed 2369 r2369Den 2496 16 8 := by decide +kernel
private theorem r2369G157 : Budget r2369Packed 2369 r2369Den 2512 16 8 := by decide +kernel
private theorem r2369G158 : Budget r2369Packed 2369 r2369Den 2528 16 9 := by decide +kernel
private theorem r2369G159 : Budget r2369Packed 2369 r2369Den 2544 16 19 := by decide +kernel
private theorem r2369G160 : Budget r2369Packed 2369 r2369Den 2560 16 27 := by decide +kernel
private theorem r2369G161 : Budget r2369Packed 2369 r2369Den 2576 16 18 := by decide +kernel
private theorem r2369G162 : Budget r2369Packed 2369 r2369Den 2592 16 32 := by decide +kernel
private theorem r2369G163 : Budget r2369Packed 2369 r2369Den 2608 16 40 := by decide +kernel
private theorem r2369G164 : Budget r2369Packed 2369 r2369Den 2624 16 33 := by decide +kernel
private theorem r2369G165 : Budget r2369Packed 2369 r2369Den 2640 16 45 := by decide +kernel
private theorem r2369G166 : Budget r2369Packed 2369 r2369Den 2656 16 71 := by decide +kernel
private theorem r2369G167 : Budget r2369Packed 2369 r2369Den 2672 16 83 := by decide +kernel
private theorem r2369G168 : Budget r2369Packed 2369 r2369Den 2688 16 2 := by decide +kernel
private theorem r2369G169 : Budget r2369Packed 2369 r2369Den 2704 4 0 := by decide +kernel
private theorem r2369S2304N32 : Budget r2369Packed 2369 r2369Den 2304 32 2 := @join r2369Packed 2369 r2369Den 2304 16 16 1 1 r2369G144 r2369G145
private theorem r2369S2336N32 : Budget r2369Packed 2369 r2369Den 2336 32 23 := @join r2369Packed 2369 r2369Den 2336 16 16 1 22 r2369G146 r2369G147
private theorem r2369S2368N32 : Budget r2369Packed 2369 r2369Den 2368 32 65 := @join r2369Packed 2369 r2369Den 2368 16 16 46 19 r2369G148 r2369G149
private theorem r2369S2400N32 : Budget r2369Packed 2369 r2369Den 2400 32 23 := @join r2369Packed 2369 r2369Den 2400 16 16 12 11 r2369G150 r2369G151
private theorem r2369S2432N32 : Budget r2369Packed 2369 r2369Den 2432 32 18 := @join r2369Packed 2369 r2369Den 2432 16 16 9 9 r2369G152 r2369G153
private theorem r2369S2464N32 : Budget r2369Packed 2369 r2369Den 2464 32 15 := @join r2369Packed 2369 r2369Den 2464 16 16 11 4 r2369G154 r2369G155
private theorem r2369S2496N32 : Budget r2369Packed 2369 r2369Den 2496 32 16 := @join r2369Packed 2369 r2369Den 2496 16 16 8 8 r2369G156 r2369G157
private theorem r2369S2528N32 : Budget r2369Packed 2369 r2369Den 2528 32 28 := @join r2369Packed 2369 r2369Den 2528 16 16 9 19 r2369G158 r2369G159
private theorem r2369S2560N32 : Budget r2369Packed 2369 r2369Den 2560 32 45 := @join r2369Packed 2369 r2369Den 2560 16 16 27 18 r2369G160 r2369G161
private theorem r2369S2592N32 : Budget r2369Packed 2369 r2369Den 2592 32 72 := @join r2369Packed 2369 r2369Den 2592 16 16 32 40 r2369G162 r2369G163
private theorem r2369S2624N32 : Budget r2369Packed 2369 r2369Den 2624 32 78 := @join r2369Packed 2369 r2369Den 2624 16 16 33 45 r2369G164 r2369G165
private theorem r2369S2656N32 : Budget r2369Packed 2369 r2369Den 2656 32 154 := @join r2369Packed 2369 r2369Den 2656 16 16 71 83 r2369G166 r2369G167
private theorem r2369S2688N20 : Budget r2369Packed 2369 r2369Den 2688 20 2 := @join r2369Packed 2369 r2369Den 2688 16 4 2 0 r2369G168 r2369G169
private theorem r2369S2304N64 : Budget r2369Packed 2369 r2369Den 2304 64 25 := @join r2369Packed 2369 r2369Den 2304 32 32 2 23 r2369S2304N32 r2369S2336N32
private theorem r2369S2368N64 : Budget r2369Packed 2369 r2369Den 2368 64 88 := @join r2369Packed 2369 r2369Den 2368 32 32 65 23 r2369S2368N32 r2369S2400N32
private theorem r2369S2432N64 : Budget r2369Packed 2369 r2369Den 2432 64 33 := @join r2369Packed 2369 r2369Den 2432 32 32 18 15 r2369S2432N32 r2369S2464N32
private theorem r2369S2496N64 : Budget r2369Packed 2369 r2369Den 2496 64 44 := @join r2369Packed 2369 r2369Den 2496 32 32 16 28 r2369S2496N32 r2369S2528N32
private theorem r2369S2560N64 : Budget r2369Packed 2369 r2369Den 2560 64 117 := @join r2369Packed 2369 r2369Den 2560 32 32 45 72 r2369S2560N32 r2369S2592N32
private theorem r2369S2624N64 : Budget r2369Packed 2369 r2369Den 2624 64 232 := @join r2369Packed 2369 r2369Den 2624 32 32 78 154 r2369S2624N32 r2369S2656N32
private theorem r2369S2304N128 : Budget r2369Packed 2369 r2369Den 2304 128 113 := @join r2369Packed 2369 r2369Den 2304 64 64 25 88 r2369S2304N64 r2369S2368N64
private theorem r2369S2432N128 : Budget r2369Packed 2369 r2369Den 2432 128 77 := @join r2369Packed 2369 r2369Den 2432 64 64 33 44 r2369S2432N64 r2369S2496N64
private theorem r2369S2560N128 : Budget r2369Packed 2369 r2369Den 2560 128 349 := @join r2369Packed 2369 r2369Den 2560 64 64 117 232 r2369S2560N64 r2369S2624N64
private theorem r2369S2304N256 : Budget r2369Packed 2369 r2369Den 2304 256 190 := @join r2369Packed 2369 r2369Den 2304 128 128 113 77 r2369S2304N128 r2369S2432N128
private theorem r2369S2560N148 : Budget r2369Packed 2369 r2369Den 2560 148 351 := @join r2369Packed 2369 r2369Den 2560 128 20 349 2 r2369S2560N128 r2369S2688N20
private theorem r2369S2304N404 : Budget r2369Packed 2369 r2369Den 2304 404 541 := @join r2369Packed 2369 r2369Den 2304 256 148 190 351 r2369S2304N256 r2369S2560N148
theorem r2369Part3 : Budget r2369Packed 2369 r2369Den 2304 404 541 := r2369S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
