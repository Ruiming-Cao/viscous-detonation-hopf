import Round2uBatch2537Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2537G144 : Budget r2537Packed 2537 r2537Den 2304 16 1 := by decide +kernel
private theorem r2537G145 : Budget r2537Packed 2537 r2537Den 2320 16 1 := by decide +kernel
private theorem r2537G146 : Budget r2537Packed 2537 r2537Den 2336 16 1 := by decide +kernel
private theorem r2537G147 : Budget r2537Packed 2537 r2537Den 2352 16 1 := by decide +kernel
private theorem r2537G148 : Budget r2537Packed 2537 r2537Den 2368 16 3 := by decide +kernel
private theorem r2537G149 : Budget r2537Packed 2537 r2537Den 2384 16 132 := by decide +kernel
private theorem r2537G150 : Budget r2537Packed 2537 r2537Den 2400 16 48 := by decide +kernel
private theorem r2537G151 : Budget r2537Packed 2537 r2537Den 2416 16 93 := by decide +kernel
private theorem r2537G152 : Budget r2537Packed 2537 r2537Den 2432 16 42 := by decide +kernel
private theorem r2537G153 : Budget r2537Packed 2537 r2537Den 2448 16 40 := by decide +kernel
private theorem r2537G154 : Budget r2537Packed 2537 r2537Den 2464 16 45 := by decide +kernel
private theorem r2537G155 : Budget r2537Packed 2537 r2537Den 2480 16 57 := by decide +kernel
private theorem r2537G156 : Budget r2537Packed 2537 r2537Den 2496 16 57 := by decide +kernel
private theorem r2537G157 : Budget r2537Packed 2537 r2537Den 2512 16 115 := by decide +kernel
private theorem r2537G158 : Budget r2537Packed 2537 r2537Den 2528 16 20 := by decide +kernel
private theorem r2537G159 : Budget r2537Packed 2537 r2537Den 2544 16 155 := by decide +kernel
private theorem r2537G160 : Budget r2537Packed 2537 r2537Den 2560 16 118 := by decide +kernel
private theorem r2537G161 : Budget r2537Packed 2537 r2537Den 2576 16 117 := by decide +kernel
private theorem r2537G162 : Budget r2537Packed 2537 r2537Den 2592 16 190 := by decide +kernel
private theorem r2537G163 : Budget r2537Packed 2537 r2537Den 2608 16 208 := by decide +kernel
private theorem r2537G164 : Budget r2537Packed 2537 r2537Den 2624 16 393 := by decide +kernel
private theorem r2537G165 : Budget r2537Packed 2537 r2537Den 2640 16 428 := by decide +kernel
private theorem r2537G166 : Budget r2537Packed 2537 r2537Den 2656 16 519 := by decide +kernel
private theorem r2537G167 : Budget r2537Packed 2537 r2537Den 2672 16 271 := by decide +kernel
private theorem r2537G168 : Budget r2537Packed 2537 r2537Den 2688 16 11 := by decide +kernel
private theorem r2537G169 : Budget r2537Packed 2537 r2537Den 2704 4 0 := by decide +kernel
private theorem r2537S2304N32 : Budget r2537Packed 2537 r2537Den 2304 32 2 := @join r2537Packed 2537 r2537Den 2304 16 16 1 1 r2537G144 r2537G145
private theorem r2537S2336N32 : Budget r2537Packed 2537 r2537Den 2336 32 2 := @join r2537Packed 2537 r2537Den 2336 16 16 1 1 r2537G146 r2537G147
private theorem r2537S2368N32 : Budget r2537Packed 2537 r2537Den 2368 32 135 := @join r2537Packed 2537 r2537Den 2368 16 16 3 132 r2537G148 r2537G149
private theorem r2537S2400N32 : Budget r2537Packed 2537 r2537Den 2400 32 141 := @join r2537Packed 2537 r2537Den 2400 16 16 48 93 r2537G150 r2537G151
private theorem r2537S2432N32 : Budget r2537Packed 2537 r2537Den 2432 32 82 := @join r2537Packed 2537 r2537Den 2432 16 16 42 40 r2537G152 r2537G153
private theorem r2537S2464N32 : Budget r2537Packed 2537 r2537Den 2464 32 102 := @join r2537Packed 2537 r2537Den 2464 16 16 45 57 r2537G154 r2537G155
private theorem r2537S2496N32 : Budget r2537Packed 2537 r2537Den 2496 32 172 := @join r2537Packed 2537 r2537Den 2496 16 16 57 115 r2537G156 r2537G157
private theorem r2537S2528N32 : Budget r2537Packed 2537 r2537Den 2528 32 175 := @join r2537Packed 2537 r2537Den 2528 16 16 20 155 r2537G158 r2537G159
private theorem r2537S2560N32 : Budget r2537Packed 2537 r2537Den 2560 32 235 := @join r2537Packed 2537 r2537Den 2560 16 16 118 117 r2537G160 r2537G161
private theorem r2537S2592N32 : Budget r2537Packed 2537 r2537Den 2592 32 398 := @join r2537Packed 2537 r2537Den 2592 16 16 190 208 r2537G162 r2537G163
private theorem r2537S2624N32 : Budget r2537Packed 2537 r2537Den 2624 32 821 := @join r2537Packed 2537 r2537Den 2624 16 16 393 428 r2537G164 r2537G165
private theorem r2537S2656N32 : Budget r2537Packed 2537 r2537Den 2656 32 790 := @join r2537Packed 2537 r2537Den 2656 16 16 519 271 r2537G166 r2537G167
private theorem r2537S2688N20 : Budget r2537Packed 2537 r2537Den 2688 20 11 := @join r2537Packed 2537 r2537Den 2688 16 4 11 0 r2537G168 r2537G169
private theorem r2537S2304N64 : Budget r2537Packed 2537 r2537Den 2304 64 4 := @join r2537Packed 2537 r2537Den 2304 32 32 2 2 r2537S2304N32 r2537S2336N32
private theorem r2537S2368N64 : Budget r2537Packed 2537 r2537Den 2368 64 276 := @join r2537Packed 2537 r2537Den 2368 32 32 135 141 r2537S2368N32 r2537S2400N32
private theorem r2537S2432N64 : Budget r2537Packed 2537 r2537Den 2432 64 184 := @join r2537Packed 2537 r2537Den 2432 32 32 82 102 r2537S2432N32 r2537S2464N32
private theorem r2537S2496N64 : Budget r2537Packed 2537 r2537Den 2496 64 347 := @join r2537Packed 2537 r2537Den 2496 32 32 172 175 r2537S2496N32 r2537S2528N32
private theorem r2537S2560N64 : Budget r2537Packed 2537 r2537Den 2560 64 633 := @join r2537Packed 2537 r2537Den 2560 32 32 235 398 r2537S2560N32 r2537S2592N32
private theorem r2537S2624N64 : Budget r2537Packed 2537 r2537Den 2624 64 1611 := @join r2537Packed 2537 r2537Den 2624 32 32 821 790 r2537S2624N32 r2537S2656N32
private theorem r2537S2304N128 : Budget r2537Packed 2537 r2537Den 2304 128 280 := @join r2537Packed 2537 r2537Den 2304 64 64 4 276 r2537S2304N64 r2537S2368N64
private theorem r2537S2432N128 : Budget r2537Packed 2537 r2537Den 2432 128 531 := @join r2537Packed 2537 r2537Den 2432 64 64 184 347 r2537S2432N64 r2537S2496N64
private theorem r2537S2560N128 : Budget r2537Packed 2537 r2537Den 2560 128 2244 := @join r2537Packed 2537 r2537Den 2560 64 64 633 1611 r2537S2560N64 r2537S2624N64
private theorem r2537S2304N256 : Budget r2537Packed 2537 r2537Den 2304 256 811 := @join r2537Packed 2537 r2537Den 2304 128 128 280 531 r2537S2304N128 r2537S2432N128
private theorem r2537S2560N148 : Budget r2537Packed 2537 r2537Den 2560 148 2255 := @join r2537Packed 2537 r2537Den 2560 128 20 2244 11 r2537S2560N128 r2537S2688N20
private theorem r2537S2304N404 : Budget r2537Packed 2537 r2537Den 2304 404 3066 := @join r2537Packed 2537 r2537Den 2304 256 148 811 2255 r2537S2304N256 r2537S2560N148
theorem r2537Part3 : Budget r2537Packed 2537 r2537Den 2304 404 3066 := r2537S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
