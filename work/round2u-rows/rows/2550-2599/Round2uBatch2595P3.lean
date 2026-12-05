import Round2uBatch2595Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2595G144 : Budget r2595Packed 2595 r2595Den 2304 16 1 := by decide +kernel
private theorem r2595G145 : Budget r2595Packed 2595 r2595Den 2320 16 1 := by decide +kernel
private theorem r2595G146 : Budget r2595Packed 2595 r2595Den 2336 16 1 := by decide +kernel
private theorem r2595G147 : Budget r2595Packed 2595 r2595Den 2352 16 1 := by decide +kernel
private theorem r2595G148 : Budget r2595Packed 2595 r2595Den 2368 16 1 := by decide +kernel
private theorem r2595G149 : Budget r2595Packed 2595 r2595Den 2384 16 9 := by decide +kernel
private theorem r2595G150 : Budget r2595Packed 2595 r2595Den 2400 16 7 := by decide +kernel
private theorem r2595G151 : Budget r2595Packed 2595 r2595Den 2416 16 3 := by decide +kernel
private theorem r2595G152 : Budget r2595Packed 2595 r2595Den 2432 16 5 := by decide +kernel
private theorem r2595G153 : Budget r2595Packed 2595 r2595Den 2448 16 6 := by decide +kernel
private theorem r2595G154 : Budget r2595Packed 2595 r2595Den 2464 16 3 := by decide +kernel
private theorem r2595G155 : Budget r2595Packed 2595 r2595Den 2480 16 5 := by decide +kernel
private theorem r2595G156 : Budget r2595Packed 2595 r2595Den 2496 16 6 := by decide +kernel
private theorem r2595G157 : Budget r2595Packed 2595 r2595Den 2512 16 9 := by decide +kernel
private theorem r2595G158 : Budget r2595Packed 2595 r2595Den 2528 16 28 := by decide +kernel
private theorem r2595G159 : Budget r2595Packed 2595 r2595Den 2544 16 92 := by decide +kernel
private theorem r2595G160 : Budget r2595Packed 2595 r2595Den 2560 16 43 := by decide +kernel
private theorem r2595G161 : Budget r2595Packed 2595 r2595Den 2576 16 123 := by decide +kernel
private theorem r2595G162 : Budget r2595Packed 2595 r2595Den 2592 16 13 := by decide +kernel
private theorem r2595G163 : Budget r2595Packed 2595 r2595Den 2608 16 17 := by decide +kernel
private theorem r2595G164 : Budget r2595Packed 2595 r2595Den 2624 16 12 := by decide +kernel
private theorem r2595G165 : Budget r2595Packed 2595 r2595Den 2640 16 29 := by decide +kernel
private theorem r2595G166 : Budget r2595Packed 2595 r2595Den 2656 16 31 := by decide +kernel
private theorem r2595G167 : Budget r2595Packed 2595 r2595Den 2672 16 38 := by decide +kernel
private theorem r2595G168 : Budget r2595Packed 2595 r2595Den 2688 16 1 := by decide +kernel
private theorem r2595G169 : Budget r2595Packed 2595 r2595Den 2704 4 0 := by decide +kernel
private theorem r2595S2304N32 : Budget r2595Packed 2595 r2595Den 2304 32 2 := @join r2595Packed 2595 r2595Den 2304 16 16 1 1 r2595G144 r2595G145
private theorem r2595S2336N32 : Budget r2595Packed 2595 r2595Den 2336 32 2 := @join r2595Packed 2595 r2595Den 2336 16 16 1 1 r2595G146 r2595G147
private theorem r2595S2368N32 : Budget r2595Packed 2595 r2595Den 2368 32 10 := @join r2595Packed 2595 r2595Den 2368 16 16 1 9 r2595G148 r2595G149
private theorem r2595S2400N32 : Budget r2595Packed 2595 r2595Den 2400 32 10 := @join r2595Packed 2595 r2595Den 2400 16 16 7 3 r2595G150 r2595G151
private theorem r2595S2432N32 : Budget r2595Packed 2595 r2595Den 2432 32 11 := @join r2595Packed 2595 r2595Den 2432 16 16 5 6 r2595G152 r2595G153
private theorem r2595S2464N32 : Budget r2595Packed 2595 r2595Den 2464 32 8 := @join r2595Packed 2595 r2595Den 2464 16 16 3 5 r2595G154 r2595G155
private theorem r2595S2496N32 : Budget r2595Packed 2595 r2595Den 2496 32 15 := @join r2595Packed 2595 r2595Den 2496 16 16 6 9 r2595G156 r2595G157
private theorem r2595S2528N32 : Budget r2595Packed 2595 r2595Den 2528 32 120 := @join r2595Packed 2595 r2595Den 2528 16 16 28 92 r2595G158 r2595G159
private theorem r2595S2560N32 : Budget r2595Packed 2595 r2595Den 2560 32 166 := @join r2595Packed 2595 r2595Den 2560 16 16 43 123 r2595G160 r2595G161
private theorem r2595S2592N32 : Budget r2595Packed 2595 r2595Den 2592 32 30 := @join r2595Packed 2595 r2595Den 2592 16 16 13 17 r2595G162 r2595G163
private theorem r2595S2624N32 : Budget r2595Packed 2595 r2595Den 2624 32 41 := @join r2595Packed 2595 r2595Den 2624 16 16 12 29 r2595G164 r2595G165
private theorem r2595S2656N32 : Budget r2595Packed 2595 r2595Den 2656 32 69 := @join r2595Packed 2595 r2595Den 2656 16 16 31 38 r2595G166 r2595G167
private theorem r2595S2688N20 : Budget r2595Packed 2595 r2595Den 2688 20 1 := @join r2595Packed 2595 r2595Den 2688 16 4 1 0 r2595G168 r2595G169
private theorem r2595S2304N64 : Budget r2595Packed 2595 r2595Den 2304 64 4 := @join r2595Packed 2595 r2595Den 2304 32 32 2 2 r2595S2304N32 r2595S2336N32
private theorem r2595S2368N64 : Budget r2595Packed 2595 r2595Den 2368 64 20 := @join r2595Packed 2595 r2595Den 2368 32 32 10 10 r2595S2368N32 r2595S2400N32
private theorem r2595S2432N64 : Budget r2595Packed 2595 r2595Den 2432 64 19 := @join r2595Packed 2595 r2595Den 2432 32 32 11 8 r2595S2432N32 r2595S2464N32
private theorem r2595S2496N64 : Budget r2595Packed 2595 r2595Den 2496 64 135 := @join r2595Packed 2595 r2595Den 2496 32 32 15 120 r2595S2496N32 r2595S2528N32
private theorem r2595S2560N64 : Budget r2595Packed 2595 r2595Den 2560 64 196 := @join r2595Packed 2595 r2595Den 2560 32 32 166 30 r2595S2560N32 r2595S2592N32
private theorem r2595S2624N64 : Budget r2595Packed 2595 r2595Den 2624 64 110 := @join r2595Packed 2595 r2595Den 2624 32 32 41 69 r2595S2624N32 r2595S2656N32
private theorem r2595S2304N128 : Budget r2595Packed 2595 r2595Den 2304 128 24 := @join r2595Packed 2595 r2595Den 2304 64 64 4 20 r2595S2304N64 r2595S2368N64
private theorem r2595S2432N128 : Budget r2595Packed 2595 r2595Den 2432 128 154 := @join r2595Packed 2595 r2595Den 2432 64 64 19 135 r2595S2432N64 r2595S2496N64
private theorem r2595S2560N128 : Budget r2595Packed 2595 r2595Den 2560 128 306 := @join r2595Packed 2595 r2595Den 2560 64 64 196 110 r2595S2560N64 r2595S2624N64
private theorem r2595S2304N256 : Budget r2595Packed 2595 r2595Den 2304 256 178 := @join r2595Packed 2595 r2595Den 2304 128 128 24 154 r2595S2304N128 r2595S2432N128
private theorem r2595S2560N148 : Budget r2595Packed 2595 r2595Den 2560 148 307 := @join r2595Packed 2595 r2595Den 2560 128 20 306 1 r2595S2560N128 r2595S2688N20
private theorem r2595S2304N404 : Budget r2595Packed 2595 r2595Den 2304 404 485 := @join r2595Packed 2595 r2595Den 2304 256 148 178 307 r2595S2304N256 r2595S2560N148
theorem r2595Part3 : Budget r2595Packed 2595 r2595Den 2304 404 485 := r2595S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
