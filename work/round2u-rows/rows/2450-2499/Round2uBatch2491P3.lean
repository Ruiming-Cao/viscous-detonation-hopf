import Round2uBatch2491Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2491G144 : Budget r2491Packed 2491 r2491Den 2304 16 1 := by decide +kernel
private theorem r2491G145 : Budget r2491Packed 2491 r2491Den 2320 16 1 := by decide +kernel
private theorem r2491G146 : Budget r2491Packed 2491 r2491Den 2336 16 1 := by decide +kernel
private theorem r2491G147 : Budget r2491Packed 2491 r2491Den 2352 16 1 := by decide +kernel
private theorem r2491G148 : Budget r2491Packed 2491 r2491Den 2368 16 2 := by decide +kernel
private theorem r2491G149 : Budget r2491Packed 2491 r2491Den 2384 16 29 := by decide +kernel
private theorem r2491G150 : Budget r2491Packed 2491 r2491Den 2400 16 43 := by decide +kernel
private theorem r2491G151 : Budget r2491Packed 2491 r2491Den 2416 16 29 := by decide +kernel
private theorem r2491G152 : Budget r2491Packed 2491 r2491Den 2432 16 50 := by decide +kernel
private theorem r2491G153 : Budget r2491Packed 2491 r2491Den 2448 16 22 := by decide +kernel
private theorem r2491G154 : Budget r2491Packed 2491 r2491Den 2464 16 59 := by decide +kernel
private theorem r2491G155 : Budget r2491Packed 2491 r2491Den 2480 16 38 := by decide +kernel
private theorem r2491G156 : Budget r2491Packed 2491 r2491Den 2496 16 29 := by decide +kernel
private theorem r2491G157 : Budget r2491Packed 2491 r2491Den 2512 16 34 := by decide +kernel
private theorem r2491G158 : Budget r2491Packed 2491 r2491Den 2528 16 38 := by decide +kernel
private theorem r2491G159 : Budget r2491Packed 2491 r2491Den 2544 16 39 := by decide +kernel
private theorem r2491G160 : Budget r2491Packed 2491 r2491Den 2560 16 69 := by decide +kernel
private theorem r2491G161 : Budget r2491Packed 2491 r2491Den 2576 16 84 := by decide +kernel
private theorem r2491G162 : Budget r2491Packed 2491 r2491Den 2592 16 98 := by decide +kernel
private theorem r2491G163 : Budget r2491Packed 2491 r2491Den 2608 16 84 := by decide +kernel
private theorem r2491G164 : Budget r2491Packed 2491 r2491Den 2624 16 197 := by decide +kernel
private theorem r2491G165 : Budget r2491Packed 2491 r2491Den 2640 16 164 := by decide +kernel
private theorem r2491G166 : Budget r2491Packed 2491 r2491Den 2656 16 233 := by decide +kernel
private theorem r2491G167 : Budget r2491Packed 2491 r2491Den 2672 16 313 := by decide +kernel
private theorem r2491G168 : Budget r2491Packed 2491 r2491Den 2688 16 7 := by decide +kernel
private theorem r2491G169 : Budget r2491Packed 2491 r2491Den 2704 4 0 := by decide +kernel
private theorem r2491S2304N32 : Budget r2491Packed 2491 r2491Den 2304 32 2 := @join r2491Packed 2491 r2491Den 2304 16 16 1 1 r2491G144 r2491G145
private theorem r2491S2336N32 : Budget r2491Packed 2491 r2491Den 2336 32 2 := @join r2491Packed 2491 r2491Den 2336 16 16 1 1 r2491G146 r2491G147
private theorem r2491S2368N32 : Budget r2491Packed 2491 r2491Den 2368 32 31 := @join r2491Packed 2491 r2491Den 2368 16 16 2 29 r2491G148 r2491G149
private theorem r2491S2400N32 : Budget r2491Packed 2491 r2491Den 2400 32 72 := @join r2491Packed 2491 r2491Den 2400 16 16 43 29 r2491G150 r2491G151
private theorem r2491S2432N32 : Budget r2491Packed 2491 r2491Den 2432 32 72 := @join r2491Packed 2491 r2491Den 2432 16 16 50 22 r2491G152 r2491G153
private theorem r2491S2464N32 : Budget r2491Packed 2491 r2491Den 2464 32 97 := @join r2491Packed 2491 r2491Den 2464 16 16 59 38 r2491G154 r2491G155
private theorem r2491S2496N32 : Budget r2491Packed 2491 r2491Den 2496 32 63 := @join r2491Packed 2491 r2491Den 2496 16 16 29 34 r2491G156 r2491G157
private theorem r2491S2528N32 : Budget r2491Packed 2491 r2491Den 2528 32 77 := @join r2491Packed 2491 r2491Den 2528 16 16 38 39 r2491G158 r2491G159
private theorem r2491S2560N32 : Budget r2491Packed 2491 r2491Den 2560 32 153 := @join r2491Packed 2491 r2491Den 2560 16 16 69 84 r2491G160 r2491G161
private theorem r2491S2592N32 : Budget r2491Packed 2491 r2491Den 2592 32 182 := @join r2491Packed 2491 r2491Den 2592 16 16 98 84 r2491G162 r2491G163
private theorem r2491S2624N32 : Budget r2491Packed 2491 r2491Den 2624 32 361 := @join r2491Packed 2491 r2491Den 2624 16 16 197 164 r2491G164 r2491G165
private theorem r2491S2656N32 : Budget r2491Packed 2491 r2491Den 2656 32 546 := @join r2491Packed 2491 r2491Den 2656 16 16 233 313 r2491G166 r2491G167
private theorem r2491S2688N20 : Budget r2491Packed 2491 r2491Den 2688 20 7 := @join r2491Packed 2491 r2491Den 2688 16 4 7 0 r2491G168 r2491G169
private theorem r2491S2304N64 : Budget r2491Packed 2491 r2491Den 2304 64 4 := @join r2491Packed 2491 r2491Den 2304 32 32 2 2 r2491S2304N32 r2491S2336N32
private theorem r2491S2368N64 : Budget r2491Packed 2491 r2491Den 2368 64 103 := @join r2491Packed 2491 r2491Den 2368 32 32 31 72 r2491S2368N32 r2491S2400N32
private theorem r2491S2432N64 : Budget r2491Packed 2491 r2491Den 2432 64 169 := @join r2491Packed 2491 r2491Den 2432 32 32 72 97 r2491S2432N32 r2491S2464N32
private theorem r2491S2496N64 : Budget r2491Packed 2491 r2491Den 2496 64 140 := @join r2491Packed 2491 r2491Den 2496 32 32 63 77 r2491S2496N32 r2491S2528N32
private theorem r2491S2560N64 : Budget r2491Packed 2491 r2491Den 2560 64 335 := @join r2491Packed 2491 r2491Den 2560 32 32 153 182 r2491S2560N32 r2491S2592N32
private theorem r2491S2624N64 : Budget r2491Packed 2491 r2491Den 2624 64 907 := @join r2491Packed 2491 r2491Den 2624 32 32 361 546 r2491S2624N32 r2491S2656N32
private theorem r2491S2304N128 : Budget r2491Packed 2491 r2491Den 2304 128 107 := @join r2491Packed 2491 r2491Den 2304 64 64 4 103 r2491S2304N64 r2491S2368N64
private theorem r2491S2432N128 : Budget r2491Packed 2491 r2491Den 2432 128 309 := @join r2491Packed 2491 r2491Den 2432 64 64 169 140 r2491S2432N64 r2491S2496N64
private theorem r2491S2560N128 : Budget r2491Packed 2491 r2491Den 2560 128 1242 := @join r2491Packed 2491 r2491Den 2560 64 64 335 907 r2491S2560N64 r2491S2624N64
private theorem r2491S2304N256 : Budget r2491Packed 2491 r2491Den 2304 256 416 := @join r2491Packed 2491 r2491Den 2304 128 128 107 309 r2491S2304N128 r2491S2432N128
private theorem r2491S2560N148 : Budget r2491Packed 2491 r2491Den 2560 148 1249 := @join r2491Packed 2491 r2491Den 2560 128 20 1242 7 r2491S2560N128 r2491S2688N20
private theorem r2491S2304N404 : Budget r2491Packed 2491 r2491Den 2304 404 1665 := @join r2491Packed 2491 r2491Den 2304 256 148 416 1249 r2491S2304N256 r2491S2560N148
theorem r2491Part3 : Budget r2491Packed 2491 r2491Den 2304 404 1665 := r2491S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
