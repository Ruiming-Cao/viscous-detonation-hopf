import Round2uBatch2621Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2621G144 : Budget r2621Packed 2621 r2621Den 2304 16 1 := by decide +kernel
private theorem r2621G145 : Budget r2621Packed 2621 r2621Den 2320 16 1 := by decide +kernel
private theorem r2621G146 : Budget r2621Packed 2621 r2621Den 2336 16 1 := by decide +kernel
private theorem r2621G147 : Budget r2621Packed 2621 r2621Den 2352 16 1 := by decide +kernel
private theorem r2621G148 : Budget r2621Packed 2621 r2621Den 2368 16 2 := by decide +kernel
private theorem r2621G149 : Budget r2621Packed 2621 r2621Den 2384 16 61 := by decide +kernel
private theorem r2621G150 : Budget r2621Packed 2621 r2621Den 2400 16 27 := by decide +kernel
private theorem r2621G151 : Budget r2621Packed 2621 r2621Den 2416 16 43 := by decide +kernel
private theorem r2621G152 : Budget r2621Packed 2621 r2621Den 2432 16 29 := by decide +kernel
private theorem r2621G153 : Budget r2621Packed 2621 r2621Den 2448 16 20 := by decide +kernel
private theorem r2621G154 : Budget r2621Packed 2621 r2621Den 2464 16 23 := by decide +kernel
private theorem r2621G155 : Budget r2621Packed 2621 r2621Den 2480 16 27 := by decide +kernel
private theorem r2621G156 : Budget r2621Packed 2621 r2621Den 2496 16 28 := by decide +kernel
private theorem r2621G157 : Budget r2621Packed 2621 r2621Den 2512 16 43 := by decide +kernel
private theorem r2621G158 : Budget r2621Packed 2621 r2621Den 2528 16 38 := by decide +kernel
private theorem r2621G159 : Budget r2621Packed 2621 r2621Den 2544 16 68 := by decide +kernel
private theorem r2621G160 : Budget r2621Packed 2621 r2621Den 2560 16 43 := by decide +kernel
private theorem r2621G161 : Budget r2621Packed 2621 r2621Den 2576 16 115 := by decide +kernel
private theorem r2621G162 : Budget r2621Packed 2621 r2621Den 2592 16 94 := by decide +kernel
private theorem r2621G163 : Budget r2621Packed 2621 r2621Den 2608 16 174 := by decide +kernel
private theorem r2621G164 : Budget r2621Packed 2621 r2621Den 2624 16 136 := by decide +kernel
private theorem r2621G165 : Budget r2621Packed 2621 r2621Den 2640 16 170 := by decide +kernel
private theorem r2621G166 : Budget r2621Packed 2621 r2621Den 2656 16 317 := by decide +kernel
private theorem r2621G167 : Budget r2621Packed 2621 r2621Den 2672 16 128 := by decide +kernel
private theorem r2621G168 : Budget r2621Packed 2621 r2621Den 2688 16 5 := by decide +kernel
private theorem r2621G169 : Budget r2621Packed 2621 r2621Den 2704 4 0 := by decide +kernel
private theorem r2621S2304N32 : Budget r2621Packed 2621 r2621Den 2304 32 2 := @join r2621Packed 2621 r2621Den 2304 16 16 1 1 r2621G144 r2621G145
private theorem r2621S2336N32 : Budget r2621Packed 2621 r2621Den 2336 32 2 := @join r2621Packed 2621 r2621Den 2336 16 16 1 1 r2621G146 r2621G147
private theorem r2621S2368N32 : Budget r2621Packed 2621 r2621Den 2368 32 63 := @join r2621Packed 2621 r2621Den 2368 16 16 2 61 r2621G148 r2621G149
private theorem r2621S2400N32 : Budget r2621Packed 2621 r2621Den 2400 32 70 := @join r2621Packed 2621 r2621Den 2400 16 16 27 43 r2621G150 r2621G151
private theorem r2621S2432N32 : Budget r2621Packed 2621 r2621Den 2432 32 49 := @join r2621Packed 2621 r2621Den 2432 16 16 29 20 r2621G152 r2621G153
private theorem r2621S2464N32 : Budget r2621Packed 2621 r2621Den 2464 32 50 := @join r2621Packed 2621 r2621Den 2464 16 16 23 27 r2621G154 r2621G155
private theorem r2621S2496N32 : Budget r2621Packed 2621 r2621Den 2496 32 71 := @join r2621Packed 2621 r2621Den 2496 16 16 28 43 r2621G156 r2621G157
private theorem r2621S2528N32 : Budget r2621Packed 2621 r2621Den 2528 32 106 := @join r2621Packed 2621 r2621Den 2528 16 16 38 68 r2621G158 r2621G159
private theorem r2621S2560N32 : Budget r2621Packed 2621 r2621Den 2560 32 158 := @join r2621Packed 2621 r2621Den 2560 16 16 43 115 r2621G160 r2621G161
private theorem r2621S2592N32 : Budget r2621Packed 2621 r2621Den 2592 32 268 := @join r2621Packed 2621 r2621Den 2592 16 16 94 174 r2621G162 r2621G163
private theorem r2621S2624N32 : Budget r2621Packed 2621 r2621Den 2624 32 306 := @join r2621Packed 2621 r2621Den 2624 16 16 136 170 r2621G164 r2621G165
private theorem r2621S2656N32 : Budget r2621Packed 2621 r2621Den 2656 32 445 := @join r2621Packed 2621 r2621Den 2656 16 16 317 128 r2621G166 r2621G167
private theorem r2621S2688N20 : Budget r2621Packed 2621 r2621Den 2688 20 5 := @join r2621Packed 2621 r2621Den 2688 16 4 5 0 r2621G168 r2621G169
private theorem r2621S2304N64 : Budget r2621Packed 2621 r2621Den 2304 64 4 := @join r2621Packed 2621 r2621Den 2304 32 32 2 2 r2621S2304N32 r2621S2336N32
private theorem r2621S2368N64 : Budget r2621Packed 2621 r2621Den 2368 64 133 := @join r2621Packed 2621 r2621Den 2368 32 32 63 70 r2621S2368N32 r2621S2400N32
private theorem r2621S2432N64 : Budget r2621Packed 2621 r2621Den 2432 64 99 := @join r2621Packed 2621 r2621Den 2432 32 32 49 50 r2621S2432N32 r2621S2464N32
private theorem r2621S2496N64 : Budget r2621Packed 2621 r2621Den 2496 64 177 := @join r2621Packed 2621 r2621Den 2496 32 32 71 106 r2621S2496N32 r2621S2528N32
private theorem r2621S2560N64 : Budget r2621Packed 2621 r2621Den 2560 64 426 := @join r2621Packed 2621 r2621Den 2560 32 32 158 268 r2621S2560N32 r2621S2592N32
private theorem r2621S2624N64 : Budget r2621Packed 2621 r2621Den 2624 64 751 := @join r2621Packed 2621 r2621Den 2624 32 32 306 445 r2621S2624N32 r2621S2656N32
private theorem r2621S2304N128 : Budget r2621Packed 2621 r2621Den 2304 128 137 := @join r2621Packed 2621 r2621Den 2304 64 64 4 133 r2621S2304N64 r2621S2368N64
private theorem r2621S2432N128 : Budget r2621Packed 2621 r2621Den 2432 128 276 := @join r2621Packed 2621 r2621Den 2432 64 64 99 177 r2621S2432N64 r2621S2496N64
private theorem r2621S2560N128 : Budget r2621Packed 2621 r2621Den 2560 128 1177 := @join r2621Packed 2621 r2621Den 2560 64 64 426 751 r2621S2560N64 r2621S2624N64
private theorem r2621S2304N256 : Budget r2621Packed 2621 r2621Den 2304 256 413 := @join r2621Packed 2621 r2621Den 2304 128 128 137 276 r2621S2304N128 r2621S2432N128
private theorem r2621S2560N148 : Budget r2621Packed 2621 r2621Den 2560 148 1182 := @join r2621Packed 2621 r2621Den 2560 128 20 1177 5 r2621S2560N128 r2621S2688N20
private theorem r2621S2304N404 : Budget r2621Packed 2621 r2621Den 2304 404 1595 := @join r2621Packed 2621 r2621Den 2304 256 148 413 1182 r2621S2304N256 r2621S2560N148
theorem r2621Part3 : Budget r2621Packed 2621 r2621Den 2304 404 1595 := r2621S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
