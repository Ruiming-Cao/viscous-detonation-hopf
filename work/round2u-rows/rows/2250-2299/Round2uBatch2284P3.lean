import Round2uBatch2284Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2284G144 : Budget r2284Packed 2284 r2284Den 2304 16 9 := by decide +kernel
private theorem r2284G145 : Budget r2284Packed 2284 r2284Den 2320 16 3 := by decide +kernel
private theorem r2284G146 : Budget r2284Packed 2284 r2284Den 2336 16 4 := by decide +kernel
private theorem r2284G147 : Budget r2284Packed 2284 r2284Den 2352 16 2 := by decide +kernel
private theorem r2284G148 : Budget r2284Packed 2284 r2284Den 2368 16 2 := by decide +kernel
private theorem r2284G149 : Budget r2284Packed 2284 r2284Den 2384 16 1 := by decide +kernel
private theorem r2284G150 : Budget r2284Packed 2284 r2284Den 2400 16 1 := by decide +kernel
private theorem r2284G151 : Budget r2284Packed 2284 r2284Den 2416 16 1 := by decide +kernel
private theorem r2284G152 : Budget r2284Packed 2284 r2284Den 2432 16 1 := by decide +kernel
private theorem r2284G153 : Budget r2284Packed 2284 r2284Den 2448 16 1 := by decide +kernel
private theorem r2284G154 : Budget r2284Packed 2284 r2284Den 2464 16 1 := by decide +kernel
private theorem r2284G155 : Budget r2284Packed 2284 r2284Den 2480 16 1 := by decide +kernel
private theorem r2284G156 : Budget r2284Packed 2284 r2284Den 2496 16 1 := by decide +kernel
private theorem r2284G157 : Budget r2284Packed 2284 r2284Den 2512 16 1 := by decide +kernel
private theorem r2284G158 : Budget r2284Packed 2284 r2284Den 2528 16 1 := by decide +kernel
private theorem r2284G159 : Budget r2284Packed 2284 r2284Den 2544 16 1 := by decide +kernel
private theorem r2284G160 : Budget r2284Packed 2284 r2284Den 2560 16 2 := by decide +kernel
private theorem r2284G161 : Budget r2284Packed 2284 r2284Den 2576 16 1 := by decide +kernel
private theorem r2284G162 : Budget r2284Packed 2284 r2284Den 2592 16 1 := by decide +kernel
private theorem r2284G163 : Budget r2284Packed 2284 r2284Den 2608 16 2 := by decide +kernel
private theorem r2284G164 : Budget r2284Packed 2284 r2284Den 2624 16 3 := by decide +kernel
private theorem r2284G165 : Budget r2284Packed 2284 r2284Den 2640 16 4 := by decide +kernel
private theorem r2284G166 : Budget r2284Packed 2284 r2284Den 2656 16 4 := by decide +kernel
private theorem r2284G167 : Budget r2284Packed 2284 r2284Den 2672 16 5 := by decide +kernel
private theorem r2284G168 : Budget r2284Packed 2284 r2284Den 2688 16 1 := by decide +kernel
private theorem r2284G169 : Budget r2284Packed 2284 r2284Den 2704 4 0 := by decide +kernel
private theorem r2284S2304N32 : Budget r2284Packed 2284 r2284Den 2304 32 12 := @join r2284Packed 2284 r2284Den 2304 16 16 9 3 r2284G144 r2284G145
private theorem r2284S2336N32 : Budget r2284Packed 2284 r2284Den 2336 32 6 := @join r2284Packed 2284 r2284Den 2336 16 16 4 2 r2284G146 r2284G147
private theorem r2284S2368N32 : Budget r2284Packed 2284 r2284Den 2368 32 3 := @join r2284Packed 2284 r2284Den 2368 16 16 2 1 r2284G148 r2284G149
private theorem r2284S2400N32 : Budget r2284Packed 2284 r2284Den 2400 32 2 := @join r2284Packed 2284 r2284Den 2400 16 16 1 1 r2284G150 r2284G151
private theorem r2284S2432N32 : Budget r2284Packed 2284 r2284Den 2432 32 2 := @join r2284Packed 2284 r2284Den 2432 16 16 1 1 r2284G152 r2284G153
private theorem r2284S2464N32 : Budget r2284Packed 2284 r2284Den 2464 32 2 := @join r2284Packed 2284 r2284Den 2464 16 16 1 1 r2284G154 r2284G155
private theorem r2284S2496N32 : Budget r2284Packed 2284 r2284Den 2496 32 2 := @join r2284Packed 2284 r2284Den 2496 16 16 1 1 r2284G156 r2284G157
private theorem r2284S2528N32 : Budget r2284Packed 2284 r2284Den 2528 32 2 := @join r2284Packed 2284 r2284Den 2528 16 16 1 1 r2284G158 r2284G159
private theorem r2284S2560N32 : Budget r2284Packed 2284 r2284Den 2560 32 3 := @join r2284Packed 2284 r2284Den 2560 16 16 2 1 r2284G160 r2284G161
private theorem r2284S2592N32 : Budget r2284Packed 2284 r2284Den 2592 32 3 := @join r2284Packed 2284 r2284Den 2592 16 16 1 2 r2284G162 r2284G163
private theorem r2284S2624N32 : Budget r2284Packed 2284 r2284Den 2624 32 7 := @join r2284Packed 2284 r2284Den 2624 16 16 3 4 r2284G164 r2284G165
private theorem r2284S2656N32 : Budget r2284Packed 2284 r2284Den 2656 32 9 := @join r2284Packed 2284 r2284Den 2656 16 16 4 5 r2284G166 r2284G167
private theorem r2284S2688N20 : Budget r2284Packed 2284 r2284Den 2688 20 1 := @join r2284Packed 2284 r2284Den 2688 16 4 1 0 r2284G168 r2284G169
private theorem r2284S2304N64 : Budget r2284Packed 2284 r2284Den 2304 64 18 := @join r2284Packed 2284 r2284Den 2304 32 32 12 6 r2284S2304N32 r2284S2336N32
private theorem r2284S2368N64 : Budget r2284Packed 2284 r2284Den 2368 64 5 := @join r2284Packed 2284 r2284Den 2368 32 32 3 2 r2284S2368N32 r2284S2400N32
private theorem r2284S2432N64 : Budget r2284Packed 2284 r2284Den 2432 64 4 := @join r2284Packed 2284 r2284Den 2432 32 32 2 2 r2284S2432N32 r2284S2464N32
private theorem r2284S2496N64 : Budget r2284Packed 2284 r2284Den 2496 64 4 := @join r2284Packed 2284 r2284Den 2496 32 32 2 2 r2284S2496N32 r2284S2528N32
private theorem r2284S2560N64 : Budget r2284Packed 2284 r2284Den 2560 64 6 := @join r2284Packed 2284 r2284Den 2560 32 32 3 3 r2284S2560N32 r2284S2592N32
private theorem r2284S2624N64 : Budget r2284Packed 2284 r2284Den 2624 64 16 := @join r2284Packed 2284 r2284Den 2624 32 32 7 9 r2284S2624N32 r2284S2656N32
private theorem r2284S2304N128 : Budget r2284Packed 2284 r2284Den 2304 128 23 := @join r2284Packed 2284 r2284Den 2304 64 64 18 5 r2284S2304N64 r2284S2368N64
private theorem r2284S2432N128 : Budget r2284Packed 2284 r2284Den 2432 128 8 := @join r2284Packed 2284 r2284Den 2432 64 64 4 4 r2284S2432N64 r2284S2496N64
private theorem r2284S2560N128 : Budget r2284Packed 2284 r2284Den 2560 128 22 := @join r2284Packed 2284 r2284Den 2560 64 64 6 16 r2284S2560N64 r2284S2624N64
private theorem r2284S2304N256 : Budget r2284Packed 2284 r2284Den 2304 256 31 := @join r2284Packed 2284 r2284Den 2304 128 128 23 8 r2284S2304N128 r2284S2432N128
private theorem r2284S2560N148 : Budget r2284Packed 2284 r2284Den 2560 148 23 := @join r2284Packed 2284 r2284Den 2560 128 20 22 1 r2284S2560N128 r2284S2688N20
private theorem r2284S2304N404 : Budget r2284Packed 2284 r2284Den 2304 404 54 := @join r2284Packed 2284 r2284Den 2304 256 148 31 23 r2284S2304N256 r2284S2560N148
theorem r2284Part3 : Budget r2284Packed 2284 r2284Den 2304 404 54 := r2284S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
