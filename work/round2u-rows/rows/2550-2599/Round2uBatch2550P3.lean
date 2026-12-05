import Round2uBatch2550Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2550G144 : Budget r2550Packed 2550 r2550Den 2304 16 1 := by decide +kernel
private theorem r2550G145 : Budget r2550Packed 2550 r2550Den 2320 16 1 := by decide +kernel
private theorem r2550G146 : Budget r2550Packed 2550 r2550Den 2336 16 1 := by decide +kernel
private theorem r2550G147 : Budget r2550Packed 2550 r2550Den 2352 16 1 := by decide +kernel
private theorem r2550G148 : Budget r2550Packed 2550 r2550Den 2368 16 2 := by decide +kernel
private theorem r2550G149 : Budget r2550Packed 2550 r2550Den 2384 16 187 := by decide +kernel
private theorem r2550G150 : Budget r2550Packed 2550 r2550Den 2400 16 135 := by decide +kernel
private theorem r2550G151 : Budget r2550Packed 2550 r2550Den 2416 16 147 := by decide +kernel
private theorem r2550G152 : Budget r2550Packed 2550 r2550Den 2432 16 155 := by decide +kernel
private theorem r2550G153 : Budget r2550Packed 2550 r2550Den 2448 16 109 := by decide +kernel
private theorem r2550G154 : Budget r2550Packed 2550 r2550Den 2464 16 73 := by decide +kernel
private theorem r2550G155 : Budget r2550Packed 2550 r2550Den 2480 16 75 := by decide +kernel
private theorem r2550G156 : Budget r2550Packed 2550 r2550Den 2496 16 67 := by decide +kernel
private theorem r2550G157 : Budget r2550Packed 2550 r2550Den 2512 16 115 := by decide +kernel
private theorem r2550G158 : Budget r2550Packed 2550 r2550Den 2528 16 98 := by decide +kernel
private theorem r2550G159 : Budget r2550Packed 2550 r2550Den 2544 16 171 := by decide +kernel
private theorem r2550G160 : Budget r2550Packed 2550 r2550Den 2560 16 266 := by decide +kernel
private theorem r2550G161 : Budget r2550Packed 2550 r2550Den 2576 16 299 := by decide +kernel
private theorem r2550G162 : Budget r2550Packed 2550 r2550Den 2592 16 379 := by decide +kernel
private theorem r2550G163 : Budget r2550Packed 2550 r2550Den 2608 16 496 := by decide +kernel
private theorem r2550G164 : Budget r2550Packed 2550 r2550Den 2624 16 415 := by decide +kernel
private theorem r2550G165 : Budget r2550Packed 2550 r2550Den 2640 16 613 := by decide +kernel
private theorem r2550G166 : Budget r2550Packed 2550 r2550Den 2656 16 1201 := by decide +kernel
private theorem r2550G167 : Budget r2550Packed 2550 r2550Den 2672 16 509 := by decide +kernel
private theorem r2550G168 : Budget r2550Packed 2550 r2550Den 2688 16 21 := by decide +kernel
private theorem r2550G169 : Budget r2550Packed 2550 r2550Den 2704 4 0 := by decide +kernel
private theorem r2550S2304N32 : Budget r2550Packed 2550 r2550Den 2304 32 2 := @join r2550Packed 2550 r2550Den 2304 16 16 1 1 r2550G144 r2550G145
private theorem r2550S2336N32 : Budget r2550Packed 2550 r2550Den 2336 32 2 := @join r2550Packed 2550 r2550Den 2336 16 16 1 1 r2550G146 r2550G147
private theorem r2550S2368N32 : Budget r2550Packed 2550 r2550Den 2368 32 189 := @join r2550Packed 2550 r2550Den 2368 16 16 2 187 r2550G148 r2550G149
private theorem r2550S2400N32 : Budget r2550Packed 2550 r2550Den 2400 32 282 := @join r2550Packed 2550 r2550Den 2400 16 16 135 147 r2550G150 r2550G151
private theorem r2550S2432N32 : Budget r2550Packed 2550 r2550Den 2432 32 264 := @join r2550Packed 2550 r2550Den 2432 16 16 155 109 r2550G152 r2550G153
private theorem r2550S2464N32 : Budget r2550Packed 2550 r2550Den 2464 32 148 := @join r2550Packed 2550 r2550Den 2464 16 16 73 75 r2550G154 r2550G155
private theorem r2550S2496N32 : Budget r2550Packed 2550 r2550Den 2496 32 182 := @join r2550Packed 2550 r2550Den 2496 16 16 67 115 r2550G156 r2550G157
private theorem r2550S2528N32 : Budget r2550Packed 2550 r2550Den 2528 32 269 := @join r2550Packed 2550 r2550Den 2528 16 16 98 171 r2550G158 r2550G159
private theorem r2550S2560N32 : Budget r2550Packed 2550 r2550Den 2560 32 565 := @join r2550Packed 2550 r2550Den 2560 16 16 266 299 r2550G160 r2550G161
private theorem r2550S2592N32 : Budget r2550Packed 2550 r2550Den 2592 32 875 := @join r2550Packed 2550 r2550Den 2592 16 16 379 496 r2550G162 r2550G163
private theorem r2550S2624N32 : Budget r2550Packed 2550 r2550Den 2624 32 1028 := @join r2550Packed 2550 r2550Den 2624 16 16 415 613 r2550G164 r2550G165
private theorem r2550S2656N32 : Budget r2550Packed 2550 r2550Den 2656 32 1710 := @join r2550Packed 2550 r2550Den 2656 16 16 1201 509 r2550G166 r2550G167
private theorem r2550S2688N20 : Budget r2550Packed 2550 r2550Den 2688 20 21 := @join r2550Packed 2550 r2550Den 2688 16 4 21 0 r2550G168 r2550G169
private theorem r2550S2304N64 : Budget r2550Packed 2550 r2550Den 2304 64 4 := @join r2550Packed 2550 r2550Den 2304 32 32 2 2 r2550S2304N32 r2550S2336N32
private theorem r2550S2368N64 : Budget r2550Packed 2550 r2550Den 2368 64 471 := @join r2550Packed 2550 r2550Den 2368 32 32 189 282 r2550S2368N32 r2550S2400N32
private theorem r2550S2432N64 : Budget r2550Packed 2550 r2550Den 2432 64 412 := @join r2550Packed 2550 r2550Den 2432 32 32 264 148 r2550S2432N32 r2550S2464N32
private theorem r2550S2496N64 : Budget r2550Packed 2550 r2550Den 2496 64 451 := @join r2550Packed 2550 r2550Den 2496 32 32 182 269 r2550S2496N32 r2550S2528N32
private theorem r2550S2560N64 : Budget r2550Packed 2550 r2550Den 2560 64 1440 := @join r2550Packed 2550 r2550Den 2560 32 32 565 875 r2550S2560N32 r2550S2592N32
private theorem r2550S2624N64 : Budget r2550Packed 2550 r2550Den 2624 64 2738 := @join r2550Packed 2550 r2550Den 2624 32 32 1028 1710 r2550S2624N32 r2550S2656N32
private theorem r2550S2304N128 : Budget r2550Packed 2550 r2550Den 2304 128 475 := @join r2550Packed 2550 r2550Den 2304 64 64 4 471 r2550S2304N64 r2550S2368N64
private theorem r2550S2432N128 : Budget r2550Packed 2550 r2550Den 2432 128 863 := @join r2550Packed 2550 r2550Den 2432 64 64 412 451 r2550S2432N64 r2550S2496N64
private theorem r2550S2560N128 : Budget r2550Packed 2550 r2550Den 2560 128 4178 := @join r2550Packed 2550 r2550Den 2560 64 64 1440 2738 r2550S2560N64 r2550S2624N64
private theorem r2550S2304N256 : Budget r2550Packed 2550 r2550Den 2304 256 1338 := @join r2550Packed 2550 r2550Den 2304 128 128 475 863 r2550S2304N128 r2550S2432N128
private theorem r2550S2560N148 : Budget r2550Packed 2550 r2550Den 2560 148 4199 := @join r2550Packed 2550 r2550Den 2560 128 20 4178 21 r2550S2560N128 r2550S2688N20
private theorem r2550S2304N404 : Budget r2550Packed 2550 r2550Den 2304 404 5537 := @join r2550Packed 2550 r2550Den 2304 256 148 1338 4199 r2550S2304N256 r2550S2560N148
theorem r2550Part3 : Budget r2550Packed 2550 r2550Den 2304 404 5537 := r2550S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
