import Round2uBatch2064Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2064G144 : Budget r2064Packed 2064 r2064Den 2304 16 1 := by decide +kernel
private theorem r2064G145 : Budget r2064Packed 2064 r2064Den 2320 16 1 := by decide +kernel
private theorem r2064G146 : Budget r2064Packed 2064 r2064Den 2336 16 1 := by decide +kernel
private theorem r2064G147 : Budget r2064Packed 2064 r2064Den 2352 16 1 := by decide +kernel
private theorem r2064G148 : Budget r2064Packed 2064 r2064Den 2368 16 1 := by decide +kernel
private theorem r2064G149 : Budget r2064Packed 2064 r2064Den 2384 16 1 := by decide +kernel
private theorem r2064G150 : Budget r2064Packed 2064 r2064Den 2400 16 1 := by decide +kernel
private theorem r2064G151 : Budget r2064Packed 2064 r2064Den 2416 16 1 := by decide +kernel
private theorem r2064G152 : Budget r2064Packed 2064 r2064Den 2432 16 1 := by decide +kernel
private theorem r2064G153 : Budget r2064Packed 2064 r2064Den 2448 16 1 := by decide +kernel
private theorem r2064G154 : Budget r2064Packed 2064 r2064Den 2464 16 1 := by decide +kernel
private theorem r2064G155 : Budget r2064Packed 2064 r2064Den 2480 16 1 := by decide +kernel
private theorem r2064G156 : Budget r2064Packed 2064 r2064Den 2496 16 1 := by decide +kernel
private theorem r2064G157 : Budget r2064Packed 2064 r2064Den 2512 16 1 := by decide +kernel
private theorem r2064G158 : Budget r2064Packed 2064 r2064Den 2528 16 1 := by decide +kernel
private theorem r2064G159 : Budget r2064Packed 2064 r2064Den 2544 16 1 := by decide +kernel
private theorem r2064G160 : Budget r2064Packed 2064 r2064Den 2560 16 1 := by decide +kernel
private theorem r2064G161 : Budget r2064Packed 2064 r2064Den 2576 16 1 := by decide +kernel
private theorem r2064G162 : Budget r2064Packed 2064 r2064Den 2592 16 1 := by decide +kernel
private theorem r2064G163 : Budget r2064Packed 2064 r2064Den 2608 16 1 := by decide +kernel
private theorem r2064G164 : Budget r2064Packed 2064 r2064Den 2624 16 1 := by decide +kernel
private theorem r2064G165 : Budget r2064Packed 2064 r2064Den 2640 16 1 := by decide +kernel
private theorem r2064G166 : Budget r2064Packed 2064 r2064Den 2656 16 1 := by decide +kernel
private theorem r2064G167 : Budget r2064Packed 2064 r2064Den 2672 16 1 := by decide +kernel
private theorem r2064G168 : Budget r2064Packed 2064 r2064Den 2688 16 1 := by decide +kernel
private theorem r2064G169 : Budget r2064Packed 2064 r2064Den 2704 4 0 := by decide +kernel
private theorem r2064S2304N32 : Budget r2064Packed 2064 r2064Den 2304 32 2 := @join r2064Packed 2064 r2064Den 2304 16 16 1 1 r2064G144 r2064G145
private theorem r2064S2336N32 : Budget r2064Packed 2064 r2064Den 2336 32 2 := @join r2064Packed 2064 r2064Den 2336 16 16 1 1 r2064G146 r2064G147
private theorem r2064S2368N32 : Budget r2064Packed 2064 r2064Den 2368 32 2 := @join r2064Packed 2064 r2064Den 2368 16 16 1 1 r2064G148 r2064G149
private theorem r2064S2400N32 : Budget r2064Packed 2064 r2064Den 2400 32 2 := @join r2064Packed 2064 r2064Den 2400 16 16 1 1 r2064G150 r2064G151
private theorem r2064S2432N32 : Budget r2064Packed 2064 r2064Den 2432 32 2 := @join r2064Packed 2064 r2064Den 2432 16 16 1 1 r2064G152 r2064G153
private theorem r2064S2464N32 : Budget r2064Packed 2064 r2064Den 2464 32 2 := @join r2064Packed 2064 r2064Den 2464 16 16 1 1 r2064G154 r2064G155
private theorem r2064S2496N32 : Budget r2064Packed 2064 r2064Den 2496 32 2 := @join r2064Packed 2064 r2064Den 2496 16 16 1 1 r2064G156 r2064G157
private theorem r2064S2528N32 : Budget r2064Packed 2064 r2064Den 2528 32 2 := @join r2064Packed 2064 r2064Den 2528 16 16 1 1 r2064G158 r2064G159
private theorem r2064S2560N32 : Budget r2064Packed 2064 r2064Den 2560 32 2 := @join r2064Packed 2064 r2064Den 2560 16 16 1 1 r2064G160 r2064G161
private theorem r2064S2592N32 : Budget r2064Packed 2064 r2064Den 2592 32 2 := @join r2064Packed 2064 r2064Den 2592 16 16 1 1 r2064G162 r2064G163
private theorem r2064S2624N32 : Budget r2064Packed 2064 r2064Den 2624 32 2 := @join r2064Packed 2064 r2064Den 2624 16 16 1 1 r2064G164 r2064G165
private theorem r2064S2656N32 : Budget r2064Packed 2064 r2064Den 2656 32 2 := @join r2064Packed 2064 r2064Den 2656 16 16 1 1 r2064G166 r2064G167
private theorem r2064S2688N20 : Budget r2064Packed 2064 r2064Den 2688 20 1 := @join r2064Packed 2064 r2064Den 2688 16 4 1 0 r2064G168 r2064G169
private theorem r2064S2304N64 : Budget r2064Packed 2064 r2064Den 2304 64 4 := @join r2064Packed 2064 r2064Den 2304 32 32 2 2 r2064S2304N32 r2064S2336N32
private theorem r2064S2368N64 : Budget r2064Packed 2064 r2064Den 2368 64 4 := @join r2064Packed 2064 r2064Den 2368 32 32 2 2 r2064S2368N32 r2064S2400N32
private theorem r2064S2432N64 : Budget r2064Packed 2064 r2064Den 2432 64 4 := @join r2064Packed 2064 r2064Den 2432 32 32 2 2 r2064S2432N32 r2064S2464N32
private theorem r2064S2496N64 : Budget r2064Packed 2064 r2064Den 2496 64 4 := @join r2064Packed 2064 r2064Den 2496 32 32 2 2 r2064S2496N32 r2064S2528N32
private theorem r2064S2560N64 : Budget r2064Packed 2064 r2064Den 2560 64 4 := @join r2064Packed 2064 r2064Den 2560 32 32 2 2 r2064S2560N32 r2064S2592N32
private theorem r2064S2624N64 : Budget r2064Packed 2064 r2064Den 2624 64 4 := @join r2064Packed 2064 r2064Den 2624 32 32 2 2 r2064S2624N32 r2064S2656N32
private theorem r2064S2304N128 : Budget r2064Packed 2064 r2064Den 2304 128 8 := @join r2064Packed 2064 r2064Den 2304 64 64 4 4 r2064S2304N64 r2064S2368N64
private theorem r2064S2432N128 : Budget r2064Packed 2064 r2064Den 2432 128 8 := @join r2064Packed 2064 r2064Den 2432 64 64 4 4 r2064S2432N64 r2064S2496N64
private theorem r2064S2560N128 : Budget r2064Packed 2064 r2064Den 2560 128 8 := @join r2064Packed 2064 r2064Den 2560 64 64 4 4 r2064S2560N64 r2064S2624N64
private theorem r2064S2304N256 : Budget r2064Packed 2064 r2064Den 2304 256 16 := @join r2064Packed 2064 r2064Den 2304 128 128 8 8 r2064S2304N128 r2064S2432N128
private theorem r2064S2560N148 : Budget r2064Packed 2064 r2064Den 2560 148 9 := @join r2064Packed 2064 r2064Den 2560 128 20 8 1 r2064S2560N128 r2064S2688N20
private theorem r2064S2304N404 : Budget r2064Packed 2064 r2064Den 2304 404 25 := @join r2064Packed 2064 r2064Den 2304 256 148 16 9 r2064S2304N256 r2064S2560N148
theorem r2064Part3 : Budget r2064Packed 2064 r2064Den 2304 404 25 := r2064S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
