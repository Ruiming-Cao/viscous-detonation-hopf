import Round2uBatch2434Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2434G144 : Budget r2434Packed 2434 r2434Den 2304 16 1 := by decide +kernel
private theorem r2434G145 : Budget r2434Packed 2434 r2434Den 2320 16 1 := by decide +kernel
private theorem r2434G146 : Budget r2434Packed 2434 r2434Den 2336 16 1 := by decide +kernel
private theorem r2434G147 : Budget r2434Packed 2434 r2434Den 2352 16 1 := by decide +kernel
private theorem r2434G148 : Budget r2434Packed 2434 r2434Den 2368 16 1 := by decide +kernel
private theorem r2434G149 : Budget r2434Packed 2434 r2434Den 2384 16 124 := by decide +kernel
private theorem r2434G150 : Budget r2434Packed 2434 r2434Den 2400 16 122 := by decide +kernel
private theorem r2434G151 : Budget r2434Packed 2434 r2434Den 2416 16 83 := by decide +kernel
private theorem r2434G152 : Budget r2434Packed 2434 r2434Den 2432 16 71 := by decide +kernel
private theorem r2434G153 : Budget r2434Packed 2434 r2434Den 2448 16 54 := by decide +kernel
private theorem r2434G154 : Budget r2434Packed 2434 r2434Den 2464 16 56 := by decide +kernel
private theorem r2434G155 : Budget r2434Packed 2434 r2434Den 2480 16 71 := by decide +kernel
private theorem r2434G156 : Budget r2434Packed 2434 r2434Den 2496 16 53 := by decide +kernel
private theorem r2434G157 : Budget r2434Packed 2434 r2434Den 2512 16 59 := by decide +kernel
private theorem r2434G158 : Budget r2434Packed 2434 r2434Den 2528 16 45 := by decide +kernel
private theorem r2434G159 : Budget r2434Packed 2434 r2434Den 2544 16 122 := by decide +kernel
private theorem r2434G160 : Budget r2434Packed 2434 r2434Den 2560 16 207 := by decide +kernel
private theorem r2434G161 : Budget r2434Packed 2434 r2434Den 2576 16 135 := by decide +kernel
private theorem r2434G162 : Budget r2434Packed 2434 r2434Den 2592 16 127 := by decide +kernel
private theorem r2434G163 : Budget r2434Packed 2434 r2434Den 2608 16 361 := by decide +kernel
private theorem r2434G164 : Budget r2434Packed 2434 r2434Den 2624 16 352 := by decide +kernel
private theorem r2434G165 : Budget r2434Packed 2434 r2434Den 2640 16 366 := by decide +kernel
private theorem r2434G166 : Budget r2434Packed 2434 r2434Den 2656 16 387 := by decide +kernel
private theorem r2434G167 : Budget r2434Packed 2434 r2434Den 2672 16 530 := by decide +kernel
private theorem r2434G168 : Budget r2434Packed 2434 r2434Den 2688 16 14 := by decide +kernel
private theorem r2434G169 : Budget r2434Packed 2434 r2434Den 2704 4 0 := by decide +kernel
private theorem r2434S2304N32 : Budget r2434Packed 2434 r2434Den 2304 32 2 := @join r2434Packed 2434 r2434Den 2304 16 16 1 1 r2434G144 r2434G145
private theorem r2434S2336N32 : Budget r2434Packed 2434 r2434Den 2336 32 2 := @join r2434Packed 2434 r2434Den 2336 16 16 1 1 r2434G146 r2434G147
private theorem r2434S2368N32 : Budget r2434Packed 2434 r2434Den 2368 32 125 := @join r2434Packed 2434 r2434Den 2368 16 16 1 124 r2434G148 r2434G149
private theorem r2434S2400N32 : Budget r2434Packed 2434 r2434Den 2400 32 205 := @join r2434Packed 2434 r2434Den 2400 16 16 122 83 r2434G150 r2434G151
private theorem r2434S2432N32 : Budget r2434Packed 2434 r2434Den 2432 32 125 := @join r2434Packed 2434 r2434Den 2432 16 16 71 54 r2434G152 r2434G153
private theorem r2434S2464N32 : Budget r2434Packed 2434 r2434Den 2464 32 127 := @join r2434Packed 2434 r2434Den 2464 16 16 56 71 r2434G154 r2434G155
private theorem r2434S2496N32 : Budget r2434Packed 2434 r2434Den 2496 32 112 := @join r2434Packed 2434 r2434Den 2496 16 16 53 59 r2434G156 r2434G157
private theorem r2434S2528N32 : Budget r2434Packed 2434 r2434Den 2528 32 167 := @join r2434Packed 2434 r2434Den 2528 16 16 45 122 r2434G158 r2434G159
private theorem r2434S2560N32 : Budget r2434Packed 2434 r2434Den 2560 32 342 := @join r2434Packed 2434 r2434Den 2560 16 16 207 135 r2434G160 r2434G161
private theorem r2434S2592N32 : Budget r2434Packed 2434 r2434Den 2592 32 488 := @join r2434Packed 2434 r2434Den 2592 16 16 127 361 r2434G162 r2434G163
private theorem r2434S2624N32 : Budget r2434Packed 2434 r2434Den 2624 32 718 := @join r2434Packed 2434 r2434Den 2624 16 16 352 366 r2434G164 r2434G165
private theorem r2434S2656N32 : Budget r2434Packed 2434 r2434Den 2656 32 917 := @join r2434Packed 2434 r2434Den 2656 16 16 387 530 r2434G166 r2434G167
private theorem r2434S2688N20 : Budget r2434Packed 2434 r2434Den 2688 20 14 := @join r2434Packed 2434 r2434Den 2688 16 4 14 0 r2434G168 r2434G169
private theorem r2434S2304N64 : Budget r2434Packed 2434 r2434Den 2304 64 4 := @join r2434Packed 2434 r2434Den 2304 32 32 2 2 r2434S2304N32 r2434S2336N32
private theorem r2434S2368N64 : Budget r2434Packed 2434 r2434Den 2368 64 330 := @join r2434Packed 2434 r2434Den 2368 32 32 125 205 r2434S2368N32 r2434S2400N32
private theorem r2434S2432N64 : Budget r2434Packed 2434 r2434Den 2432 64 252 := @join r2434Packed 2434 r2434Den 2432 32 32 125 127 r2434S2432N32 r2434S2464N32
private theorem r2434S2496N64 : Budget r2434Packed 2434 r2434Den 2496 64 279 := @join r2434Packed 2434 r2434Den 2496 32 32 112 167 r2434S2496N32 r2434S2528N32
private theorem r2434S2560N64 : Budget r2434Packed 2434 r2434Den 2560 64 830 := @join r2434Packed 2434 r2434Den 2560 32 32 342 488 r2434S2560N32 r2434S2592N32
private theorem r2434S2624N64 : Budget r2434Packed 2434 r2434Den 2624 64 1635 := @join r2434Packed 2434 r2434Den 2624 32 32 718 917 r2434S2624N32 r2434S2656N32
private theorem r2434S2304N128 : Budget r2434Packed 2434 r2434Den 2304 128 334 := @join r2434Packed 2434 r2434Den 2304 64 64 4 330 r2434S2304N64 r2434S2368N64
private theorem r2434S2432N128 : Budget r2434Packed 2434 r2434Den 2432 128 531 := @join r2434Packed 2434 r2434Den 2432 64 64 252 279 r2434S2432N64 r2434S2496N64
private theorem r2434S2560N128 : Budget r2434Packed 2434 r2434Den 2560 128 2465 := @join r2434Packed 2434 r2434Den 2560 64 64 830 1635 r2434S2560N64 r2434S2624N64
private theorem r2434S2304N256 : Budget r2434Packed 2434 r2434Den 2304 256 865 := @join r2434Packed 2434 r2434Den 2304 128 128 334 531 r2434S2304N128 r2434S2432N128
private theorem r2434S2560N148 : Budget r2434Packed 2434 r2434Den 2560 148 2479 := @join r2434Packed 2434 r2434Den 2560 128 20 2465 14 r2434S2560N128 r2434S2688N20
private theorem r2434S2304N404 : Budget r2434Packed 2434 r2434Den 2304 404 3344 := @join r2434Packed 2434 r2434Den 2304 256 148 865 2479 r2434S2304N256 r2434S2560N148
theorem r2434Part3 : Budget r2434Packed 2434 r2434Den 2304 404 3344 := r2434S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
