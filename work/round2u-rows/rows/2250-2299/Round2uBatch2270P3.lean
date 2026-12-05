import Round2uBatch2270Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2270G144 : Budget r2270Packed 2270 r2270Den 2304 16 18 := by decide +kernel
private theorem r2270G145 : Budget r2270Packed 2270 r2270Den 2320 16 11 := by decide +kernel
private theorem r2270G146 : Budget r2270Packed 2270 r2270Den 2336 16 8 := by decide +kernel
private theorem r2270G147 : Budget r2270Packed 2270 r2270Den 2352 16 7 := by decide +kernel
private theorem r2270G148 : Budget r2270Packed 2270 r2270Den 2368 16 6 := by decide +kernel
private theorem r2270G149 : Budget r2270Packed 2270 r2270Den 2384 16 2 := by decide +kernel
private theorem r2270G150 : Budget r2270Packed 2270 r2270Den 2400 16 2 := by decide +kernel
private theorem r2270G151 : Budget r2270Packed 2270 r2270Den 2416 16 2 := by decide +kernel
private theorem r2270G152 : Budget r2270Packed 2270 r2270Den 2432 16 2 := by decide +kernel
private theorem r2270G153 : Budget r2270Packed 2270 r2270Den 2448 16 2 := by decide +kernel
private theorem r2270G154 : Budget r2270Packed 2270 r2270Den 2464 16 2 := by decide +kernel
private theorem r2270G155 : Budget r2270Packed 2270 r2270Den 2480 16 2 := by decide +kernel
private theorem r2270G156 : Budget r2270Packed 2270 r2270Den 2496 16 2 := by decide +kernel
private theorem r2270G157 : Budget r2270Packed 2270 r2270Den 2512 16 1 := by decide +kernel
private theorem r2270G158 : Budget r2270Packed 2270 r2270Den 2528 16 2 := by decide +kernel
private theorem r2270G159 : Budget r2270Packed 2270 r2270Den 2544 16 4 := by decide +kernel
private theorem r2270G160 : Budget r2270Packed 2270 r2270Den 2560 16 3 := by decide +kernel
private theorem r2270G161 : Budget r2270Packed 2270 r2270Den 2576 16 3 := by decide +kernel
private theorem r2270G162 : Budget r2270Packed 2270 r2270Den 2592 16 5 := by decide +kernel
private theorem r2270G163 : Budget r2270Packed 2270 r2270Den 2608 16 7 := by decide +kernel
private theorem r2270G164 : Budget r2270Packed 2270 r2270Den 2624 16 6 := by decide +kernel
private theorem r2270G165 : Budget r2270Packed 2270 r2270Den 2640 16 7 := by decide +kernel
private theorem r2270G166 : Budget r2270Packed 2270 r2270Den 2656 16 8 := by decide +kernel
private theorem r2270G167 : Budget r2270Packed 2270 r2270Den 2672 16 14 := by decide +kernel
private theorem r2270G168 : Budget r2270Packed 2270 r2270Den 2688 16 1 := by decide +kernel
private theorem r2270G169 : Budget r2270Packed 2270 r2270Den 2704 4 0 := by decide +kernel
private theorem r2270S2304N32 : Budget r2270Packed 2270 r2270Den 2304 32 29 := @join r2270Packed 2270 r2270Den 2304 16 16 18 11 r2270G144 r2270G145
private theorem r2270S2336N32 : Budget r2270Packed 2270 r2270Den 2336 32 15 := @join r2270Packed 2270 r2270Den 2336 16 16 8 7 r2270G146 r2270G147
private theorem r2270S2368N32 : Budget r2270Packed 2270 r2270Den 2368 32 8 := @join r2270Packed 2270 r2270Den 2368 16 16 6 2 r2270G148 r2270G149
private theorem r2270S2400N32 : Budget r2270Packed 2270 r2270Den 2400 32 4 := @join r2270Packed 2270 r2270Den 2400 16 16 2 2 r2270G150 r2270G151
private theorem r2270S2432N32 : Budget r2270Packed 2270 r2270Den 2432 32 4 := @join r2270Packed 2270 r2270Den 2432 16 16 2 2 r2270G152 r2270G153
private theorem r2270S2464N32 : Budget r2270Packed 2270 r2270Den 2464 32 4 := @join r2270Packed 2270 r2270Den 2464 16 16 2 2 r2270G154 r2270G155
private theorem r2270S2496N32 : Budget r2270Packed 2270 r2270Den 2496 32 3 := @join r2270Packed 2270 r2270Den 2496 16 16 2 1 r2270G156 r2270G157
private theorem r2270S2528N32 : Budget r2270Packed 2270 r2270Den 2528 32 6 := @join r2270Packed 2270 r2270Den 2528 16 16 2 4 r2270G158 r2270G159
private theorem r2270S2560N32 : Budget r2270Packed 2270 r2270Den 2560 32 6 := @join r2270Packed 2270 r2270Den 2560 16 16 3 3 r2270G160 r2270G161
private theorem r2270S2592N32 : Budget r2270Packed 2270 r2270Den 2592 32 12 := @join r2270Packed 2270 r2270Den 2592 16 16 5 7 r2270G162 r2270G163
private theorem r2270S2624N32 : Budget r2270Packed 2270 r2270Den 2624 32 13 := @join r2270Packed 2270 r2270Den 2624 16 16 6 7 r2270G164 r2270G165
private theorem r2270S2656N32 : Budget r2270Packed 2270 r2270Den 2656 32 22 := @join r2270Packed 2270 r2270Den 2656 16 16 8 14 r2270G166 r2270G167
private theorem r2270S2688N20 : Budget r2270Packed 2270 r2270Den 2688 20 1 := @join r2270Packed 2270 r2270Den 2688 16 4 1 0 r2270G168 r2270G169
private theorem r2270S2304N64 : Budget r2270Packed 2270 r2270Den 2304 64 44 := @join r2270Packed 2270 r2270Den 2304 32 32 29 15 r2270S2304N32 r2270S2336N32
private theorem r2270S2368N64 : Budget r2270Packed 2270 r2270Den 2368 64 12 := @join r2270Packed 2270 r2270Den 2368 32 32 8 4 r2270S2368N32 r2270S2400N32
private theorem r2270S2432N64 : Budget r2270Packed 2270 r2270Den 2432 64 8 := @join r2270Packed 2270 r2270Den 2432 32 32 4 4 r2270S2432N32 r2270S2464N32
private theorem r2270S2496N64 : Budget r2270Packed 2270 r2270Den 2496 64 9 := @join r2270Packed 2270 r2270Den 2496 32 32 3 6 r2270S2496N32 r2270S2528N32
private theorem r2270S2560N64 : Budget r2270Packed 2270 r2270Den 2560 64 18 := @join r2270Packed 2270 r2270Den 2560 32 32 6 12 r2270S2560N32 r2270S2592N32
private theorem r2270S2624N64 : Budget r2270Packed 2270 r2270Den 2624 64 35 := @join r2270Packed 2270 r2270Den 2624 32 32 13 22 r2270S2624N32 r2270S2656N32
private theorem r2270S2304N128 : Budget r2270Packed 2270 r2270Den 2304 128 56 := @join r2270Packed 2270 r2270Den 2304 64 64 44 12 r2270S2304N64 r2270S2368N64
private theorem r2270S2432N128 : Budget r2270Packed 2270 r2270Den 2432 128 17 := @join r2270Packed 2270 r2270Den 2432 64 64 8 9 r2270S2432N64 r2270S2496N64
private theorem r2270S2560N128 : Budget r2270Packed 2270 r2270Den 2560 128 53 := @join r2270Packed 2270 r2270Den 2560 64 64 18 35 r2270S2560N64 r2270S2624N64
private theorem r2270S2304N256 : Budget r2270Packed 2270 r2270Den 2304 256 73 := @join r2270Packed 2270 r2270Den 2304 128 128 56 17 r2270S2304N128 r2270S2432N128
private theorem r2270S2560N148 : Budget r2270Packed 2270 r2270Den 2560 148 54 := @join r2270Packed 2270 r2270Den 2560 128 20 53 1 r2270S2560N128 r2270S2688N20
private theorem r2270S2304N404 : Budget r2270Packed 2270 r2270Den 2304 404 127 := @join r2270Packed 2270 r2270Den 2304 256 148 73 54 r2270S2304N256 r2270S2560N148
theorem r2270Part3 : Budget r2270Packed 2270 r2270Den 2304 404 127 := r2270S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
