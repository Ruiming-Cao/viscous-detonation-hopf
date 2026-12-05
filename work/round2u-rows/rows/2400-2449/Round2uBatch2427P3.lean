import Round2uBatch2427Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2427G144 : Budget r2427Packed 2427 r2427Den 2304 16 1 := by decide +kernel
private theorem r2427G145 : Budget r2427Packed 2427 r2427Den 2320 16 1 := by decide +kernel
private theorem r2427G146 : Budget r2427Packed 2427 r2427Den 2336 16 1 := by decide +kernel
private theorem r2427G147 : Budget r2427Packed 2427 r2427Den 2352 16 1 := by decide +kernel
private theorem r2427G148 : Budget r2427Packed 2427 r2427Den 2368 16 2 := by decide +kernel
private theorem r2427G149 : Budget r2427Packed 2427 r2427Den 2384 16 44 := by decide +kernel
private theorem r2427G150 : Budget r2427Packed 2427 r2427Den 2400 16 27 := by decide +kernel
private theorem r2427G151 : Budget r2427Packed 2427 r2427Den 2416 16 37 := by decide +kernel
private theorem r2427G152 : Budget r2427Packed 2427 r2427Den 2432 16 30 := by decide +kernel
private theorem r2427G153 : Budget r2427Packed 2427 r2427Den 2448 16 14 := by decide +kernel
private theorem r2427G154 : Budget r2427Packed 2427 r2427Den 2464 16 18 := by decide +kernel
private theorem r2427G155 : Budget r2427Packed 2427 r2427Den 2480 16 10 := by decide +kernel
private theorem r2427G156 : Budget r2427Packed 2427 r2427Den 2496 16 23 := by decide +kernel
private theorem r2427G157 : Budget r2427Packed 2427 r2427Den 2512 16 16 := by decide +kernel
private theorem r2427G158 : Budget r2427Packed 2427 r2427Den 2528 16 18 := by decide +kernel
private theorem r2427G159 : Budget r2427Packed 2427 r2427Den 2544 16 37 := by decide +kernel
private theorem r2427G160 : Budget r2427Packed 2427 r2427Den 2560 16 30 := by decide +kernel
private theorem r2427G161 : Budget r2427Packed 2427 r2427Den 2576 16 24 := by decide +kernel
private theorem r2427G162 : Budget r2427Packed 2427 r2427Den 2592 16 58 := by decide +kernel
private theorem r2427G163 : Budget r2427Packed 2427 r2427Den 2608 16 75 := by decide +kernel
private theorem r2427G164 : Budget r2427Packed 2427 r2427Den 2624 16 85 := by decide +kernel
private theorem r2427G165 : Budget r2427Packed 2427 r2427Den 2640 16 196 := by decide +kernel
private theorem r2427G166 : Budget r2427Packed 2427 r2427Den 2656 16 134 := by decide +kernel
private theorem r2427G167 : Budget r2427Packed 2427 r2427Den 2672 16 89 := by decide +kernel
private theorem r2427G168 : Budget r2427Packed 2427 r2427Den 2688 16 4 := by decide +kernel
private theorem r2427G169 : Budget r2427Packed 2427 r2427Den 2704 4 0 := by decide +kernel
private theorem r2427S2304N32 : Budget r2427Packed 2427 r2427Den 2304 32 2 := @join r2427Packed 2427 r2427Den 2304 16 16 1 1 r2427G144 r2427G145
private theorem r2427S2336N32 : Budget r2427Packed 2427 r2427Den 2336 32 2 := @join r2427Packed 2427 r2427Den 2336 16 16 1 1 r2427G146 r2427G147
private theorem r2427S2368N32 : Budget r2427Packed 2427 r2427Den 2368 32 46 := @join r2427Packed 2427 r2427Den 2368 16 16 2 44 r2427G148 r2427G149
private theorem r2427S2400N32 : Budget r2427Packed 2427 r2427Den 2400 32 64 := @join r2427Packed 2427 r2427Den 2400 16 16 27 37 r2427G150 r2427G151
private theorem r2427S2432N32 : Budget r2427Packed 2427 r2427Den 2432 32 44 := @join r2427Packed 2427 r2427Den 2432 16 16 30 14 r2427G152 r2427G153
private theorem r2427S2464N32 : Budget r2427Packed 2427 r2427Den 2464 32 28 := @join r2427Packed 2427 r2427Den 2464 16 16 18 10 r2427G154 r2427G155
private theorem r2427S2496N32 : Budget r2427Packed 2427 r2427Den 2496 32 39 := @join r2427Packed 2427 r2427Den 2496 16 16 23 16 r2427G156 r2427G157
private theorem r2427S2528N32 : Budget r2427Packed 2427 r2427Den 2528 32 55 := @join r2427Packed 2427 r2427Den 2528 16 16 18 37 r2427G158 r2427G159
private theorem r2427S2560N32 : Budget r2427Packed 2427 r2427Den 2560 32 54 := @join r2427Packed 2427 r2427Den 2560 16 16 30 24 r2427G160 r2427G161
private theorem r2427S2592N32 : Budget r2427Packed 2427 r2427Den 2592 32 133 := @join r2427Packed 2427 r2427Den 2592 16 16 58 75 r2427G162 r2427G163
private theorem r2427S2624N32 : Budget r2427Packed 2427 r2427Den 2624 32 281 := @join r2427Packed 2427 r2427Den 2624 16 16 85 196 r2427G164 r2427G165
private theorem r2427S2656N32 : Budget r2427Packed 2427 r2427Den 2656 32 223 := @join r2427Packed 2427 r2427Den 2656 16 16 134 89 r2427G166 r2427G167
private theorem r2427S2688N20 : Budget r2427Packed 2427 r2427Den 2688 20 4 := @join r2427Packed 2427 r2427Den 2688 16 4 4 0 r2427G168 r2427G169
private theorem r2427S2304N64 : Budget r2427Packed 2427 r2427Den 2304 64 4 := @join r2427Packed 2427 r2427Den 2304 32 32 2 2 r2427S2304N32 r2427S2336N32
private theorem r2427S2368N64 : Budget r2427Packed 2427 r2427Den 2368 64 110 := @join r2427Packed 2427 r2427Den 2368 32 32 46 64 r2427S2368N32 r2427S2400N32
private theorem r2427S2432N64 : Budget r2427Packed 2427 r2427Den 2432 64 72 := @join r2427Packed 2427 r2427Den 2432 32 32 44 28 r2427S2432N32 r2427S2464N32
private theorem r2427S2496N64 : Budget r2427Packed 2427 r2427Den 2496 64 94 := @join r2427Packed 2427 r2427Den 2496 32 32 39 55 r2427S2496N32 r2427S2528N32
private theorem r2427S2560N64 : Budget r2427Packed 2427 r2427Den 2560 64 187 := @join r2427Packed 2427 r2427Den 2560 32 32 54 133 r2427S2560N32 r2427S2592N32
private theorem r2427S2624N64 : Budget r2427Packed 2427 r2427Den 2624 64 504 := @join r2427Packed 2427 r2427Den 2624 32 32 281 223 r2427S2624N32 r2427S2656N32
private theorem r2427S2304N128 : Budget r2427Packed 2427 r2427Den 2304 128 114 := @join r2427Packed 2427 r2427Den 2304 64 64 4 110 r2427S2304N64 r2427S2368N64
private theorem r2427S2432N128 : Budget r2427Packed 2427 r2427Den 2432 128 166 := @join r2427Packed 2427 r2427Den 2432 64 64 72 94 r2427S2432N64 r2427S2496N64
private theorem r2427S2560N128 : Budget r2427Packed 2427 r2427Den 2560 128 691 := @join r2427Packed 2427 r2427Den 2560 64 64 187 504 r2427S2560N64 r2427S2624N64
private theorem r2427S2304N256 : Budget r2427Packed 2427 r2427Den 2304 256 280 := @join r2427Packed 2427 r2427Den 2304 128 128 114 166 r2427S2304N128 r2427S2432N128
private theorem r2427S2560N148 : Budget r2427Packed 2427 r2427Den 2560 148 695 := @join r2427Packed 2427 r2427Den 2560 128 20 691 4 r2427S2560N128 r2427S2688N20
private theorem r2427S2304N404 : Budget r2427Packed 2427 r2427Den 2304 404 975 := @join r2427Packed 2427 r2427Den 2304 256 148 280 695 r2427S2304N256 r2427S2560N148
theorem r2427Part3 : Budget r2427Packed 2427 r2427Den 2304 404 975 := r2427S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
