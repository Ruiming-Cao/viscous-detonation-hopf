import Round2uBatch1328Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1328G144 : Budget r1328Packed 1328 r1328Den 2304 16 1 := by decide +kernel
private theorem r1328G145 : Budget r1328Packed 1328 r1328Den 2320 16 1 := by decide +kernel
private theorem r1328G146 : Budget r1328Packed 1328 r1328Den 2336 16 1 := by decide +kernel
private theorem r1328G147 : Budget r1328Packed 1328 r1328Den 2352 16 1 := by decide +kernel
private theorem r1328G148 : Budget r1328Packed 1328 r1328Den 2368 16 1 := by decide +kernel
private theorem r1328G149 : Budget r1328Packed 1328 r1328Den 2384 16 1 := by decide +kernel
private theorem r1328G150 : Budget r1328Packed 1328 r1328Den 2400 16 1 := by decide +kernel
private theorem r1328G151 : Budget r1328Packed 1328 r1328Den 2416 16 1 := by decide +kernel
private theorem r1328G152 : Budget r1328Packed 1328 r1328Den 2432 16 1 := by decide +kernel
private theorem r1328G153 : Budget r1328Packed 1328 r1328Den 2448 16 1 := by decide +kernel
private theorem r1328G154 : Budget r1328Packed 1328 r1328Den 2464 16 1 := by decide +kernel
private theorem r1328G155 : Budget r1328Packed 1328 r1328Den 2480 16 1 := by decide +kernel
private theorem r1328G156 : Budget r1328Packed 1328 r1328Den 2496 16 1 := by decide +kernel
private theorem r1328G157 : Budget r1328Packed 1328 r1328Den 2512 16 1 := by decide +kernel
private theorem r1328G158 : Budget r1328Packed 1328 r1328Den 2528 16 1 := by decide +kernel
private theorem r1328G159 : Budget r1328Packed 1328 r1328Den 2544 16 1 := by decide +kernel
private theorem r1328G160 : Budget r1328Packed 1328 r1328Den 2560 16 1 := by decide +kernel
private theorem r1328G161 : Budget r1328Packed 1328 r1328Den 2576 16 1 := by decide +kernel
private theorem r1328G162 : Budget r1328Packed 1328 r1328Den 2592 16 1 := by decide +kernel
private theorem r1328G163 : Budget r1328Packed 1328 r1328Den 2608 16 1 := by decide +kernel
private theorem r1328G164 : Budget r1328Packed 1328 r1328Den 2624 16 1 := by decide +kernel
private theorem r1328G165 : Budget r1328Packed 1328 r1328Den 2640 16 1 := by decide +kernel
private theorem r1328G166 : Budget r1328Packed 1328 r1328Den 2656 16 1 := by decide +kernel
private theorem r1328G167 : Budget r1328Packed 1328 r1328Den 2672 16 1 := by decide +kernel
private theorem r1328G168 : Budget r1328Packed 1328 r1328Den 2688 16 1 := by decide +kernel
private theorem r1328G169 : Budget r1328Packed 1328 r1328Den 2704 4 0 := by decide +kernel
private theorem r1328S2304N32 : Budget r1328Packed 1328 r1328Den 2304 32 2 := @join r1328Packed 1328 r1328Den 2304 16 16 1 1 r1328G144 r1328G145
private theorem r1328S2336N32 : Budget r1328Packed 1328 r1328Den 2336 32 2 := @join r1328Packed 1328 r1328Den 2336 16 16 1 1 r1328G146 r1328G147
private theorem r1328S2368N32 : Budget r1328Packed 1328 r1328Den 2368 32 2 := @join r1328Packed 1328 r1328Den 2368 16 16 1 1 r1328G148 r1328G149
private theorem r1328S2400N32 : Budget r1328Packed 1328 r1328Den 2400 32 2 := @join r1328Packed 1328 r1328Den 2400 16 16 1 1 r1328G150 r1328G151
private theorem r1328S2432N32 : Budget r1328Packed 1328 r1328Den 2432 32 2 := @join r1328Packed 1328 r1328Den 2432 16 16 1 1 r1328G152 r1328G153
private theorem r1328S2464N32 : Budget r1328Packed 1328 r1328Den 2464 32 2 := @join r1328Packed 1328 r1328Den 2464 16 16 1 1 r1328G154 r1328G155
private theorem r1328S2496N32 : Budget r1328Packed 1328 r1328Den 2496 32 2 := @join r1328Packed 1328 r1328Den 2496 16 16 1 1 r1328G156 r1328G157
private theorem r1328S2528N32 : Budget r1328Packed 1328 r1328Den 2528 32 2 := @join r1328Packed 1328 r1328Den 2528 16 16 1 1 r1328G158 r1328G159
private theorem r1328S2560N32 : Budget r1328Packed 1328 r1328Den 2560 32 2 := @join r1328Packed 1328 r1328Den 2560 16 16 1 1 r1328G160 r1328G161
private theorem r1328S2592N32 : Budget r1328Packed 1328 r1328Den 2592 32 2 := @join r1328Packed 1328 r1328Den 2592 16 16 1 1 r1328G162 r1328G163
private theorem r1328S2624N32 : Budget r1328Packed 1328 r1328Den 2624 32 2 := @join r1328Packed 1328 r1328Den 2624 16 16 1 1 r1328G164 r1328G165
private theorem r1328S2656N32 : Budget r1328Packed 1328 r1328Den 2656 32 2 := @join r1328Packed 1328 r1328Den 2656 16 16 1 1 r1328G166 r1328G167
private theorem r1328S2688N20 : Budget r1328Packed 1328 r1328Den 2688 20 1 := @join r1328Packed 1328 r1328Den 2688 16 4 1 0 r1328G168 r1328G169
private theorem r1328S2304N64 : Budget r1328Packed 1328 r1328Den 2304 64 4 := @join r1328Packed 1328 r1328Den 2304 32 32 2 2 r1328S2304N32 r1328S2336N32
private theorem r1328S2368N64 : Budget r1328Packed 1328 r1328Den 2368 64 4 := @join r1328Packed 1328 r1328Den 2368 32 32 2 2 r1328S2368N32 r1328S2400N32
private theorem r1328S2432N64 : Budget r1328Packed 1328 r1328Den 2432 64 4 := @join r1328Packed 1328 r1328Den 2432 32 32 2 2 r1328S2432N32 r1328S2464N32
private theorem r1328S2496N64 : Budget r1328Packed 1328 r1328Den 2496 64 4 := @join r1328Packed 1328 r1328Den 2496 32 32 2 2 r1328S2496N32 r1328S2528N32
private theorem r1328S2560N64 : Budget r1328Packed 1328 r1328Den 2560 64 4 := @join r1328Packed 1328 r1328Den 2560 32 32 2 2 r1328S2560N32 r1328S2592N32
private theorem r1328S2624N64 : Budget r1328Packed 1328 r1328Den 2624 64 4 := @join r1328Packed 1328 r1328Den 2624 32 32 2 2 r1328S2624N32 r1328S2656N32
private theorem r1328S2304N128 : Budget r1328Packed 1328 r1328Den 2304 128 8 := @join r1328Packed 1328 r1328Den 2304 64 64 4 4 r1328S2304N64 r1328S2368N64
private theorem r1328S2432N128 : Budget r1328Packed 1328 r1328Den 2432 128 8 := @join r1328Packed 1328 r1328Den 2432 64 64 4 4 r1328S2432N64 r1328S2496N64
private theorem r1328S2560N128 : Budget r1328Packed 1328 r1328Den 2560 128 8 := @join r1328Packed 1328 r1328Den 2560 64 64 4 4 r1328S2560N64 r1328S2624N64
private theorem r1328S2304N256 : Budget r1328Packed 1328 r1328Den 2304 256 16 := @join r1328Packed 1328 r1328Den 2304 128 128 8 8 r1328S2304N128 r1328S2432N128
private theorem r1328S2560N148 : Budget r1328Packed 1328 r1328Den 2560 148 9 := @join r1328Packed 1328 r1328Den 2560 128 20 8 1 r1328S2560N128 r1328S2688N20
private theorem r1328S2304N404 : Budget r1328Packed 1328 r1328Den 2304 404 25 := @join r1328Packed 1328 r1328Den 2304 256 148 16 9 r1328S2304N256 r1328S2560N148
theorem r1328Part3 : Budget r1328Packed 1328 r1328Den 2304 404 25 := r1328S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
