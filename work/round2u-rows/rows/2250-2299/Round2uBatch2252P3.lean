import Round2uBatch2252Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2252G144 : Budget r2252Packed 2252 r2252Den 2304 16 2 := by decide +kernel
private theorem r2252G145 : Budget r2252Packed 2252 r2252Den 2320 16 3 := by decide +kernel
private theorem r2252G146 : Budget r2252Packed 2252 r2252Den 2336 16 2 := by decide +kernel
private theorem r2252G147 : Budget r2252Packed 2252 r2252Den 2352 16 2 := by decide +kernel
private theorem r2252G148 : Budget r2252Packed 2252 r2252Den 2368 16 1 := by decide +kernel
private theorem r2252G149 : Budget r2252Packed 2252 r2252Den 2384 16 1 := by decide +kernel
private theorem r2252G150 : Budget r2252Packed 2252 r2252Den 2400 16 1 := by decide +kernel
private theorem r2252G151 : Budget r2252Packed 2252 r2252Den 2416 16 1 := by decide +kernel
private theorem r2252G152 : Budget r2252Packed 2252 r2252Den 2432 16 1 := by decide +kernel
private theorem r2252G153 : Budget r2252Packed 2252 r2252Den 2448 16 1 := by decide +kernel
private theorem r2252G154 : Budget r2252Packed 2252 r2252Den 2464 16 1 := by decide +kernel
private theorem r2252G155 : Budget r2252Packed 2252 r2252Den 2480 16 1 := by decide +kernel
private theorem r2252G156 : Budget r2252Packed 2252 r2252Den 2496 16 1 := by decide +kernel
private theorem r2252G157 : Budget r2252Packed 2252 r2252Den 2512 16 1 := by decide +kernel
private theorem r2252G158 : Budget r2252Packed 2252 r2252Den 2528 16 1 := by decide +kernel
private theorem r2252G159 : Budget r2252Packed 2252 r2252Den 2544 16 1 := by decide +kernel
private theorem r2252G160 : Budget r2252Packed 2252 r2252Den 2560 16 1 := by decide +kernel
private theorem r2252G161 : Budget r2252Packed 2252 r2252Den 2576 16 1 := by decide +kernel
private theorem r2252G162 : Budget r2252Packed 2252 r2252Den 2592 16 1 := by decide +kernel
private theorem r2252G163 : Budget r2252Packed 2252 r2252Den 2608 16 2 := by decide +kernel
private theorem r2252G164 : Budget r2252Packed 2252 r2252Den 2624 16 1 := by decide +kernel
private theorem r2252G165 : Budget r2252Packed 2252 r2252Den 2640 16 2 := by decide +kernel
private theorem r2252G166 : Budget r2252Packed 2252 r2252Den 2656 16 2 := by decide +kernel
private theorem r2252G167 : Budget r2252Packed 2252 r2252Den 2672 16 3 := by decide +kernel
private theorem r2252G168 : Budget r2252Packed 2252 r2252Den 2688 16 1 := by decide +kernel
private theorem r2252G169 : Budget r2252Packed 2252 r2252Den 2704 4 0 := by decide +kernel
private theorem r2252S2304N32 : Budget r2252Packed 2252 r2252Den 2304 32 5 := @join r2252Packed 2252 r2252Den 2304 16 16 2 3 r2252G144 r2252G145
private theorem r2252S2336N32 : Budget r2252Packed 2252 r2252Den 2336 32 4 := @join r2252Packed 2252 r2252Den 2336 16 16 2 2 r2252G146 r2252G147
private theorem r2252S2368N32 : Budget r2252Packed 2252 r2252Den 2368 32 2 := @join r2252Packed 2252 r2252Den 2368 16 16 1 1 r2252G148 r2252G149
private theorem r2252S2400N32 : Budget r2252Packed 2252 r2252Den 2400 32 2 := @join r2252Packed 2252 r2252Den 2400 16 16 1 1 r2252G150 r2252G151
private theorem r2252S2432N32 : Budget r2252Packed 2252 r2252Den 2432 32 2 := @join r2252Packed 2252 r2252Den 2432 16 16 1 1 r2252G152 r2252G153
private theorem r2252S2464N32 : Budget r2252Packed 2252 r2252Den 2464 32 2 := @join r2252Packed 2252 r2252Den 2464 16 16 1 1 r2252G154 r2252G155
private theorem r2252S2496N32 : Budget r2252Packed 2252 r2252Den 2496 32 2 := @join r2252Packed 2252 r2252Den 2496 16 16 1 1 r2252G156 r2252G157
private theorem r2252S2528N32 : Budget r2252Packed 2252 r2252Den 2528 32 2 := @join r2252Packed 2252 r2252Den 2528 16 16 1 1 r2252G158 r2252G159
private theorem r2252S2560N32 : Budget r2252Packed 2252 r2252Den 2560 32 2 := @join r2252Packed 2252 r2252Den 2560 16 16 1 1 r2252G160 r2252G161
private theorem r2252S2592N32 : Budget r2252Packed 2252 r2252Den 2592 32 3 := @join r2252Packed 2252 r2252Den 2592 16 16 1 2 r2252G162 r2252G163
private theorem r2252S2624N32 : Budget r2252Packed 2252 r2252Den 2624 32 3 := @join r2252Packed 2252 r2252Den 2624 16 16 1 2 r2252G164 r2252G165
private theorem r2252S2656N32 : Budget r2252Packed 2252 r2252Den 2656 32 5 := @join r2252Packed 2252 r2252Den 2656 16 16 2 3 r2252G166 r2252G167
private theorem r2252S2688N20 : Budget r2252Packed 2252 r2252Den 2688 20 1 := @join r2252Packed 2252 r2252Den 2688 16 4 1 0 r2252G168 r2252G169
private theorem r2252S2304N64 : Budget r2252Packed 2252 r2252Den 2304 64 9 := @join r2252Packed 2252 r2252Den 2304 32 32 5 4 r2252S2304N32 r2252S2336N32
private theorem r2252S2368N64 : Budget r2252Packed 2252 r2252Den 2368 64 4 := @join r2252Packed 2252 r2252Den 2368 32 32 2 2 r2252S2368N32 r2252S2400N32
private theorem r2252S2432N64 : Budget r2252Packed 2252 r2252Den 2432 64 4 := @join r2252Packed 2252 r2252Den 2432 32 32 2 2 r2252S2432N32 r2252S2464N32
private theorem r2252S2496N64 : Budget r2252Packed 2252 r2252Den 2496 64 4 := @join r2252Packed 2252 r2252Den 2496 32 32 2 2 r2252S2496N32 r2252S2528N32
private theorem r2252S2560N64 : Budget r2252Packed 2252 r2252Den 2560 64 5 := @join r2252Packed 2252 r2252Den 2560 32 32 2 3 r2252S2560N32 r2252S2592N32
private theorem r2252S2624N64 : Budget r2252Packed 2252 r2252Den 2624 64 8 := @join r2252Packed 2252 r2252Den 2624 32 32 3 5 r2252S2624N32 r2252S2656N32
private theorem r2252S2304N128 : Budget r2252Packed 2252 r2252Den 2304 128 13 := @join r2252Packed 2252 r2252Den 2304 64 64 9 4 r2252S2304N64 r2252S2368N64
private theorem r2252S2432N128 : Budget r2252Packed 2252 r2252Den 2432 128 8 := @join r2252Packed 2252 r2252Den 2432 64 64 4 4 r2252S2432N64 r2252S2496N64
private theorem r2252S2560N128 : Budget r2252Packed 2252 r2252Den 2560 128 13 := @join r2252Packed 2252 r2252Den 2560 64 64 5 8 r2252S2560N64 r2252S2624N64
private theorem r2252S2304N256 : Budget r2252Packed 2252 r2252Den 2304 256 21 := @join r2252Packed 2252 r2252Den 2304 128 128 13 8 r2252S2304N128 r2252S2432N128
private theorem r2252S2560N148 : Budget r2252Packed 2252 r2252Den 2560 148 14 := @join r2252Packed 2252 r2252Den 2560 128 20 13 1 r2252S2560N128 r2252S2688N20
private theorem r2252S2304N404 : Budget r2252Packed 2252 r2252Den 2304 404 35 := @join r2252Packed 2252 r2252Den 2304 256 148 21 14 r2252S2304N256 r2252S2560N148
theorem r2252Part3 : Budget r2252Packed 2252 r2252Den 2304 404 35 := r2252S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
