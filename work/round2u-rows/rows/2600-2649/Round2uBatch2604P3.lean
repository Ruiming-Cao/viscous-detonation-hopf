import Round2uBatch2604Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2604G144 : Budget r2604Packed 2604 r2604Den 2304 16 1 := by decide +kernel
private theorem r2604G145 : Budget r2604Packed 2604 r2604Den 2320 16 1 := by decide +kernel
private theorem r2604G146 : Budget r2604Packed 2604 r2604Den 2336 16 1 := by decide +kernel
private theorem r2604G147 : Budget r2604Packed 2604 r2604Den 2352 16 1 := by decide +kernel
private theorem r2604G148 : Budget r2604Packed 2604 r2604Den 2368 16 1 := by decide +kernel
private theorem r2604G149 : Budget r2604Packed 2604 r2604Den 2384 16 16 := by decide +kernel
private theorem r2604G150 : Budget r2604Packed 2604 r2604Den 2400 16 9 := by decide +kernel
private theorem r2604G151 : Budget r2604Packed 2604 r2604Den 2416 16 14 := by decide +kernel
private theorem r2604G152 : Budget r2604Packed 2604 r2604Den 2432 16 7 := by decide +kernel
private theorem r2604G153 : Budget r2604Packed 2604 r2604Den 2448 16 9 := by decide +kernel
private theorem r2604G154 : Budget r2604Packed 2604 r2604Den 2464 16 6 := by decide +kernel
private theorem r2604G155 : Budget r2604Packed 2604 r2604Den 2480 16 10 := by decide +kernel
private theorem r2604G156 : Budget r2604Packed 2604 r2604Den 2496 16 8 := by decide +kernel
private theorem r2604G157 : Budget r2604Packed 2604 r2604Den 2512 16 12 := by decide +kernel
private theorem r2604G158 : Budget r2604Packed 2604 r2604Den 2528 16 12 := by decide +kernel
private theorem r2604G159 : Budget r2604Packed 2604 r2604Den 2544 16 22 := by decide +kernel
private theorem r2604G160 : Budget r2604Packed 2604 r2604Den 2560 16 15 := by decide +kernel
private theorem r2604G161 : Budget r2604Packed 2604 r2604Den 2576 16 24 := by decide +kernel
private theorem r2604G162 : Budget r2604Packed 2604 r2604Den 2592 16 18 := by decide +kernel
private theorem r2604G163 : Budget r2604Packed 2604 r2604Den 2608 16 24 := by decide +kernel
private theorem r2604G164 : Budget r2604Packed 2604 r2604Den 2624 16 43 := by decide +kernel
private theorem r2604G165 : Budget r2604Packed 2604 r2604Den 2640 16 52 := by decide +kernel
private theorem r2604G166 : Budget r2604Packed 2604 r2604Den 2656 16 73 := by decide +kernel
private theorem r2604G167 : Budget r2604Packed 2604 r2604Den 2672 16 96 := by decide +kernel
private theorem r2604G168 : Budget r2604Packed 2604 r2604Den 2688 16 2 := by decide +kernel
private theorem r2604G169 : Budget r2604Packed 2604 r2604Den 2704 4 0 := by decide +kernel
private theorem r2604S2304N32 : Budget r2604Packed 2604 r2604Den 2304 32 2 := @join r2604Packed 2604 r2604Den 2304 16 16 1 1 r2604G144 r2604G145
private theorem r2604S2336N32 : Budget r2604Packed 2604 r2604Den 2336 32 2 := @join r2604Packed 2604 r2604Den 2336 16 16 1 1 r2604G146 r2604G147
private theorem r2604S2368N32 : Budget r2604Packed 2604 r2604Den 2368 32 17 := @join r2604Packed 2604 r2604Den 2368 16 16 1 16 r2604G148 r2604G149
private theorem r2604S2400N32 : Budget r2604Packed 2604 r2604Den 2400 32 23 := @join r2604Packed 2604 r2604Den 2400 16 16 9 14 r2604G150 r2604G151
private theorem r2604S2432N32 : Budget r2604Packed 2604 r2604Den 2432 32 16 := @join r2604Packed 2604 r2604Den 2432 16 16 7 9 r2604G152 r2604G153
private theorem r2604S2464N32 : Budget r2604Packed 2604 r2604Den 2464 32 16 := @join r2604Packed 2604 r2604Den 2464 16 16 6 10 r2604G154 r2604G155
private theorem r2604S2496N32 : Budget r2604Packed 2604 r2604Den 2496 32 20 := @join r2604Packed 2604 r2604Den 2496 16 16 8 12 r2604G156 r2604G157
private theorem r2604S2528N32 : Budget r2604Packed 2604 r2604Den 2528 32 34 := @join r2604Packed 2604 r2604Den 2528 16 16 12 22 r2604G158 r2604G159
private theorem r2604S2560N32 : Budget r2604Packed 2604 r2604Den 2560 32 39 := @join r2604Packed 2604 r2604Den 2560 16 16 15 24 r2604G160 r2604G161
private theorem r2604S2592N32 : Budget r2604Packed 2604 r2604Den 2592 32 42 := @join r2604Packed 2604 r2604Den 2592 16 16 18 24 r2604G162 r2604G163
private theorem r2604S2624N32 : Budget r2604Packed 2604 r2604Den 2624 32 95 := @join r2604Packed 2604 r2604Den 2624 16 16 43 52 r2604G164 r2604G165
private theorem r2604S2656N32 : Budget r2604Packed 2604 r2604Den 2656 32 169 := @join r2604Packed 2604 r2604Den 2656 16 16 73 96 r2604G166 r2604G167
private theorem r2604S2688N20 : Budget r2604Packed 2604 r2604Den 2688 20 2 := @join r2604Packed 2604 r2604Den 2688 16 4 2 0 r2604G168 r2604G169
private theorem r2604S2304N64 : Budget r2604Packed 2604 r2604Den 2304 64 4 := @join r2604Packed 2604 r2604Den 2304 32 32 2 2 r2604S2304N32 r2604S2336N32
private theorem r2604S2368N64 : Budget r2604Packed 2604 r2604Den 2368 64 40 := @join r2604Packed 2604 r2604Den 2368 32 32 17 23 r2604S2368N32 r2604S2400N32
private theorem r2604S2432N64 : Budget r2604Packed 2604 r2604Den 2432 64 32 := @join r2604Packed 2604 r2604Den 2432 32 32 16 16 r2604S2432N32 r2604S2464N32
private theorem r2604S2496N64 : Budget r2604Packed 2604 r2604Den 2496 64 54 := @join r2604Packed 2604 r2604Den 2496 32 32 20 34 r2604S2496N32 r2604S2528N32
private theorem r2604S2560N64 : Budget r2604Packed 2604 r2604Den 2560 64 81 := @join r2604Packed 2604 r2604Den 2560 32 32 39 42 r2604S2560N32 r2604S2592N32
private theorem r2604S2624N64 : Budget r2604Packed 2604 r2604Den 2624 64 264 := @join r2604Packed 2604 r2604Den 2624 32 32 95 169 r2604S2624N32 r2604S2656N32
private theorem r2604S2304N128 : Budget r2604Packed 2604 r2604Den 2304 128 44 := @join r2604Packed 2604 r2604Den 2304 64 64 4 40 r2604S2304N64 r2604S2368N64
private theorem r2604S2432N128 : Budget r2604Packed 2604 r2604Den 2432 128 86 := @join r2604Packed 2604 r2604Den 2432 64 64 32 54 r2604S2432N64 r2604S2496N64
private theorem r2604S2560N128 : Budget r2604Packed 2604 r2604Den 2560 128 345 := @join r2604Packed 2604 r2604Den 2560 64 64 81 264 r2604S2560N64 r2604S2624N64
private theorem r2604S2304N256 : Budget r2604Packed 2604 r2604Den 2304 256 130 := @join r2604Packed 2604 r2604Den 2304 128 128 44 86 r2604S2304N128 r2604S2432N128
private theorem r2604S2560N148 : Budget r2604Packed 2604 r2604Den 2560 148 347 := @join r2604Packed 2604 r2604Den 2560 128 20 345 2 r2604S2560N128 r2604S2688N20
private theorem r2604S2304N404 : Budget r2604Packed 2604 r2604Den 2304 404 477 := @join r2604Packed 2604 r2604Den 2304 256 148 130 347 r2604S2304N256 r2604S2560N148
theorem r2604Part3 : Budget r2604Packed 2604 r2604Den 2304 404 477 := r2604S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
