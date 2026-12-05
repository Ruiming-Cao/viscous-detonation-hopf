import Round2uBatch2273Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2273G144 : Budget r2273Packed 2273 r2273Den 2304 16 6 := by decide +kernel
private theorem r2273G145 : Budget r2273Packed 2273 r2273Den 2320 16 9 := by decide +kernel
private theorem r2273G146 : Budget r2273Packed 2273 r2273Den 2336 16 5 := by decide +kernel
private theorem r2273G147 : Budget r2273Packed 2273 r2273Den 2352 16 4 := by decide +kernel
private theorem r2273G148 : Budget r2273Packed 2273 r2273Den 2368 16 2 := by decide +kernel
private theorem r2273G149 : Budget r2273Packed 2273 r2273Den 2384 16 2 := by decide +kernel
private theorem r2273G150 : Budget r2273Packed 2273 r2273Den 2400 16 2 := by decide +kernel
private theorem r2273G151 : Budget r2273Packed 2273 r2273Den 2416 16 1 := by decide +kernel
private theorem r2273G152 : Budget r2273Packed 2273 r2273Den 2432 16 1 := by decide +kernel
private theorem r2273G153 : Budget r2273Packed 2273 r2273Den 2448 16 1 := by decide +kernel
private theorem r2273G154 : Budget r2273Packed 2273 r2273Den 2464 16 1 := by decide +kernel
private theorem r2273G155 : Budget r2273Packed 2273 r2273Den 2480 16 1 := by decide +kernel
private theorem r2273G156 : Budget r2273Packed 2273 r2273Den 2496 16 1 := by decide +kernel
private theorem r2273G157 : Budget r2273Packed 2273 r2273Den 2512 16 1 := by decide +kernel
private theorem r2273G158 : Budget r2273Packed 2273 r2273Den 2528 16 2 := by decide +kernel
private theorem r2273G159 : Budget r2273Packed 2273 r2273Den 2544 16 2 := by decide +kernel
private theorem r2273G160 : Budget r2273Packed 2273 r2273Den 2560 16 3 := by decide +kernel
private theorem r2273G161 : Budget r2273Packed 2273 r2273Den 2576 16 3 := by decide +kernel
private theorem r2273G162 : Budget r2273Packed 2273 r2273Den 2592 16 4 := by decide +kernel
private theorem r2273G163 : Budget r2273Packed 2273 r2273Den 2608 16 5 := by decide +kernel
private theorem r2273G164 : Budget r2273Packed 2273 r2273Den 2624 16 5 := by decide +kernel
private theorem r2273G165 : Budget r2273Packed 2273 r2273Den 2640 16 5 := by decide +kernel
private theorem r2273G166 : Budget r2273Packed 2273 r2273Den 2656 16 7 := by decide +kernel
private theorem r2273G167 : Budget r2273Packed 2273 r2273Den 2672 16 9 := by decide +kernel
private theorem r2273G168 : Budget r2273Packed 2273 r2273Den 2688 16 1 := by decide +kernel
private theorem r2273G169 : Budget r2273Packed 2273 r2273Den 2704 4 0 := by decide +kernel
private theorem r2273S2304N32 : Budget r2273Packed 2273 r2273Den 2304 32 15 := @join r2273Packed 2273 r2273Den 2304 16 16 6 9 r2273G144 r2273G145
private theorem r2273S2336N32 : Budget r2273Packed 2273 r2273Den 2336 32 9 := @join r2273Packed 2273 r2273Den 2336 16 16 5 4 r2273G146 r2273G147
private theorem r2273S2368N32 : Budget r2273Packed 2273 r2273Den 2368 32 4 := @join r2273Packed 2273 r2273Den 2368 16 16 2 2 r2273G148 r2273G149
private theorem r2273S2400N32 : Budget r2273Packed 2273 r2273Den 2400 32 3 := @join r2273Packed 2273 r2273Den 2400 16 16 2 1 r2273G150 r2273G151
private theorem r2273S2432N32 : Budget r2273Packed 2273 r2273Den 2432 32 2 := @join r2273Packed 2273 r2273Den 2432 16 16 1 1 r2273G152 r2273G153
private theorem r2273S2464N32 : Budget r2273Packed 2273 r2273Den 2464 32 2 := @join r2273Packed 2273 r2273Den 2464 16 16 1 1 r2273G154 r2273G155
private theorem r2273S2496N32 : Budget r2273Packed 2273 r2273Den 2496 32 2 := @join r2273Packed 2273 r2273Den 2496 16 16 1 1 r2273G156 r2273G157
private theorem r2273S2528N32 : Budget r2273Packed 2273 r2273Den 2528 32 4 := @join r2273Packed 2273 r2273Den 2528 16 16 2 2 r2273G158 r2273G159
private theorem r2273S2560N32 : Budget r2273Packed 2273 r2273Den 2560 32 6 := @join r2273Packed 2273 r2273Den 2560 16 16 3 3 r2273G160 r2273G161
private theorem r2273S2592N32 : Budget r2273Packed 2273 r2273Den 2592 32 9 := @join r2273Packed 2273 r2273Den 2592 16 16 4 5 r2273G162 r2273G163
private theorem r2273S2624N32 : Budget r2273Packed 2273 r2273Den 2624 32 10 := @join r2273Packed 2273 r2273Den 2624 16 16 5 5 r2273G164 r2273G165
private theorem r2273S2656N32 : Budget r2273Packed 2273 r2273Den 2656 32 16 := @join r2273Packed 2273 r2273Den 2656 16 16 7 9 r2273G166 r2273G167
private theorem r2273S2688N20 : Budget r2273Packed 2273 r2273Den 2688 20 1 := @join r2273Packed 2273 r2273Den 2688 16 4 1 0 r2273G168 r2273G169
private theorem r2273S2304N64 : Budget r2273Packed 2273 r2273Den 2304 64 24 := @join r2273Packed 2273 r2273Den 2304 32 32 15 9 r2273S2304N32 r2273S2336N32
private theorem r2273S2368N64 : Budget r2273Packed 2273 r2273Den 2368 64 7 := @join r2273Packed 2273 r2273Den 2368 32 32 4 3 r2273S2368N32 r2273S2400N32
private theorem r2273S2432N64 : Budget r2273Packed 2273 r2273Den 2432 64 4 := @join r2273Packed 2273 r2273Den 2432 32 32 2 2 r2273S2432N32 r2273S2464N32
private theorem r2273S2496N64 : Budget r2273Packed 2273 r2273Den 2496 64 6 := @join r2273Packed 2273 r2273Den 2496 32 32 2 4 r2273S2496N32 r2273S2528N32
private theorem r2273S2560N64 : Budget r2273Packed 2273 r2273Den 2560 64 15 := @join r2273Packed 2273 r2273Den 2560 32 32 6 9 r2273S2560N32 r2273S2592N32
private theorem r2273S2624N64 : Budget r2273Packed 2273 r2273Den 2624 64 26 := @join r2273Packed 2273 r2273Den 2624 32 32 10 16 r2273S2624N32 r2273S2656N32
private theorem r2273S2304N128 : Budget r2273Packed 2273 r2273Den 2304 128 31 := @join r2273Packed 2273 r2273Den 2304 64 64 24 7 r2273S2304N64 r2273S2368N64
private theorem r2273S2432N128 : Budget r2273Packed 2273 r2273Den 2432 128 10 := @join r2273Packed 2273 r2273Den 2432 64 64 4 6 r2273S2432N64 r2273S2496N64
private theorem r2273S2560N128 : Budget r2273Packed 2273 r2273Den 2560 128 41 := @join r2273Packed 2273 r2273Den 2560 64 64 15 26 r2273S2560N64 r2273S2624N64
private theorem r2273S2304N256 : Budget r2273Packed 2273 r2273Den 2304 256 41 := @join r2273Packed 2273 r2273Den 2304 128 128 31 10 r2273S2304N128 r2273S2432N128
private theorem r2273S2560N148 : Budget r2273Packed 2273 r2273Den 2560 148 42 := @join r2273Packed 2273 r2273Den 2560 128 20 41 1 r2273S2560N128 r2273S2688N20
private theorem r2273S2304N404 : Budget r2273Packed 2273 r2273Den 2304 404 83 := @join r2273Packed 2273 r2273Den 2304 256 148 41 42 r2273S2304N256 r2273S2560N148
theorem r2273Part3 : Budget r2273Packed 2273 r2273Den 2304 404 83 := r2273S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
