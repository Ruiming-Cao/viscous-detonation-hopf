import Round2uBatch2158Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2158G144 : Budget r2158Packed 2158 r2158Den 2304 16 1 := by decide +kernel
private theorem r2158G145 : Budget r2158Packed 2158 r2158Den 2320 16 1 := by decide +kernel
private theorem r2158G146 : Budget r2158Packed 2158 r2158Den 2336 16 1 := by decide +kernel
private theorem r2158G147 : Budget r2158Packed 2158 r2158Den 2352 16 1 := by decide +kernel
private theorem r2158G148 : Budget r2158Packed 2158 r2158Den 2368 16 1 := by decide +kernel
private theorem r2158G149 : Budget r2158Packed 2158 r2158Den 2384 16 1 := by decide +kernel
private theorem r2158G150 : Budget r2158Packed 2158 r2158Den 2400 16 1 := by decide +kernel
private theorem r2158G151 : Budget r2158Packed 2158 r2158Den 2416 16 1 := by decide +kernel
private theorem r2158G152 : Budget r2158Packed 2158 r2158Den 2432 16 1 := by decide +kernel
private theorem r2158G153 : Budget r2158Packed 2158 r2158Den 2448 16 1 := by decide +kernel
private theorem r2158G154 : Budget r2158Packed 2158 r2158Den 2464 16 1 := by decide +kernel
private theorem r2158G155 : Budget r2158Packed 2158 r2158Den 2480 16 1 := by decide +kernel
private theorem r2158G156 : Budget r2158Packed 2158 r2158Den 2496 16 1 := by decide +kernel
private theorem r2158G157 : Budget r2158Packed 2158 r2158Den 2512 16 1 := by decide +kernel
private theorem r2158G158 : Budget r2158Packed 2158 r2158Den 2528 16 1 := by decide +kernel
private theorem r2158G159 : Budget r2158Packed 2158 r2158Den 2544 16 1 := by decide +kernel
private theorem r2158G160 : Budget r2158Packed 2158 r2158Den 2560 16 1 := by decide +kernel
private theorem r2158G161 : Budget r2158Packed 2158 r2158Den 2576 16 1 := by decide +kernel
private theorem r2158G162 : Budget r2158Packed 2158 r2158Den 2592 16 1 := by decide +kernel
private theorem r2158G163 : Budget r2158Packed 2158 r2158Den 2608 16 1 := by decide +kernel
private theorem r2158G164 : Budget r2158Packed 2158 r2158Den 2624 16 1 := by decide +kernel
private theorem r2158G165 : Budget r2158Packed 2158 r2158Den 2640 16 1 := by decide +kernel
private theorem r2158G166 : Budget r2158Packed 2158 r2158Den 2656 16 1 := by decide +kernel
private theorem r2158G167 : Budget r2158Packed 2158 r2158Den 2672 16 1 := by decide +kernel
private theorem r2158G168 : Budget r2158Packed 2158 r2158Den 2688 16 1 := by decide +kernel
private theorem r2158G169 : Budget r2158Packed 2158 r2158Den 2704 4 0 := by decide +kernel
private theorem r2158S2304N32 : Budget r2158Packed 2158 r2158Den 2304 32 2 := @join r2158Packed 2158 r2158Den 2304 16 16 1 1 r2158G144 r2158G145
private theorem r2158S2336N32 : Budget r2158Packed 2158 r2158Den 2336 32 2 := @join r2158Packed 2158 r2158Den 2336 16 16 1 1 r2158G146 r2158G147
private theorem r2158S2368N32 : Budget r2158Packed 2158 r2158Den 2368 32 2 := @join r2158Packed 2158 r2158Den 2368 16 16 1 1 r2158G148 r2158G149
private theorem r2158S2400N32 : Budget r2158Packed 2158 r2158Den 2400 32 2 := @join r2158Packed 2158 r2158Den 2400 16 16 1 1 r2158G150 r2158G151
private theorem r2158S2432N32 : Budget r2158Packed 2158 r2158Den 2432 32 2 := @join r2158Packed 2158 r2158Den 2432 16 16 1 1 r2158G152 r2158G153
private theorem r2158S2464N32 : Budget r2158Packed 2158 r2158Den 2464 32 2 := @join r2158Packed 2158 r2158Den 2464 16 16 1 1 r2158G154 r2158G155
private theorem r2158S2496N32 : Budget r2158Packed 2158 r2158Den 2496 32 2 := @join r2158Packed 2158 r2158Den 2496 16 16 1 1 r2158G156 r2158G157
private theorem r2158S2528N32 : Budget r2158Packed 2158 r2158Den 2528 32 2 := @join r2158Packed 2158 r2158Den 2528 16 16 1 1 r2158G158 r2158G159
private theorem r2158S2560N32 : Budget r2158Packed 2158 r2158Den 2560 32 2 := @join r2158Packed 2158 r2158Den 2560 16 16 1 1 r2158G160 r2158G161
private theorem r2158S2592N32 : Budget r2158Packed 2158 r2158Den 2592 32 2 := @join r2158Packed 2158 r2158Den 2592 16 16 1 1 r2158G162 r2158G163
private theorem r2158S2624N32 : Budget r2158Packed 2158 r2158Den 2624 32 2 := @join r2158Packed 2158 r2158Den 2624 16 16 1 1 r2158G164 r2158G165
private theorem r2158S2656N32 : Budget r2158Packed 2158 r2158Den 2656 32 2 := @join r2158Packed 2158 r2158Den 2656 16 16 1 1 r2158G166 r2158G167
private theorem r2158S2688N20 : Budget r2158Packed 2158 r2158Den 2688 20 1 := @join r2158Packed 2158 r2158Den 2688 16 4 1 0 r2158G168 r2158G169
private theorem r2158S2304N64 : Budget r2158Packed 2158 r2158Den 2304 64 4 := @join r2158Packed 2158 r2158Den 2304 32 32 2 2 r2158S2304N32 r2158S2336N32
private theorem r2158S2368N64 : Budget r2158Packed 2158 r2158Den 2368 64 4 := @join r2158Packed 2158 r2158Den 2368 32 32 2 2 r2158S2368N32 r2158S2400N32
private theorem r2158S2432N64 : Budget r2158Packed 2158 r2158Den 2432 64 4 := @join r2158Packed 2158 r2158Den 2432 32 32 2 2 r2158S2432N32 r2158S2464N32
private theorem r2158S2496N64 : Budget r2158Packed 2158 r2158Den 2496 64 4 := @join r2158Packed 2158 r2158Den 2496 32 32 2 2 r2158S2496N32 r2158S2528N32
private theorem r2158S2560N64 : Budget r2158Packed 2158 r2158Den 2560 64 4 := @join r2158Packed 2158 r2158Den 2560 32 32 2 2 r2158S2560N32 r2158S2592N32
private theorem r2158S2624N64 : Budget r2158Packed 2158 r2158Den 2624 64 4 := @join r2158Packed 2158 r2158Den 2624 32 32 2 2 r2158S2624N32 r2158S2656N32
private theorem r2158S2304N128 : Budget r2158Packed 2158 r2158Den 2304 128 8 := @join r2158Packed 2158 r2158Den 2304 64 64 4 4 r2158S2304N64 r2158S2368N64
private theorem r2158S2432N128 : Budget r2158Packed 2158 r2158Den 2432 128 8 := @join r2158Packed 2158 r2158Den 2432 64 64 4 4 r2158S2432N64 r2158S2496N64
private theorem r2158S2560N128 : Budget r2158Packed 2158 r2158Den 2560 128 8 := @join r2158Packed 2158 r2158Den 2560 64 64 4 4 r2158S2560N64 r2158S2624N64
private theorem r2158S2304N256 : Budget r2158Packed 2158 r2158Den 2304 256 16 := @join r2158Packed 2158 r2158Den 2304 128 128 8 8 r2158S2304N128 r2158S2432N128
private theorem r2158S2560N148 : Budget r2158Packed 2158 r2158Den 2560 148 9 := @join r2158Packed 2158 r2158Den 2560 128 20 8 1 r2158S2560N128 r2158S2688N20
private theorem r2158S2304N404 : Budget r2158Packed 2158 r2158Den 2304 404 25 := @join r2158Packed 2158 r2158Den 2304 256 148 16 9 r2158S2304N256 r2158S2560N148
theorem r2158Part3 : Budget r2158Packed 2158 r2158Den 2304 404 25 := r2158S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
