import Round2uBatch2637Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2637G144 : Budget r2637Packed 2637 r2637Den 2304 16 1 := by decide +kernel
private theorem r2637G145 : Budget r2637Packed 2637 r2637Den 2320 16 1 := by decide +kernel
private theorem r2637G146 : Budget r2637Packed 2637 r2637Den 2336 16 1 := by decide +kernel
private theorem r2637G147 : Budget r2637Packed 2637 r2637Den 2352 16 1 := by decide +kernel
private theorem r2637G148 : Budget r2637Packed 2637 r2637Den 2368 16 2 := by decide +kernel
private theorem r2637G149 : Budget r2637Packed 2637 r2637Den 2384 16 68 := by decide +kernel
private theorem r2637G150 : Budget r2637Packed 2637 r2637Den 2400 16 42 := by decide +kernel
private theorem r2637G151 : Budget r2637Packed 2637 r2637Den 2416 16 28 := by decide +kernel
private theorem r2637G152 : Budget r2637Packed 2637 r2637Den 2432 16 28 := by decide +kernel
private theorem r2637G153 : Budget r2637Packed 2637 r2637Den 2448 16 25 := by decide +kernel
private theorem r2637G154 : Budget r2637Packed 2637 r2637Den 2464 16 13 := by decide +kernel
private theorem r2637G155 : Budget r2637Packed 2637 r2637Den 2480 16 28 := by decide +kernel
private theorem r2637G156 : Budget r2637Packed 2637 r2637Den 2496 16 28 := by decide +kernel
private theorem r2637G157 : Budget r2637Packed 2637 r2637Den 2512 16 28 := by decide +kernel
private theorem r2637G158 : Budget r2637Packed 2637 r2637Den 2528 16 43 := by decide +kernel
private theorem r2637G159 : Budget r2637Packed 2637 r2637Den 2544 16 47 := by decide +kernel
private theorem r2637G160 : Budget r2637Packed 2637 r2637Den 2560 16 47 := by decide +kernel
private theorem r2637G161 : Budget r2637Packed 2637 r2637Den 2576 16 84 := by decide +kernel
private theorem r2637G162 : Budget r2637Packed 2637 r2637Den 2592 16 66 := by decide +kernel
private theorem r2637G163 : Budget r2637Packed 2637 r2637Den 2608 16 167 := by decide +kernel
private theorem r2637G164 : Budget r2637Packed 2637 r2637Den 2624 16 192 := by decide +kernel
private theorem r2637G165 : Budget r2637Packed 2637 r2637Den 2640 16 147 := by decide +kernel
private theorem r2637G166 : Budget r2637Packed 2637 r2637Den 2656 16 263 := by decide +kernel
private theorem r2637G167 : Budget r2637Packed 2637 r2637Den 2672 16 125 := by decide +kernel
private theorem r2637G168 : Budget r2637Packed 2637 r2637Den 2688 16 6 := by decide +kernel
private theorem r2637G169 : Budget r2637Packed 2637 r2637Den 2704 4 0 := by decide +kernel
private theorem r2637S2304N32 : Budget r2637Packed 2637 r2637Den 2304 32 2 := @join r2637Packed 2637 r2637Den 2304 16 16 1 1 r2637G144 r2637G145
private theorem r2637S2336N32 : Budget r2637Packed 2637 r2637Den 2336 32 2 := @join r2637Packed 2637 r2637Den 2336 16 16 1 1 r2637G146 r2637G147
private theorem r2637S2368N32 : Budget r2637Packed 2637 r2637Den 2368 32 70 := @join r2637Packed 2637 r2637Den 2368 16 16 2 68 r2637G148 r2637G149
private theorem r2637S2400N32 : Budget r2637Packed 2637 r2637Den 2400 32 70 := @join r2637Packed 2637 r2637Den 2400 16 16 42 28 r2637G150 r2637G151
private theorem r2637S2432N32 : Budget r2637Packed 2637 r2637Den 2432 32 53 := @join r2637Packed 2637 r2637Den 2432 16 16 28 25 r2637G152 r2637G153
private theorem r2637S2464N32 : Budget r2637Packed 2637 r2637Den 2464 32 41 := @join r2637Packed 2637 r2637Den 2464 16 16 13 28 r2637G154 r2637G155
private theorem r2637S2496N32 : Budget r2637Packed 2637 r2637Den 2496 32 56 := @join r2637Packed 2637 r2637Den 2496 16 16 28 28 r2637G156 r2637G157
private theorem r2637S2528N32 : Budget r2637Packed 2637 r2637Den 2528 32 90 := @join r2637Packed 2637 r2637Den 2528 16 16 43 47 r2637G158 r2637G159
private theorem r2637S2560N32 : Budget r2637Packed 2637 r2637Den 2560 32 131 := @join r2637Packed 2637 r2637Den 2560 16 16 47 84 r2637G160 r2637G161
private theorem r2637S2592N32 : Budget r2637Packed 2637 r2637Den 2592 32 233 := @join r2637Packed 2637 r2637Den 2592 16 16 66 167 r2637G162 r2637G163
private theorem r2637S2624N32 : Budget r2637Packed 2637 r2637Den 2624 32 339 := @join r2637Packed 2637 r2637Den 2624 16 16 192 147 r2637G164 r2637G165
private theorem r2637S2656N32 : Budget r2637Packed 2637 r2637Den 2656 32 388 := @join r2637Packed 2637 r2637Den 2656 16 16 263 125 r2637G166 r2637G167
private theorem r2637S2688N20 : Budget r2637Packed 2637 r2637Den 2688 20 6 := @join r2637Packed 2637 r2637Den 2688 16 4 6 0 r2637G168 r2637G169
private theorem r2637S2304N64 : Budget r2637Packed 2637 r2637Den 2304 64 4 := @join r2637Packed 2637 r2637Den 2304 32 32 2 2 r2637S2304N32 r2637S2336N32
private theorem r2637S2368N64 : Budget r2637Packed 2637 r2637Den 2368 64 140 := @join r2637Packed 2637 r2637Den 2368 32 32 70 70 r2637S2368N32 r2637S2400N32
private theorem r2637S2432N64 : Budget r2637Packed 2637 r2637Den 2432 64 94 := @join r2637Packed 2637 r2637Den 2432 32 32 53 41 r2637S2432N32 r2637S2464N32
private theorem r2637S2496N64 : Budget r2637Packed 2637 r2637Den 2496 64 146 := @join r2637Packed 2637 r2637Den 2496 32 32 56 90 r2637S2496N32 r2637S2528N32
private theorem r2637S2560N64 : Budget r2637Packed 2637 r2637Den 2560 64 364 := @join r2637Packed 2637 r2637Den 2560 32 32 131 233 r2637S2560N32 r2637S2592N32
private theorem r2637S2624N64 : Budget r2637Packed 2637 r2637Den 2624 64 727 := @join r2637Packed 2637 r2637Den 2624 32 32 339 388 r2637S2624N32 r2637S2656N32
private theorem r2637S2304N128 : Budget r2637Packed 2637 r2637Den 2304 128 144 := @join r2637Packed 2637 r2637Den 2304 64 64 4 140 r2637S2304N64 r2637S2368N64
private theorem r2637S2432N128 : Budget r2637Packed 2637 r2637Den 2432 128 240 := @join r2637Packed 2637 r2637Den 2432 64 64 94 146 r2637S2432N64 r2637S2496N64
private theorem r2637S2560N128 : Budget r2637Packed 2637 r2637Den 2560 128 1091 := @join r2637Packed 2637 r2637Den 2560 64 64 364 727 r2637S2560N64 r2637S2624N64
private theorem r2637S2304N256 : Budget r2637Packed 2637 r2637Den 2304 256 384 := @join r2637Packed 2637 r2637Den 2304 128 128 144 240 r2637S2304N128 r2637S2432N128
private theorem r2637S2560N148 : Budget r2637Packed 2637 r2637Den 2560 148 1097 := @join r2637Packed 2637 r2637Den 2560 128 20 1091 6 r2637S2560N128 r2637S2688N20
private theorem r2637S2304N404 : Budget r2637Packed 2637 r2637Den 2304 404 1481 := @join r2637Packed 2637 r2637Den 2304 256 148 384 1097 r2637S2304N256 r2637S2560N148
theorem r2637Part3 : Budget r2637Packed 2637 r2637Den 2304 404 1481 := r2637S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
