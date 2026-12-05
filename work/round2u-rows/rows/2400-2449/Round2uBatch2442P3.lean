import Round2uBatch2442Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2442G144 : Budget r2442Packed 2442 r2442Den 2304 16 1 := by decide +kernel
private theorem r2442G145 : Budget r2442Packed 2442 r2442Den 2320 16 1 := by decide +kernel
private theorem r2442G146 : Budget r2442Packed 2442 r2442Den 2336 16 1 := by decide +kernel
private theorem r2442G147 : Budget r2442Packed 2442 r2442Den 2352 16 1 := by decide +kernel
private theorem r2442G148 : Budget r2442Packed 2442 r2442Den 2368 16 3 := by decide +kernel
private theorem r2442G149 : Budget r2442Packed 2442 r2442Den 2384 16 92 := by decide +kernel
private theorem r2442G150 : Budget r2442Packed 2442 r2442Den 2400 16 94 := by decide +kernel
private theorem r2442G151 : Budget r2442Packed 2442 r2442Den 2416 16 94 := by decide +kernel
private theorem r2442G152 : Budget r2442Packed 2442 r2442Den 2432 16 65 := by decide +kernel
private theorem r2442G153 : Budget r2442Packed 2442 r2442Den 2448 16 61 := by decide +kernel
private theorem r2442G154 : Budget r2442Packed 2442 r2442Den 2464 16 52 := by decide +kernel
private theorem r2442G155 : Budget r2442Packed 2442 r2442Den 2480 16 47 := by decide +kernel
private theorem r2442G156 : Budget r2442Packed 2442 r2442Den 2496 16 28 := by decide +kernel
private theorem r2442G157 : Budget r2442Packed 2442 r2442Den 2512 16 58 := by decide +kernel
private theorem r2442G158 : Budget r2442Packed 2442 r2442Den 2528 16 70 := by decide +kernel
private theorem r2442G159 : Budget r2442Packed 2442 r2442Den 2544 16 94 := by decide +kernel
private theorem r2442G160 : Budget r2442Packed 2442 r2442Den 2560 16 122 := by decide +kernel
private theorem r2442G161 : Budget r2442Packed 2442 r2442Den 2576 16 176 := by decide +kernel
private theorem r2442G162 : Budget r2442Packed 2442 r2442Den 2592 16 306 := by decide +kernel
private theorem r2442G163 : Budget r2442Packed 2442 r2442Den 2608 16 511 := by decide +kernel
private theorem r2442G164 : Budget r2442Packed 2442 r2442Den 2624 16 308 := by decide +kernel
private theorem r2442G165 : Budget r2442Packed 2442 r2442Den 2640 16 515 := by decide +kernel
private theorem r2442G166 : Budget r2442Packed 2442 r2442Den 2656 16 983 := by decide +kernel
private theorem r2442G167 : Budget r2442Packed 2442 r2442Den 2672 16 453 := by decide +kernel
private theorem r2442G168 : Budget r2442Packed 2442 r2442Den 2688 16 14 := by decide +kernel
private theorem r2442G169 : Budget r2442Packed 2442 r2442Den 2704 4 0 := by decide +kernel
private theorem r2442S2304N32 : Budget r2442Packed 2442 r2442Den 2304 32 2 := @join r2442Packed 2442 r2442Den 2304 16 16 1 1 r2442G144 r2442G145
private theorem r2442S2336N32 : Budget r2442Packed 2442 r2442Den 2336 32 2 := @join r2442Packed 2442 r2442Den 2336 16 16 1 1 r2442G146 r2442G147
private theorem r2442S2368N32 : Budget r2442Packed 2442 r2442Den 2368 32 95 := @join r2442Packed 2442 r2442Den 2368 16 16 3 92 r2442G148 r2442G149
private theorem r2442S2400N32 : Budget r2442Packed 2442 r2442Den 2400 32 188 := @join r2442Packed 2442 r2442Den 2400 16 16 94 94 r2442G150 r2442G151
private theorem r2442S2432N32 : Budget r2442Packed 2442 r2442Den 2432 32 126 := @join r2442Packed 2442 r2442Den 2432 16 16 65 61 r2442G152 r2442G153
private theorem r2442S2464N32 : Budget r2442Packed 2442 r2442Den 2464 32 99 := @join r2442Packed 2442 r2442Den 2464 16 16 52 47 r2442G154 r2442G155
private theorem r2442S2496N32 : Budget r2442Packed 2442 r2442Den 2496 32 86 := @join r2442Packed 2442 r2442Den 2496 16 16 28 58 r2442G156 r2442G157
private theorem r2442S2528N32 : Budget r2442Packed 2442 r2442Den 2528 32 164 := @join r2442Packed 2442 r2442Den 2528 16 16 70 94 r2442G158 r2442G159
private theorem r2442S2560N32 : Budget r2442Packed 2442 r2442Den 2560 32 298 := @join r2442Packed 2442 r2442Den 2560 16 16 122 176 r2442G160 r2442G161
private theorem r2442S2592N32 : Budget r2442Packed 2442 r2442Den 2592 32 817 := @join r2442Packed 2442 r2442Den 2592 16 16 306 511 r2442G162 r2442G163
private theorem r2442S2624N32 : Budget r2442Packed 2442 r2442Den 2624 32 823 := @join r2442Packed 2442 r2442Den 2624 16 16 308 515 r2442G164 r2442G165
private theorem r2442S2656N32 : Budget r2442Packed 2442 r2442Den 2656 32 1436 := @join r2442Packed 2442 r2442Den 2656 16 16 983 453 r2442G166 r2442G167
private theorem r2442S2688N20 : Budget r2442Packed 2442 r2442Den 2688 20 14 := @join r2442Packed 2442 r2442Den 2688 16 4 14 0 r2442G168 r2442G169
private theorem r2442S2304N64 : Budget r2442Packed 2442 r2442Den 2304 64 4 := @join r2442Packed 2442 r2442Den 2304 32 32 2 2 r2442S2304N32 r2442S2336N32
private theorem r2442S2368N64 : Budget r2442Packed 2442 r2442Den 2368 64 283 := @join r2442Packed 2442 r2442Den 2368 32 32 95 188 r2442S2368N32 r2442S2400N32
private theorem r2442S2432N64 : Budget r2442Packed 2442 r2442Den 2432 64 225 := @join r2442Packed 2442 r2442Den 2432 32 32 126 99 r2442S2432N32 r2442S2464N32
private theorem r2442S2496N64 : Budget r2442Packed 2442 r2442Den 2496 64 250 := @join r2442Packed 2442 r2442Den 2496 32 32 86 164 r2442S2496N32 r2442S2528N32
private theorem r2442S2560N64 : Budget r2442Packed 2442 r2442Den 2560 64 1115 := @join r2442Packed 2442 r2442Den 2560 32 32 298 817 r2442S2560N32 r2442S2592N32
private theorem r2442S2624N64 : Budget r2442Packed 2442 r2442Den 2624 64 2259 := @join r2442Packed 2442 r2442Den 2624 32 32 823 1436 r2442S2624N32 r2442S2656N32
private theorem r2442S2304N128 : Budget r2442Packed 2442 r2442Den 2304 128 287 := @join r2442Packed 2442 r2442Den 2304 64 64 4 283 r2442S2304N64 r2442S2368N64
private theorem r2442S2432N128 : Budget r2442Packed 2442 r2442Den 2432 128 475 := @join r2442Packed 2442 r2442Den 2432 64 64 225 250 r2442S2432N64 r2442S2496N64
private theorem r2442S2560N128 : Budget r2442Packed 2442 r2442Den 2560 128 3374 := @join r2442Packed 2442 r2442Den 2560 64 64 1115 2259 r2442S2560N64 r2442S2624N64
private theorem r2442S2304N256 : Budget r2442Packed 2442 r2442Den 2304 256 762 := @join r2442Packed 2442 r2442Den 2304 128 128 287 475 r2442S2304N128 r2442S2432N128
private theorem r2442S2560N148 : Budget r2442Packed 2442 r2442Den 2560 148 3388 := @join r2442Packed 2442 r2442Den 2560 128 20 3374 14 r2442S2560N128 r2442S2688N20
private theorem r2442S2304N404 : Budget r2442Packed 2442 r2442Den 2304 404 4150 := @join r2442Packed 2442 r2442Den 2304 256 148 762 3388 r2442S2304N256 r2442S2560N148
theorem r2442Part3 : Budget r2442Packed 2442 r2442Den 2304 404 4150 := r2442S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
