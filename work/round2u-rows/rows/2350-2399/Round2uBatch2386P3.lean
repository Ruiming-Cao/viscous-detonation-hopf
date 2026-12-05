import Round2uBatch2386Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2386G144 : Budget r2386Packed 2386 r2386Den 2304 16 1 := by decide +kernel
private theorem r2386G145 : Budget r2386Packed 2386 r2386Den 2320 16 1 := by decide +kernel
private theorem r2386G146 : Budget r2386Packed 2386 r2386Den 2336 16 2 := by decide +kernel
private theorem r2386G147 : Budget r2386Packed 2386 r2386Den 2352 16 6 := by decide +kernel
private theorem r2386G148 : Budget r2386Packed 2386 r2386Den 2368 16 23 := by decide +kernel
private theorem r2386G149 : Budget r2386Packed 2386 r2386Den 2384 16 36 := by decide +kernel
private theorem r2386G150 : Budget r2386Packed 2386 r2386Den 2400 16 40 := by decide +kernel
private theorem r2386G151 : Budget r2386Packed 2386 r2386Den 2416 16 45 := by decide +kernel
private theorem r2386G152 : Budget r2386Packed 2386 r2386Den 2432 16 25 := by decide +kernel
private theorem r2386G153 : Budget r2386Packed 2386 r2386Den 2448 16 16 := by decide +kernel
private theorem r2386G154 : Budget r2386Packed 2386 r2386Den 2464 16 29 := by decide +kernel
private theorem r2386G155 : Budget r2386Packed 2386 r2386Den 2480 16 18 := by decide +kernel
private theorem r2386G156 : Budget r2386Packed 2386 r2386Den 2496 16 23 := by decide +kernel
private theorem r2386G157 : Budget r2386Packed 2386 r2386Den 2512 16 25 := by decide +kernel
private theorem r2386G158 : Budget r2386Packed 2386 r2386Den 2528 16 15 := by decide +kernel
private theorem r2386G159 : Budget r2386Packed 2386 r2386Den 2544 16 40 := by decide +kernel
private theorem r2386G160 : Budget r2386Packed 2386 r2386Den 2560 16 44 := by decide +kernel
private theorem r2386G161 : Budget r2386Packed 2386 r2386Den 2576 16 110 := by decide +kernel
private theorem r2386G162 : Budget r2386Packed 2386 r2386Den 2592 16 94 := by decide +kernel
private theorem r2386G163 : Budget r2386Packed 2386 r2386Den 2608 16 90 := by decide +kernel
private theorem r2386G164 : Budget r2386Packed 2386 r2386Den 2624 16 129 := by decide +kernel
private theorem r2386G165 : Budget r2386Packed 2386 r2386Den 2640 16 351 := by decide +kernel
private theorem r2386G166 : Budget r2386Packed 2386 r2386Den 2656 16 272 := by decide +kernel
private theorem r2386G167 : Budget r2386Packed 2386 r2386Den 2672 16 189 := by decide +kernel
private theorem r2386G168 : Budget r2386Packed 2386 r2386Den 2688 16 6 := by decide +kernel
private theorem r2386G169 : Budget r2386Packed 2386 r2386Den 2704 4 0 := by decide +kernel
private theorem r2386S2304N32 : Budget r2386Packed 2386 r2386Den 2304 32 2 := @join r2386Packed 2386 r2386Den 2304 16 16 1 1 r2386G144 r2386G145
private theorem r2386S2336N32 : Budget r2386Packed 2386 r2386Den 2336 32 8 := @join r2386Packed 2386 r2386Den 2336 16 16 2 6 r2386G146 r2386G147
private theorem r2386S2368N32 : Budget r2386Packed 2386 r2386Den 2368 32 59 := @join r2386Packed 2386 r2386Den 2368 16 16 23 36 r2386G148 r2386G149
private theorem r2386S2400N32 : Budget r2386Packed 2386 r2386Den 2400 32 85 := @join r2386Packed 2386 r2386Den 2400 16 16 40 45 r2386G150 r2386G151
private theorem r2386S2432N32 : Budget r2386Packed 2386 r2386Den 2432 32 41 := @join r2386Packed 2386 r2386Den 2432 16 16 25 16 r2386G152 r2386G153
private theorem r2386S2464N32 : Budget r2386Packed 2386 r2386Den 2464 32 47 := @join r2386Packed 2386 r2386Den 2464 16 16 29 18 r2386G154 r2386G155
private theorem r2386S2496N32 : Budget r2386Packed 2386 r2386Den 2496 32 48 := @join r2386Packed 2386 r2386Den 2496 16 16 23 25 r2386G156 r2386G157
private theorem r2386S2528N32 : Budget r2386Packed 2386 r2386Den 2528 32 55 := @join r2386Packed 2386 r2386Den 2528 16 16 15 40 r2386G158 r2386G159
private theorem r2386S2560N32 : Budget r2386Packed 2386 r2386Den 2560 32 154 := @join r2386Packed 2386 r2386Den 2560 16 16 44 110 r2386G160 r2386G161
private theorem r2386S2592N32 : Budget r2386Packed 2386 r2386Den 2592 32 184 := @join r2386Packed 2386 r2386Den 2592 16 16 94 90 r2386G162 r2386G163
private theorem r2386S2624N32 : Budget r2386Packed 2386 r2386Den 2624 32 480 := @join r2386Packed 2386 r2386Den 2624 16 16 129 351 r2386G164 r2386G165
private theorem r2386S2656N32 : Budget r2386Packed 2386 r2386Den 2656 32 461 := @join r2386Packed 2386 r2386Den 2656 16 16 272 189 r2386G166 r2386G167
private theorem r2386S2688N20 : Budget r2386Packed 2386 r2386Den 2688 20 6 := @join r2386Packed 2386 r2386Den 2688 16 4 6 0 r2386G168 r2386G169
private theorem r2386S2304N64 : Budget r2386Packed 2386 r2386Den 2304 64 10 := @join r2386Packed 2386 r2386Den 2304 32 32 2 8 r2386S2304N32 r2386S2336N32
private theorem r2386S2368N64 : Budget r2386Packed 2386 r2386Den 2368 64 144 := @join r2386Packed 2386 r2386Den 2368 32 32 59 85 r2386S2368N32 r2386S2400N32
private theorem r2386S2432N64 : Budget r2386Packed 2386 r2386Den 2432 64 88 := @join r2386Packed 2386 r2386Den 2432 32 32 41 47 r2386S2432N32 r2386S2464N32
private theorem r2386S2496N64 : Budget r2386Packed 2386 r2386Den 2496 64 103 := @join r2386Packed 2386 r2386Den 2496 32 32 48 55 r2386S2496N32 r2386S2528N32
private theorem r2386S2560N64 : Budget r2386Packed 2386 r2386Den 2560 64 338 := @join r2386Packed 2386 r2386Den 2560 32 32 154 184 r2386S2560N32 r2386S2592N32
private theorem r2386S2624N64 : Budget r2386Packed 2386 r2386Den 2624 64 941 := @join r2386Packed 2386 r2386Den 2624 32 32 480 461 r2386S2624N32 r2386S2656N32
private theorem r2386S2304N128 : Budget r2386Packed 2386 r2386Den 2304 128 154 := @join r2386Packed 2386 r2386Den 2304 64 64 10 144 r2386S2304N64 r2386S2368N64
private theorem r2386S2432N128 : Budget r2386Packed 2386 r2386Den 2432 128 191 := @join r2386Packed 2386 r2386Den 2432 64 64 88 103 r2386S2432N64 r2386S2496N64
private theorem r2386S2560N128 : Budget r2386Packed 2386 r2386Den 2560 128 1279 := @join r2386Packed 2386 r2386Den 2560 64 64 338 941 r2386S2560N64 r2386S2624N64
private theorem r2386S2304N256 : Budget r2386Packed 2386 r2386Den 2304 256 345 := @join r2386Packed 2386 r2386Den 2304 128 128 154 191 r2386S2304N128 r2386S2432N128
private theorem r2386S2560N148 : Budget r2386Packed 2386 r2386Den 2560 148 1285 := @join r2386Packed 2386 r2386Den 2560 128 20 1279 6 r2386S2560N128 r2386S2688N20
private theorem r2386S2304N404 : Budget r2386Packed 2386 r2386Den 2304 404 1630 := @join r2386Packed 2386 r2386Den 2304 256 148 345 1285 r2386S2304N256 r2386S2560N148
theorem r2386Part3 : Budget r2386Packed 2386 r2386Den 2304 404 1630 := r2386S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
