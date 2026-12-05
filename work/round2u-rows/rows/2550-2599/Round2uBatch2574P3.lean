import Round2uBatch2574Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2574G144 : Budget r2574Packed 2574 r2574Den 2304 16 1 := by decide +kernel
private theorem r2574G145 : Budget r2574Packed 2574 r2574Den 2320 16 1 := by decide +kernel
private theorem r2574G146 : Budget r2574Packed 2574 r2574Den 2336 16 1 := by decide +kernel
private theorem r2574G147 : Budget r2574Packed 2574 r2574Den 2352 16 1 := by decide +kernel
private theorem r2574G148 : Budget r2574Packed 2574 r2574Den 2368 16 6 := by decide +kernel
private theorem r2574G149 : Budget r2574Packed 2574 r2574Den 2384 16 200 := by decide +kernel
private theorem r2574G150 : Budget r2574Packed 2574 r2574Den 2400 16 72 := by decide +kernel
private theorem r2574G151 : Budget r2574Packed 2574 r2574Den 2416 16 98 := by decide +kernel
private theorem r2574G152 : Budget r2574Packed 2574 r2574Den 2432 16 82 := by decide +kernel
private theorem r2574G153 : Budget r2574Packed 2574 r2574Den 2448 16 65 := by decide +kernel
private theorem r2574G154 : Budget r2574Packed 2574 r2574Den 2464 16 66 := by decide +kernel
private theorem r2574G155 : Budget r2574Packed 2574 r2574Den 2480 16 48 := by decide +kernel
private theorem r2574G156 : Budget r2574Packed 2574 r2574Den 2496 16 62 := by decide +kernel
private theorem r2574G157 : Budget r2574Packed 2574 r2574Den 2512 16 61 := by decide +kernel
private theorem r2574G158 : Budget r2574Packed 2574 r2574Den 2528 16 86 := by decide +kernel
private theorem r2574G159 : Budget r2574Packed 2574 r2574Den 2544 16 151 := by decide +kernel
private theorem r2574G160 : Budget r2574Packed 2574 r2574Den 2560 16 298 := by decide +kernel
private theorem r2574G161 : Budget r2574Packed 2574 r2574Den 2576 16 96 := by decide +kernel
private theorem r2574G162 : Budget r2574Packed 2574 r2574Den 2592 16 427 := by decide +kernel
private theorem r2574G163 : Budget r2574Packed 2574 r2574Den 2608 16 273 := by decide +kernel
private theorem r2574G164 : Budget r2574Packed 2574 r2574Den 2624 16 242 := by decide +kernel
private theorem r2574G165 : Budget r2574Packed 2574 r2574Den 2640 16 735 := by decide +kernel
private theorem r2574G166 : Budget r2574Packed 2574 r2574Den 2656 16 1248 := by decide +kernel
private theorem r2574G167 : Budget r2574Packed 2574 r2574Den 2672 16 347 := by decide +kernel
private theorem r2574G168 : Budget r2574Packed 2574 r2574Den 2688 16 15 := by decide +kernel
private theorem r2574G169 : Budget r2574Packed 2574 r2574Den 2704 4 0 := by decide +kernel
private theorem r2574S2304N32 : Budget r2574Packed 2574 r2574Den 2304 32 2 := @join r2574Packed 2574 r2574Den 2304 16 16 1 1 r2574G144 r2574G145
private theorem r2574S2336N32 : Budget r2574Packed 2574 r2574Den 2336 32 2 := @join r2574Packed 2574 r2574Den 2336 16 16 1 1 r2574G146 r2574G147
private theorem r2574S2368N32 : Budget r2574Packed 2574 r2574Den 2368 32 206 := @join r2574Packed 2574 r2574Den 2368 16 16 6 200 r2574G148 r2574G149
private theorem r2574S2400N32 : Budget r2574Packed 2574 r2574Den 2400 32 170 := @join r2574Packed 2574 r2574Den 2400 16 16 72 98 r2574G150 r2574G151
private theorem r2574S2432N32 : Budget r2574Packed 2574 r2574Den 2432 32 147 := @join r2574Packed 2574 r2574Den 2432 16 16 82 65 r2574G152 r2574G153
private theorem r2574S2464N32 : Budget r2574Packed 2574 r2574Den 2464 32 114 := @join r2574Packed 2574 r2574Den 2464 16 16 66 48 r2574G154 r2574G155
private theorem r2574S2496N32 : Budget r2574Packed 2574 r2574Den 2496 32 123 := @join r2574Packed 2574 r2574Den 2496 16 16 62 61 r2574G156 r2574G157
private theorem r2574S2528N32 : Budget r2574Packed 2574 r2574Den 2528 32 237 := @join r2574Packed 2574 r2574Den 2528 16 16 86 151 r2574G158 r2574G159
private theorem r2574S2560N32 : Budget r2574Packed 2574 r2574Den 2560 32 394 := @join r2574Packed 2574 r2574Den 2560 16 16 298 96 r2574G160 r2574G161
private theorem r2574S2592N32 : Budget r2574Packed 2574 r2574Den 2592 32 700 := @join r2574Packed 2574 r2574Den 2592 16 16 427 273 r2574G162 r2574G163
private theorem r2574S2624N32 : Budget r2574Packed 2574 r2574Den 2624 32 977 := @join r2574Packed 2574 r2574Den 2624 16 16 242 735 r2574G164 r2574G165
private theorem r2574S2656N32 : Budget r2574Packed 2574 r2574Den 2656 32 1595 := @join r2574Packed 2574 r2574Den 2656 16 16 1248 347 r2574G166 r2574G167
private theorem r2574S2688N20 : Budget r2574Packed 2574 r2574Den 2688 20 15 := @join r2574Packed 2574 r2574Den 2688 16 4 15 0 r2574G168 r2574G169
private theorem r2574S2304N64 : Budget r2574Packed 2574 r2574Den 2304 64 4 := @join r2574Packed 2574 r2574Den 2304 32 32 2 2 r2574S2304N32 r2574S2336N32
private theorem r2574S2368N64 : Budget r2574Packed 2574 r2574Den 2368 64 376 := @join r2574Packed 2574 r2574Den 2368 32 32 206 170 r2574S2368N32 r2574S2400N32
private theorem r2574S2432N64 : Budget r2574Packed 2574 r2574Den 2432 64 261 := @join r2574Packed 2574 r2574Den 2432 32 32 147 114 r2574S2432N32 r2574S2464N32
private theorem r2574S2496N64 : Budget r2574Packed 2574 r2574Den 2496 64 360 := @join r2574Packed 2574 r2574Den 2496 32 32 123 237 r2574S2496N32 r2574S2528N32
private theorem r2574S2560N64 : Budget r2574Packed 2574 r2574Den 2560 64 1094 := @join r2574Packed 2574 r2574Den 2560 32 32 394 700 r2574S2560N32 r2574S2592N32
private theorem r2574S2624N64 : Budget r2574Packed 2574 r2574Den 2624 64 2572 := @join r2574Packed 2574 r2574Den 2624 32 32 977 1595 r2574S2624N32 r2574S2656N32
private theorem r2574S2304N128 : Budget r2574Packed 2574 r2574Den 2304 128 380 := @join r2574Packed 2574 r2574Den 2304 64 64 4 376 r2574S2304N64 r2574S2368N64
private theorem r2574S2432N128 : Budget r2574Packed 2574 r2574Den 2432 128 621 := @join r2574Packed 2574 r2574Den 2432 64 64 261 360 r2574S2432N64 r2574S2496N64
private theorem r2574S2560N128 : Budget r2574Packed 2574 r2574Den 2560 128 3666 := @join r2574Packed 2574 r2574Den 2560 64 64 1094 2572 r2574S2560N64 r2574S2624N64
private theorem r2574S2304N256 : Budget r2574Packed 2574 r2574Den 2304 256 1001 := @join r2574Packed 2574 r2574Den 2304 128 128 380 621 r2574S2304N128 r2574S2432N128
private theorem r2574S2560N148 : Budget r2574Packed 2574 r2574Den 2560 148 3681 := @join r2574Packed 2574 r2574Den 2560 128 20 3666 15 r2574S2560N128 r2574S2688N20
private theorem r2574S2304N404 : Budget r2574Packed 2574 r2574Den 2304 404 4682 := @join r2574Packed 2574 r2574Den 2304 256 148 1001 3681 r2574S2304N256 r2574S2560N148
theorem r2574Part3 : Budget r2574Packed 2574 r2574Den 2304 404 4682 := r2574S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
