import Round2uBatch2328Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2328G144 : Budget r2328Packed 2328 r2328Den 2304 16 1 := by decide +kernel
private theorem r2328G145 : Budget r2328Packed 2328 r2328Den 2320 16 7 := by decide +kernel
private theorem r2328G146 : Budget r2328Packed 2328 r2328Den 2336 16 11 := by decide +kernel
private theorem r2328G147 : Budget r2328Packed 2328 r2328Den 2352 16 8 := by decide +kernel
private theorem r2328G148 : Budget r2328Packed 2328 r2328Den 2368 16 8 := by decide +kernel
private theorem r2328G149 : Budget r2328Packed 2328 r2328Den 2384 16 3 := by decide +kernel
private theorem r2328G150 : Budget r2328Packed 2328 r2328Den 2400 16 3 := by decide +kernel
private theorem r2328G151 : Budget r2328Packed 2328 r2328Den 2416 16 2 := by decide +kernel
private theorem r2328G152 : Budget r2328Packed 2328 r2328Den 2432 16 2 := by decide +kernel
private theorem r2328G153 : Budget r2328Packed 2328 r2328Den 2448 16 3 := by decide +kernel
private theorem r2328G154 : Budget r2328Packed 2328 r2328Den 2464 16 2 := by decide +kernel
private theorem r2328G155 : Budget r2328Packed 2328 r2328Den 2480 16 1 := by decide +kernel
private theorem r2328G156 : Budget r2328Packed 2328 r2328Den 2496 16 2 := by decide +kernel
private theorem r2328G157 : Budget r2328Packed 2328 r2328Den 2512 16 2 := by decide +kernel
private theorem r2328G158 : Budget r2328Packed 2328 r2328Den 2528 16 3 := by decide +kernel
private theorem r2328G159 : Budget r2328Packed 2328 r2328Den 2544 16 3 := by decide +kernel
private theorem r2328G160 : Budget r2328Packed 2328 r2328Den 2560 16 2 := by decide +kernel
private theorem r2328G161 : Budget r2328Packed 2328 r2328Den 2576 16 8 := by decide +kernel
private theorem r2328G162 : Budget r2328Packed 2328 r2328Den 2592 16 6 := by decide +kernel
private theorem r2328G163 : Budget r2328Packed 2328 r2328Den 2608 16 8 := by decide +kernel
private theorem r2328G164 : Budget r2328Packed 2328 r2328Den 2624 16 5 := by decide +kernel
private theorem r2328G165 : Budget r2328Packed 2328 r2328Den 2640 16 5 := by decide +kernel
private theorem r2328G166 : Budget r2328Packed 2328 r2328Den 2656 16 13 := by decide +kernel
private theorem r2328G167 : Budget r2328Packed 2328 r2328Den 2672 16 14 := by decide +kernel
private theorem r2328G168 : Budget r2328Packed 2328 r2328Den 2688 16 1 := by decide +kernel
private theorem r2328G169 : Budget r2328Packed 2328 r2328Den 2704 4 0 := by decide +kernel
private theorem r2328S2304N32 : Budget r2328Packed 2328 r2328Den 2304 32 8 := @join r2328Packed 2328 r2328Den 2304 16 16 1 7 r2328G144 r2328G145
private theorem r2328S2336N32 : Budget r2328Packed 2328 r2328Den 2336 32 19 := @join r2328Packed 2328 r2328Den 2336 16 16 11 8 r2328G146 r2328G147
private theorem r2328S2368N32 : Budget r2328Packed 2328 r2328Den 2368 32 11 := @join r2328Packed 2328 r2328Den 2368 16 16 8 3 r2328G148 r2328G149
private theorem r2328S2400N32 : Budget r2328Packed 2328 r2328Den 2400 32 5 := @join r2328Packed 2328 r2328Den 2400 16 16 3 2 r2328G150 r2328G151
private theorem r2328S2432N32 : Budget r2328Packed 2328 r2328Den 2432 32 5 := @join r2328Packed 2328 r2328Den 2432 16 16 2 3 r2328G152 r2328G153
private theorem r2328S2464N32 : Budget r2328Packed 2328 r2328Den 2464 32 3 := @join r2328Packed 2328 r2328Den 2464 16 16 2 1 r2328G154 r2328G155
private theorem r2328S2496N32 : Budget r2328Packed 2328 r2328Den 2496 32 4 := @join r2328Packed 2328 r2328Den 2496 16 16 2 2 r2328G156 r2328G157
private theorem r2328S2528N32 : Budget r2328Packed 2328 r2328Den 2528 32 6 := @join r2328Packed 2328 r2328Den 2528 16 16 3 3 r2328G158 r2328G159
private theorem r2328S2560N32 : Budget r2328Packed 2328 r2328Den 2560 32 10 := @join r2328Packed 2328 r2328Den 2560 16 16 2 8 r2328G160 r2328G161
private theorem r2328S2592N32 : Budget r2328Packed 2328 r2328Den 2592 32 14 := @join r2328Packed 2328 r2328Den 2592 16 16 6 8 r2328G162 r2328G163
private theorem r2328S2624N32 : Budget r2328Packed 2328 r2328Den 2624 32 10 := @join r2328Packed 2328 r2328Den 2624 16 16 5 5 r2328G164 r2328G165
private theorem r2328S2656N32 : Budget r2328Packed 2328 r2328Den 2656 32 27 := @join r2328Packed 2328 r2328Den 2656 16 16 13 14 r2328G166 r2328G167
private theorem r2328S2688N20 : Budget r2328Packed 2328 r2328Den 2688 20 1 := @join r2328Packed 2328 r2328Den 2688 16 4 1 0 r2328G168 r2328G169
private theorem r2328S2304N64 : Budget r2328Packed 2328 r2328Den 2304 64 27 := @join r2328Packed 2328 r2328Den 2304 32 32 8 19 r2328S2304N32 r2328S2336N32
private theorem r2328S2368N64 : Budget r2328Packed 2328 r2328Den 2368 64 16 := @join r2328Packed 2328 r2328Den 2368 32 32 11 5 r2328S2368N32 r2328S2400N32
private theorem r2328S2432N64 : Budget r2328Packed 2328 r2328Den 2432 64 8 := @join r2328Packed 2328 r2328Den 2432 32 32 5 3 r2328S2432N32 r2328S2464N32
private theorem r2328S2496N64 : Budget r2328Packed 2328 r2328Den 2496 64 10 := @join r2328Packed 2328 r2328Den 2496 32 32 4 6 r2328S2496N32 r2328S2528N32
private theorem r2328S2560N64 : Budget r2328Packed 2328 r2328Den 2560 64 24 := @join r2328Packed 2328 r2328Den 2560 32 32 10 14 r2328S2560N32 r2328S2592N32
private theorem r2328S2624N64 : Budget r2328Packed 2328 r2328Den 2624 64 37 := @join r2328Packed 2328 r2328Den 2624 32 32 10 27 r2328S2624N32 r2328S2656N32
private theorem r2328S2304N128 : Budget r2328Packed 2328 r2328Den 2304 128 43 := @join r2328Packed 2328 r2328Den 2304 64 64 27 16 r2328S2304N64 r2328S2368N64
private theorem r2328S2432N128 : Budget r2328Packed 2328 r2328Den 2432 128 18 := @join r2328Packed 2328 r2328Den 2432 64 64 8 10 r2328S2432N64 r2328S2496N64
private theorem r2328S2560N128 : Budget r2328Packed 2328 r2328Den 2560 128 61 := @join r2328Packed 2328 r2328Den 2560 64 64 24 37 r2328S2560N64 r2328S2624N64
private theorem r2328S2304N256 : Budget r2328Packed 2328 r2328Den 2304 256 61 := @join r2328Packed 2328 r2328Den 2304 128 128 43 18 r2328S2304N128 r2328S2432N128
private theorem r2328S2560N148 : Budget r2328Packed 2328 r2328Den 2560 148 62 := @join r2328Packed 2328 r2328Den 2560 128 20 61 1 r2328S2560N128 r2328S2688N20
private theorem r2328S2304N404 : Budget r2328Packed 2328 r2328Den 2304 404 123 := @join r2328Packed 2328 r2328Den 2304 256 148 61 62 r2328S2304N256 r2328S2560N148
theorem r2328Part3 : Budget r2328Packed 2328 r2328Den 2304 404 123 := r2328S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
