import Round2uBatch2385Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2385G144 : Budget r2385Packed 2385 r2385Den 2304 16 1 := by decide +kernel
private theorem r2385G145 : Budget r2385Packed 2385 r2385Den 2320 16 1 := by decide +kernel
private theorem r2385G146 : Budget r2385Packed 2385 r2385Den 2336 16 1 := by decide +kernel
private theorem r2385G147 : Budget r2385Packed 2385 r2385Den 2352 16 1 := by decide +kernel
private theorem r2385G148 : Budget r2385Packed 2385 r2385Den 2368 16 14 := by decide +kernel
private theorem r2385G149 : Budget r2385Packed 2385 r2385Den 2384 16 21 := by decide +kernel
private theorem r2385G150 : Budget r2385Packed 2385 r2385Den 2400 16 23 := by decide +kernel
private theorem r2385G151 : Budget r2385Packed 2385 r2385Den 2416 16 22 := by decide +kernel
private theorem r2385G152 : Budget r2385Packed 2385 r2385Den 2432 16 14 := by decide +kernel
private theorem r2385G153 : Budget r2385Packed 2385 r2385Den 2448 16 11 := by decide +kernel
private theorem r2385G154 : Budget r2385Packed 2385 r2385Den 2464 16 13 := by decide +kernel
private theorem r2385G155 : Budget r2385Packed 2385 r2385Den 2480 16 8 := by decide +kernel
private theorem r2385G156 : Budget r2385Packed 2385 r2385Den 2496 16 16 := by decide +kernel
private theorem r2385G157 : Budget r2385Packed 2385 r2385Den 2512 16 17 := by decide +kernel
private theorem r2385G158 : Budget r2385Packed 2385 r2385Den 2528 16 15 := by decide +kernel
private theorem r2385G159 : Budget r2385Packed 2385 r2385Den 2544 16 29 := by decide +kernel
private theorem r2385G160 : Budget r2385Packed 2385 r2385Den 2560 16 31 := by decide +kernel
private theorem r2385G161 : Budget r2385Packed 2385 r2385Den 2576 16 55 := by decide +kernel
private theorem r2385G162 : Budget r2385Packed 2385 r2385Den 2592 16 50 := by decide +kernel
private theorem r2385G163 : Budget r2385Packed 2385 r2385Den 2608 16 33 := by decide +kernel
private theorem r2385G164 : Budget r2385Packed 2385 r2385Den 2624 16 92 := by decide +kernel
private theorem r2385G165 : Budget r2385Packed 2385 r2385Den 2640 16 89 := by decide +kernel
private theorem r2385G166 : Budget r2385Packed 2385 r2385Den 2656 16 110 := by decide +kernel
private theorem r2385G167 : Budget r2385Packed 2385 r2385Den 2672 16 82 := by decide +kernel
private theorem r2385G168 : Budget r2385Packed 2385 r2385Den 2688 16 3 := by decide +kernel
private theorem r2385G169 : Budget r2385Packed 2385 r2385Den 2704 4 0 := by decide +kernel
private theorem r2385S2304N32 : Budget r2385Packed 2385 r2385Den 2304 32 2 := @join r2385Packed 2385 r2385Den 2304 16 16 1 1 r2385G144 r2385G145
private theorem r2385S2336N32 : Budget r2385Packed 2385 r2385Den 2336 32 2 := @join r2385Packed 2385 r2385Den 2336 16 16 1 1 r2385G146 r2385G147
private theorem r2385S2368N32 : Budget r2385Packed 2385 r2385Den 2368 32 35 := @join r2385Packed 2385 r2385Den 2368 16 16 14 21 r2385G148 r2385G149
private theorem r2385S2400N32 : Budget r2385Packed 2385 r2385Den 2400 32 45 := @join r2385Packed 2385 r2385Den 2400 16 16 23 22 r2385G150 r2385G151
private theorem r2385S2432N32 : Budget r2385Packed 2385 r2385Den 2432 32 25 := @join r2385Packed 2385 r2385Den 2432 16 16 14 11 r2385G152 r2385G153
private theorem r2385S2464N32 : Budget r2385Packed 2385 r2385Den 2464 32 21 := @join r2385Packed 2385 r2385Den 2464 16 16 13 8 r2385G154 r2385G155
private theorem r2385S2496N32 : Budget r2385Packed 2385 r2385Den 2496 32 33 := @join r2385Packed 2385 r2385Den 2496 16 16 16 17 r2385G156 r2385G157
private theorem r2385S2528N32 : Budget r2385Packed 2385 r2385Den 2528 32 44 := @join r2385Packed 2385 r2385Den 2528 16 16 15 29 r2385G158 r2385G159
private theorem r2385S2560N32 : Budget r2385Packed 2385 r2385Den 2560 32 86 := @join r2385Packed 2385 r2385Den 2560 16 16 31 55 r2385G160 r2385G161
private theorem r2385S2592N32 : Budget r2385Packed 2385 r2385Den 2592 32 83 := @join r2385Packed 2385 r2385Den 2592 16 16 50 33 r2385G162 r2385G163
private theorem r2385S2624N32 : Budget r2385Packed 2385 r2385Den 2624 32 181 := @join r2385Packed 2385 r2385Den 2624 16 16 92 89 r2385G164 r2385G165
private theorem r2385S2656N32 : Budget r2385Packed 2385 r2385Den 2656 32 192 := @join r2385Packed 2385 r2385Den 2656 16 16 110 82 r2385G166 r2385G167
private theorem r2385S2688N20 : Budget r2385Packed 2385 r2385Den 2688 20 3 := @join r2385Packed 2385 r2385Den 2688 16 4 3 0 r2385G168 r2385G169
private theorem r2385S2304N64 : Budget r2385Packed 2385 r2385Den 2304 64 4 := @join r2385Packed 2385 r2385Den 2304 32 32 2 2 r2385S2304N32 r2385S2336N32
private theorem r2385S2368N64 : Budget r2385Packed 2385 r2385Den 2368 64 80 := @join r2385Packed 2385 r2385Den 2368 32 32 35 45 r2385S2368N32 r2385S2400N32
private theorem r2385S2432N64 : Budget r2385Packed 2385 r2385Den 2432 64 46 := @join r2385Packed 2385 r2385Den 2432 32 32 25 21 r2385S2432N32 r2385S2464N32
private theorem r2385S2496N64 : Budget r2385Packed 2385 r2385Den 2496 64 77 := @join r2385Packed 2385 r2385Den 2496 32 32 33 44 r2385S2496N32 r2385S2528N32
private theorem r2385S2560N64 : Budget r2385Packed 2385 r2385Den 2560 64 169 := @join r2385Packed 2385 r2385Den 2560 32 32 86 83 r2385S2560N32 r2385S2592N32
private theorem r2385S2624N64 : Budget r2385Packed 2385 r2385Den 2624 64 373 := @join r2385Packed 2385 r2385Den 2624 32 32 181 192 r2385S2624N32 r2385S2656N32
private theorem r2385S2304N128 : Budget r2385Packed 2385 r2385Den 2304 128 84 := @join r2385Packed 2385 r2385Den 2304 64 64 4 80 r2385S2304N64 r2385S2368N64
private theorem r2385S2432N128 : Budget r2385Packed 2385 r2385Den 2432 128 123 := @join r2385Packed 2385 r2385Den 2432 64 64 46 77 r2385S2432N64 r2385S2496N64
private theorem r2385S2560N128 : Budget r2385Packed 2385 r2385Den 2560 128 542 := @join r2385Packed 2385 r2385Den 2560 64 64 169 373 r2385S2560N64 r2385S2624N64
private theorem r2385S2304N256 : Budget r2385Packed 2385 r2385Den 2304 256 207 := @join r2385Packed 2385 r2385Den 2304 128 128 84 123 r2385S2304N128 r2385S2432N128
private theorem r2385S2560N148 : Budget r2385Packed 2385 r2385Den 2560 148 545 := @join r2385Packed 2385 r2385Den 2560 128 20 542 3 r2385S2560N128 r2385S2688N20
private theorem r2385S2304N404 : Budget r2385Packed 2385 r2385Den 2304 404 752 := @join r2385Packed 2385 r2385Den 2304 256 148 207 545 r2385S2304N256 r2385S2560N148
theorem r2385Part3 : Budget r2385Packed 2385 r2385Den 2304 404 752 := r2385S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
