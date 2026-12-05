import Round2uBatch2365Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2365G144 : Budget r2365Packed 2365 r2365Den 2304 16 1 := by decide +kernel
private theorem r2365G145 : Budget r2365Packed 2365 r2365Den 2320 16 1 := by decide +kernel
private theorem r2365G146 : Budget r2365Packed 2365 r2365Den 2336 16 2 := by decide +kernel
private theorem r2365G147 : Budget r2365Packed 2365 r2365Den 2352 16 25 := by decide +kernel
private theorem r2365G148 : Budget r2365Packed 2365 r2365Den 2368 16 13 := by decide +kernel
private theorem r2365G149 : Budget r2365Packed 2365 r2365Den 2384 16 15 := by decide +kernel
private theorem r2365G150 : Budget r2365Packed 2365 r2365Den 2400 16 16 := by decide +kernel
private theorem r2365G151 : Budget r2365Packed 2365 r2365Den 2416 16 11 := by decide +kernel
private theorem r2365G152 : Budget r2365Packed 2365 r2365Den 2432 16 10 := by decide +kernel
private theorem r2365G153 : Budget r2365Packed 2365 r2365Den 2448 16 8 := by decide +kernel
private theorem r2365G154 : Budget r2365Packed 2365 r2365Den 2464 16 5 := by decide +kernel
private theorem r2365G155 : Budget r2365Packed 2365 r2365Den 2480 16 5 := by decide +kernel
private theorem r2365G156 : Budget r2365Packed 2365 r2365Den 2496 16 7 := by decide +kernel
private theorem r2365G157 : Budget r2365Packed 2365 r2365Den 2512 16 8 := by decide +kernel
private theorem r2365G158 : Budget r2365Packed 2365 r2365Den 2528 16 7 := by decide +kernel
private theorem r2365G159 : Budget r2365Packed 2365 r2365Den 2544 16 10 := by decide +kernel
private theorem r2365G160 : Budget r2365Packed 2365 r2365Den 2560 16 17 := by decide +kernel
private theorem r2365G161 : Budget r2365Packed 2365 r2365Den 2576 16 19 := by decide +kernel
private theorem r2365G162 : Budget r2365Packed 2365 r2365Den 2592 16 40 := by decide +kernel
private theorem r2365G163 : Budget r2365Packed 2365 r2365Den 2608 16 67 := by decide +kernel
private theorem r2365G164 : Budget r2365Packed 2365 r2365Den 2624 16 50 := by decide +kernel
private theorem r2365G165 : Budget r2365Packed 2365 r2365Den 2640 16 66 := by decide +kernel
private theorem r2365G166 : Budget r2365Packed 2365 r2365Den 2656 16 84 := by decide +kernel
private theorem r2365G167 : Budget r2365Packed 2365 r2365Den 2672 16 81 := by decide +kernel
private theorem r2365G168 : Budget r2365Packed 2365 r2365Den 2688 16 2 := by decide +kernel
private theorem r2365G169 : Budget r2365Packed 2365 r2365Den 2704 4 0 := by decide +kernel
private theorem r2365S2304N32 : Budget r2365Packed 2365 r2365Den 2304 32 2 := @join r2365Packed 2365 r2365Den 2304 16 16 1 1 r2365G144 r2365G145
private theorem r2365S2336N32 : Budget r2365Packed 2365 r2365Den 2336 32 27 := @join r2365Packed 2365 r2365Den 2336 16 16 2 25 r2365G146 r2365G147
private theorem r2365S2368N32 : Budget r2365Packed 2365 r2365Den 2368 32 28 := @join r2365Packed 2365 r2365Den 2368 16 16 13 15 r2365G148 r2365G149
private theorem r2365S2400N32 : Budget r2365Packed 2365 r2365Den 2400 32 27 := @join r2365Packed 2365 r2365Den 2400 16 16 16 11 r2365G150 r2365G151
private theorem r2365S2432N32 : Budget r2365Packed 2365 r2365Den 2432 32 18 := @join r2365Packed 2365 r2365Den 2432 16 16 10 8 r2365G152 r2365G153
private theorem r2365S2464N32 : Budget r2365Packed 2365 r2365Den 2464 32 10 := @join r2365Packed 2365 r2365Den 2464 16 16 5 5 r2365G154 r2365G155
private theorem r2365S2496N32 : Budget r2365Packed 2365 r2365Den 2496 32 15 := @join r2365Packed 2365 r2365Den 2496 16 16 7 8 r2365G156 r2365G157
private theorem r2365S2528N32 : Budget r2365Packed 2365 r2365Den 2528 32 17 := @join r2365Packed 2365 r2365Den 2528 16 16 7 10 r2365G158 r2365G159
private theorem r2365S2560N32 : Budget r2365Packed 2365 r2365Den 2560 32 36 := @join r2365Packed 2365 r2365Den 2560 16 16 17 19 r2365G160 r2365G161
private theorem r2365S2592N32 : Budget r2365Packed 2365 r2365Den 2592 32 107 := @join r2365Packed 2365 r2365Den 2592 16 16 40 67 r2365G162 r2365G163
private theorem r2365S2624N32 : Budget r2365Packed 2365 r2365Den 2624 32 116 := @join r2365Packed 2365 r2365Den 2624 16 16 50 66 r2365G164 r2365G165
private theorem r2365S2656N32 : Budget r2365Packed 2365 r2365Den 2656 32 165 := @join r2365Packed 2365 r2365Den 2656 16 16 84 81 r2365G166 r2365G167
private theorem r2365S2688N20 : Budget r2365Packed 2365 r2365Den 2688 20 2 := @join r2365Packed 2365 r2365Den 2688 16 4 2 0 r2365G168 r2365G169
private theorem r2365S2304N64 : Budget r2365Packed 2365 r2365Den 2304 64 29 := @join r2365Packed 2365 r2365Den 2304 32 32 2 27 r2365S2304N32 r2365S2336N32
private theorem r2365S2368N64 : Budget r2365Packed 2365 r2365Den 2368 64 55 := @join r2365Packed 2365 r2365Den 2368 32 32 28 27 r2365S2368N32 r2365S2400N32
private theorem r2365S2432N64 : Budget r2365Packed 2365 r2365Den 2432 64 28 := @join r2365Packed 2365 r2365Den 2432 32 32 18 10 r2365S2432N32 r2365S2464N32
private theorem r2365S2496N64 : Budget r2365Packed 2365 r2365Den 2496 64 32 := @join r2365Packed 2365 r2365Den 2496 32 32 15 17 r2365S2496N32 r2365S2528N32
private theorem r2365S2560N64 : Budget r2365Packed 2365 r2365Den 2560 64 143 := @join r2365Packed 2365 r2365Den 2560 32 32 36 107 r2365S2560N32 r2365S2592N32
private theorem r2365S2624N64 : Budget r2365Packed 2365 r2365Den 2624 64 281 := @join r2365Packed 2365 r2365Den 2624 32 32 116 165 r2365S2624N32 r2365S2656N32
private theorem r2365S2304N128 : Budget r2365Packed 2365 r2365Den 2304 128 84 := @join r2365Packed 2365 r2365Den 2304 64 64 29 55 r2365S2304N64 r2365S2368N64
private theorem r2365S2432N128 : Budget r2365Packed 2365 r2365Den 2432 128 60 := @join r2365Packed 2365 r2365Den 2432 64 64 28 32 r2365S2432N64 r2365S2496N64
private theorem r2365S2560N128 : Budget r2365Packed 2365 r2365Den 2560 128 424 := @join r2365Packed 2365 r2365Den 2560 64 64 143 281 r2365S2560N64 r2365S2624N64
private theorem r2365S2304N256 : Budget r2365Packed 2365 r2365Den 2304 256 144 := @join r2365Packed 2365 r2365Den 2304 128 128 84 60 r2365S2304N128 r2365S2432N128
private theorem r2365S2560N148 : Budget r2365Packed 2365 r2365Den 2560 148 426 := @join r2365Packed 2365 r2365Den 2560 128 20 424 2 r2365S2560N128 r2365S2688N20
private theorem r2365S2304N404 : Budget r2365Packed 2365 r2365Den 2304 404 570 := @join r2365Packed 2365 r2365Den 2304 256 148 144 426 r2365S2304N256 r2365S2560N148
theorem r2365Part3 : Budget r2365Packed 2365 r2365Den 2304 404 570 := r2365S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
