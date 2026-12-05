import Round2uBatch1284Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1284G144 : Budget r1284Packed 1284 r1284Den 2304 16 1 := by decide +kernel
private theorem r1284G145 : Budget r1284Packed 1284 r1284Den 2320 16 1 := by decide +kernel
private theorem r1284G146 : Budget r1284Packed 1284 r1284Den 2336 16 1 := by decide +kernel
private theorem r1284G147 : Budget r1284Packed 1284 r1284Den 2352 16 1 := by decide +kernel
private theorem r1284G148 : Budget r1284Packed 1284 r1284Den 2368 16 1 := by decide +kernel
private theorem r1284G149 : Budget r1284Packed 1284 r1284Den 2384 16 1 := by decide +kernel
private theorem r1284G150 : Budget r1284Packed 1284 r1284Den 2400 16 1 := by decide +kernel
private theorem r1284G151 : Budget r1284Packed 1284 r1284Den 2416 16 1 := by decide +kernel
private theorem r1284G152 : Budget r1284Packed 1284 r1284Den 2432 16 1 := by decide +kernel
private theorem r1284G153 : Budget r1284Packed 1284 r1284Den 2448 16 1 := by decide +kernel
private theorem r1284G154 : Budget r1284Packed 1284 r1284Den 2464 16 1 := by decide +kernel
private theorem r1284G155 : Budget r1284Packed 1284 r1284Den 2480 16 1 := by decide +kernel
private theorem r1284G156 : Budget r1284Packed 1284 r1284Den 2496 16 1 := by decide +kernel
private theorem r1284G157 : Budget r1284Packed 1284 r1284Den 2512 16 1 := by decide +kernel
private theorem r1284G158 : Budget r1284Packed 1284 r1284Den 2528 16 1 := by decide +kernel
private theorem r1284G159 : Budget r1284Packed 1284 r1284Den 2544 16 1 := by decide +kernel
private theorem r1284G160 : Budget r1284Packed 1284 r1284Den 2560 16 1 := by decide +kernel
private theorem r1284G161 : Budget r1284Packed 1284 r1284Den 2576 16 1 := by decide +kernel
private theorem r1284G162 : Budget r1284Packed 1284 r1284Den 2592 16 1 := by decide +kernel
private theorem r1284G163 : Budget r1284Packed 1284 r1284Den 2608 16 1 := by decide +kernel
private theorem r1284G164 : Budget r1284Packed 1284 r1284Den 2624 16 1 := by decide +kernel
private theorem r1284G165 : Budget r1284Packed 1284 r1284Den 2640 16 1 := by decide +kernel
private theorem r1284G166 : Budget r1284Packed 1284 r1284Den 2656 16 1 := by decide +kernel
private theorem r1284G167 : Budget r1284Packed 1284 r1284Den 2672 16 1 := by decide +kernel
private theorem r1284G168 : Budget r1284Packed 1284 r1284Den 2688 16 1 := by decide +kernel
private theorem r1284G169 : Budget r1284Packed 1284 r1284Den 2704 4 0 := by decide +kernel
private theorem r1284S2304N32 : Budget r1284Packed 1284 r1284Den 2304 32 2 := @join r1284Packed 1284 r1284Den 2304 16 16 1 1 r1284G144 r1284G145
private theorem r1284S2336N32 : Budget r1284Packed 1284 r1284Den 2336 32 2 := @join r1284Packed 1284 r1284Den 2336 16 16 1 1 r1284G146 r1284G147
private theorem r1284S2368N32 : Budget r1284Packed 1284 r1284Den 2368 32 2 := @join r1284Packed 1284 r1284Den 2368 16 16 1 1 r1284G148 r1284G149
private theorem r1284S2400N32 : Budget r1284Packed 1284 r1284Den 2400 32 2 := @join r1284Packed 1284 r1284Den 2400 16 16 1 1 r1284G150 r1284G151
private theorem r1284S2432N32 : Budget r1284Packed 1284 r1284Den 2432 32 2 := @join r1284Packed 1284 r1284Den 2432 16 16 1 1 r1284G152 r1284G153
private theorem r1284S2464N32 : Budget r1284Packed 1284 r1284Den 2464 32 2 := @join r1284Packed 1284 r1284Den 2464 16 16 1 1 r1284G154 r1284G155
private theorem r1284S2496N32 : Budget r1284Packed 1284 r1284Den 2496 32 2 := @join r1284Packed 1284 r1284Den 2496 16 16 1 1 r1284G156 r1284G157
private theorem r1284S2528N32 : Budget r1284Packed 1284 r1284Den 2528 32 2 := @join r1284Packed 1284 r1284Den 2528 16 16 1 1 r1284G158 r1284G159
private theorem r1284S2560N32 : Budget r1284Packed 1284 r1284Den 2560 32 2 := @join r1284Packed 1284 r1284Den 2560 16 16 1 1 r1284G160 r1284G161
private theorem r1284S2592N32 : Budget r1284Packed 1284 r1284Den 2592 32 2 := @join r1284Packed 1284 r1284Den 2592 16 16 1 1 r1284G162 r1284G163
private theorem r1284S2624N32 : Budget r1284Packed 1284 r1284Den 2624 32 2 := @join r1284Packed 1284 r1284Den 2624 16 16 1 1 r1284G164 r1284G165
private theorem r1284S2656N32 : Budget r1284Packed 1284 r1284Den 2656 32 2 := @join r1284Packed 1284 r1284Den 2656 16 16 1 1 r1284G166 r1284G167
private theorem r1284S2688N20 : Budget r1284Packed 1284 r1284Den 2688 20 1 := @join r1284Packed 1284 r1284Den 2688 16 4 1 0 r1284G168 r1284G169
private theorem r1284S2304N64 : Budget r1284Packed 1284 r1284Den 2304 64 4 := @join r1284Packed 1284 r1284Den 2304 32 32 2 2 r1284S2304N32 r1284S2336N32
private theorem r1284S2368N64 : Budget r1284Packed 1284 r1284Den 2368 64 4 := @join r1284Packed 1284 r1284Den 2368 32 32 2 2 r1284S2368N32 r1284S2400N32
private theorem r1284S2432N64 : Budget r1284Packed 1284 r1284Den 2432 64 4 := @join r1284Packed 1284 r1284Den 2432 32 32 2 2 r1284S2432N32 r1284S2464N32
private theorem r1284S2496N64 : Budget r1284Packed 1284 r1284Den 2496 64 4 := @join r1284Packed 1284 r1284Den 2496 32 32 2 2 r1284S2496N32 r1284S2528N32
private theorem r1284S2560N64 : Budget r1284Packed 1284 r1284Den 2560 64 4 := @join r1284Packed 1284 r1284Den 2560 32 32 2 2 r1284S2560N32 r1284S2592N32
private theorem r1284S2624N64 : Budget r1284Packed 1284 r1284Den 2624 64 4 := @join r1284Packed 1284 r1284Den 2624 32 32 2 2 r1284S2624N32 r1284S2656N32
private theorem r1284S2304N128 : Budget r1284Packed 1284 r1284Den 2304 128 8 := @join r1284Packed 1284 r1284Den 2304 64 64 4 4 r1284S2304N64 r1284S2368N64
private theorem r1284S2432N128 : Budget r1284Packed 1284 r1284Den 2432 128 8 := @join r1284Packed 1284 r1284Den 2432 64 64 4 4 r1284S2432N64 r1284S2496N64
private theorem r1284S2560N128 : Budget r1284Packed 1284 r1284Den 2560 128 8 := @join r1284Packed 1284 r1284Den 2560 64 64 4 4 r1284S2560N64 r1284S2624N64
private theorem r1284S2304N256 : Budget r1284Packed 1284 r1284Den 2304 256 16 := @join r1284Packed 1284 r1284Den 2304 128 128 8 8 r1284S2304N128 r1284S2432N128
private theorem r1284S2560N148 : Budget r1284Packed 1284 r1284Den 2560 148 9 := @join r1284Packed 1284 r1284Den 2560 128 20 8 1 r1284S2560N128 r1284S2688N20
private theorem r1284S2304N404 : Budget r1284Packed 1284 r1284Den 2304 404 25 := @join r1284Packed 1284 r1284Den 2304 256 148 16 9 r1284S2304N256 r1284S2560N148
theorem r1284Part3 : Budget r1284Packed 1284 r1284Den 2304 404 25 := r1284S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
