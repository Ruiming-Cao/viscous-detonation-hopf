import Round2uBatch2390Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2390G144 : Budget r2390Packed 2390 r2390Den 2304 16 1 := by decide +kernel
private theorem r2390G145 : Budget r2390Packed 2390 r2390Den 2320 16 1 := by decide +kernel
private theorem r2390G146 : Budget r2390Packed 2390 r2390Den 2336 16 1 := by decide +kernel
private theorem r2390G147 : Budget r2390Packed 2390 r2390Den 2352 16 5 := by decide +kernel
private theorem r2390G148 : Budget r2390Packed 2390 r2390Den 2368 16 19 := by decide +kernel
private theorem r2390G149 : Budget r2390Packed 2390 r2390Den 2384 16 37 := by decide +kernel
private theorem r2390G150 : Budget r2390Packed 2390 r2390Den 2400 16 32 := by decide +kernel
private theorem r2390G151 : Budget r2390Packed 2390 r2390Den 2416 16 19 := by decide +kernel
private theorem r2390G152 : Budget r2390Packed 2390 r2390Den 2432 16 38 := by decide +kernel
private theorem r2390G153 : Budget r2390Packed 2390 r2390Den 2448 16 28 := by decide +kernel
private theorem r2390G154 : Budget r2390Packed 2390 r2390Den 2464 16 27 := by decide +kernel
private theorem r2390G155 : Budget r2390Packed 2390 r2390Den 2480 16 16 := by decide +kernel
private theorem r2390G156 : Budget r2390Packed 2390 r2390Den 2496 16 37 := by decide +kernel
private theorem r2390G157 : Budget r2390Packed 2390 r2390Den 2512 16 36 := by decide +kernel
private theorem r2390G158 : Budget r2390Packed 2390 r2390Den 2528 16 34 := by decide +kernel
private theorem r2390G159 : Budget r2390Packed 2390 r2390Den 2544 16 62 := by decide +kernel
private theorem r2390G160 : Budget r2390Packed 2390 r2390Den 2560 16 32 := by decide +kernel
private theorem r2390G161 : Budget r2390Packed 2390 r2390Den 2576 16 69 := by decide +kernel
private theorem r2390G162 : Budget r2390Packed 2390 r2390Den 2592 16 68 := by decide +kernel
private theorem r2390G163 : Budget r2390Packed 2390 r2390Den 2608 16 131 := by decide +kernel
private theorem r2390G164 : Budget r2390Packed 2390 r2390Den 2624 16 135 := by decide +kernel
private theorem r2390G165 : Budget r2390Packed 2390 r2390Den 2640 16 302 := by decide +kernel
private theorem r2390G166 : Budget r2390Packed 2390 r2390Den 2656 16 197 := by decide +kernel
private theorem r2390G167 : Budget r2390Packed 2390 r2390Den 2672 16 105 := by decide +kernel
private theorem r2390G168 : Budget r2390Packed 2390 r2390Den 2688 16 6 := by decide +kernel
private theorem r2390G169 : Budget r2390Packed 2390 r2390Den 2704 4 0 := by decide +kernel
private theorem r2390S2304N32 : Budget r2390Packed 2390 r2390Den 2304 32 2 := @join r2390Packed 2390 r2390Den 2304 16 16 1 1 r2390G144 r2390G145
private theorem r2390S2336N32 : Budget r2390Packed 2390 r2390Den 2336 32 6 := @join r2390Packed 2390 r2390Den 2336 16 16 1 5 r2390G146 r2390G147
private theorem r2390S2368N32 : Budget r2390Packed 2390 r2390Den 2368 32 56 := @join r2390Packed 2390 r2390Den 2368 16 16 19 37 r2390G148 r2390G149
private theorem r2390S2400N32 : Budget r2390Packed 2390 r2390Den 2400 32 51 := @join r2390Packed 2390 r2390Den 2400 16 16 32 19 r2390G150 r2390G151
private theorem r2390S2432N32 : Budget r2390Packed 2390 r2390Den 2432 32 66 := @join r2390Packed 2390 r2390Den 2432 16 16 38 28 r2390G152 r2390G153
private theorem r2390S2464N32 : Budget r2390Packed 2390 r2390Den 2464 32 43 := @join r2390Packed 2390 r2390Den 2464 16 16 27 16 r2390G154 r2390G155
private theorem r2390S2496N32 : Budget r2390Packed 2390 r2390Den 2496 32 73 := @join r2390Packed 2390 r2390Den 2496 16 16 37 36 r2390G156 r2390G157
private theorem r2390S2528N32 : Budget r2390Packed 2390 r2390Den 2528 32 96 := @join r2390Packed 2390 r2390Den 2528 16 16 34 62 r2390G158 r2390G159
private theorem r2390S2560N32 : Budget r2390Packed 2390 r2390Den 2560 32 101 := @join r2390Packed 2390 r2390Den 2560 16 16 32 69 r2390G160 r2390G161
private theorem r2390S2592N32 : Budget r2390Packed 2390 r2390Den 2592 32 199 := @join r2390Packed 2390 r2390Den 2592 16 16 68 131 r2390G162 r2390G163
private theorem r2390S2624N32 : Budget r2390Packed 2390 r2390Den 2624 32 437 := @join r2390Packed 2390 r2390Den 2624 16 16 135 302 r2390G164 r2390G165
private theorem r2390S2656N32 : Budget r2390Packed 2390 r2390Den 2656 32 302 := @join r2390Packed 2390 r2390Den 2656 16 16 197 105 r2390G166 r2390G167
private theorem r2390S2688N20 : Budget r2390Packed 2390 r2390Den 2688 20 6 := @join r2390Packed 2390 r2390Den 2688 16 4 6 0 r2390G168 r2390G169
private theorem r2390S2304N64 : Budget r2390Packed 2390 r2390Den 2304 64 8 := @join r2390Packed 2390 r2390Den 2304 32 32 2 6 r2390S2304N32 r2390S2336N32
private theorem r2390S2368N64 : Budget r2390Packed 2390 r2390Den 2368 64 107 := @join r2390Packed 2390 r2390Den 2368 32 32 56 51 r2390S2368N32 r2390S2400N32
private theorem r2390S2432N64 : Budget r2390Packed 2390 r2390Den 2432 64 109 := @join r2390Packed 2390 r2390Den 2432 32 32 66 43 r2390S2432N32 r2390S2464N32
private theorem r2390S2496N64 : Budget r2390Packed 2390 r2390Den 2496 64 169 := @join r2390Packed 2390 r2390Den 2496 32 32 73 96 r2390S2496N32 r2390S2528N32
private theorem r2390S2560N64 : Budget r2390Packed 2390 r2390Den 2560 64 300 := @join r2390Packed 2390 r2390Den 2560 32 32 101 199 r2390S2560N32 r2390S2592N32
private theorem r2390S2624N64 : Budget r2390Packed 2390 r2390Den 2624 64 739 := @join r2390Packed 2390 r2390Den 2624 32 32 437 302 r2390S2624N32 r2390S2656N32
private theorem r2390S2304N128 : Budget r2390Packed 2390 r2390Den 2304 128 115 := @join r2390Packed 2390 r2390Den 2304 64 64 8 107 r2390S2304N64 r2390S2368N64
private theorem r2390S2432N128 : Budget r2390Packed 2390 r2390Den 2432 128 278 := @join r2390Packed 2390 r2390Den 2432 64 64 109 169 r2390S2432N64 r2390S2496N64
private theorem r2390S2560N128 : Budget r2390Packed 2390 r2390Den 2560 128 1039 := @join r2390Packed 2390 r2390Den 2560 64 64 300 739 r2390S2560N64 r2390S2624N64
private theorem r2390S2304N256 : Budget r2390Packed 2390 r2390Den 2304 256 393 := @join r2390Packed 2390 r2390Den 2304 128 128 115 278 r2390S2304N128 r2390S2432N128
private theorem r2390S2560N148 : Budget r2390Packed 2390 r2390Den 2560 148 1045 := @join r2390Packed 2390 r2390Den 2560 128 20 1039 6 r2390S2560N128 r2390S2688N20
private theorem r2390S2304N404 : Budget r2390Packed 2390 r2390Den 2304 404 1438 := @join r2390Packed 2390 r2390Den 2304 256 148 393 1045 r2390S2304N256 r2390S2560N148
theorem r2390Part3 : Budget r2390Packed 2390 r2390Den 2304 404 1438 := r2390S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
