import Round2uBatch2337Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2337G144 : Budget r2337Packed 2337 r2337Den 2304 16 1 := by decide +kernel
private theorem r2337G145 : Budget r2337Packed 2337 r2337Den 2320 16 18 := by decide +kernel
private theorem r2337G146 : Budget r2337Packed 2337 r2337Den 2336 16 37 := by decide +kernel
private theorem r2337G147 : Budget r2337Packed 2337 r2337Den 2352 16 12 := by decide +kernel
private theorem r2337G148 : Budget r2337Packed 2337 r2337Den 2368 16 7 := by decide +kernel
private theorem r2337G149 : Budget r2337Packed 2337 r2337Den 2384 16 9 := by decide +kernel
private theorem r2337G150 : Budget r2337Packed 2337 r2337Den 2400 16 6 := by decide +kernel
private theorem r2337G151 : Budget r2337Packed 2337 r2337Den 2416 16 6 := by decide +kernel
private theorem r2337G152 : Budget r2337Packed 2337 r2337Den 2432 16 8 := by decide +kernel
private theorem r2337G153 : Budget r2337Packed 2337 r2337Den 2448 16 4 := by decide +kernel
private theorem r2337G154 : Budget r2337Packed 2337 r2337Den 2464 16 4 := by decide +kernel
private theorem r2337G155 : Budget r2337Packed 2337 r2337Den 2480 16 3 := by decide +kernel
private theorem r2337G156 : Budget r2337Packed 2337 r2337Den 2496 16 5 := by decide +kernel
private theorem r2337G157 : Budget r2337Packed 2337 r2337Den 2512 16 6 := by decide +kernel
private theorem r2337G158 : Budget r2337Packed 2337 r2337Den 2528 16 5 := by decide +kernel
private theorem r2337G159 : Budget r2337Packed 2337 r2337Den 2544 16 10 := by decide +kernel
private theorem r2337G160 : Budget r2337Packed 2337 r2337Den 2560 16 4 := by decide +kernel
private theorem r2337G161 : Budget r2337Packed 2337 r2337Den 2576 16 12 := by decide +kernel
private theorem r2337G162 : Budget r2337Packed 2337 r2337Den 2592 16 8 := by decide +kernel
private theorem r2337G163 : Budget r2337Packed 2337 r2337Den 2608 16 16 := by decide +kernel
private theorem r2337G164 : Budget r2337Packed 2337 r2337Den 2624 16 36 := by decide +kernel
private theorem r2337G165 : Budget r2337Packed 2337 r2337Den 2640 16 22 := by decide +kernel
private theorem r2337G166 : Budget r2337Packed 2337 r2337Den 2656 16 56 := by decide +kernel
private theorem r2337G167 : Budget r2337Packed 2337 r2337Den 2672 16 63 := by decide +kernel
private theorem r2337G168 : Budget r2337Packed 2337 r2337Den 2688 16 1 := by decide +kernel
private theorem r2337G169 : Budget r2337Packed 2337 r2337Den 2704 4 0 := by decide +kernel
private theorem r2337S2304N32 : Budget r2337Packed 2337 r2337Den 2304 32 19 := @join r2337Packed 2337 r2337Den 2304 16 16 1 18 r2337G144 r2337G145
private theorem r2337S2336N32 : Budget r2337Packed 2337 r2337Den 2336 32 49 := @join r2337Packed 2337 r2337Den 2336 16 16 37 12 r2337G146 r2337G147
private theorem r2337S2368N32 : Budget r2337Packed 2337 r2337Den 2368 32 16 := @join r2337Packed 2337 r2337Den 2368 16 16 7 9 r2337G148 r2337G149
private theorem r2337S2400N32 : Budget r2337Packed 2337 r2337Den 2400 32 12 := @join r2337Packed 2337 r2337Den 2400 16 16 6 6 r2337G150 r2337G151
private theorem r2337S2432N32 : Budget r2337Packed 2337 r2337Den 2432 32 12 := @join r2337Packed 2337 r2337Den 2432 16 16 8 4 r2337G152 r2337G153
private theorem r2337S2464N32 : Budget r2337Packed 2337 r2337Den 2464 32 7 := @join r2337Packed 2337 r2337Den 2464 16 16 4 3 r2337G154 r2337G155
private theorem r2337S2496N32 : Budget r2337Packed 2337 r2337Den 2496 32 11 := @join r2337Packed 2337 r2337Den 2496 16 16 5 6 r2337G156 r2337G157
private theorem r2337S2528N32 : Budget r2337Packed 2337 r2337Den 2528 32 15 := @join r2337Packed 2337 r2337Den 2528 16 16 5 10 r2337G158 r2337G159
private theorem r2337S2560N32 : Budget r2337Packed 2337 r2337Den 2560 32 16 := @join r2337Packed 2337 r2337Den 2560 16 16 4 12 r2337G160 r2337G161
private theorem r2337S2592N32 : Budget r2337Packed 2337 r2337Den 2592 32 24 := @join r2337Packed 2337 r2337Den 2592 16 16 8 16 r2337G162 r2337G163
private theorem r2337S2624N32 : Budget r2337Packed 2337 r2337Den 2624 32 58 := @join r2337Packed 2337 r2337Den 2624 16 16 36 22 r2337G164 r2337G165
private theorem r2337S2656N32 : Budget r2337Packed 2337 r2337Den 2656 32 119 := @join r2337Packed 2337 r2337Den 2656 16 16 56 63 r2337G166 r2337G167
private theorem r2337S2688N20 : Budget r2337Packed 2337 r2337Den 2688 20 1 := @join r2337Packed 2337 r2337Den 2688 16 4 1 0 r2337G168 r2337G169
private theorem r2337S2304N64 : Budget r2337Packed 2337 r2337Den 2304 64 68 := @join r2337Packed 2337 r2337Den 2304 32 32 19 49 r2337S2304N32 r2337S2336N32
private theorem r2337S2368N64 : Budget r2337Packed 2337 r2337Den 2368 64 28 := @join r2337Packed 2337 r2337Den 2368 32 32 16 12 r2337S2368N32 r2337S2400N32
private theorem r2337S2432N64 : Budget r2337Packed 2337 r2337Den 2432 64 19 := @join r2337Packed 2337 r2337Den 2432 32 32 12 7 r2337S2432N32 r2337S2464N32
private theorem r2337S2496N64 : Budget r2337Packed 2337 r2337Den 2496 64 26 := @join r2337Packed 2337 r2337Den 2496 32 32 11 15 r2337S2496N32 r2337S2528N32
private theorem r2337S2560N64 : Budget r2337Packed 2337 r2337Den 2560 64 40 := @join r2337Packed 2337 r2337Den 2560 32 32 16 24 r2337S2560N32 r2337S2592N32
private theorem r2337S2624N64 : Budget r2337Packed 2337 r2337Den 2624 64 177 := @join r2337Packed 2337 r2337Den 2624 32 32 58 119 r2337S2624N32 r2337S2656N32
private theorem r2337S2304N128 : Budget r2337Packed 2337 r2337Den 2304 128 96 := @join r2337Packed 2337 r2337Den 2304 64 64 68 28 r2337S2304N64 r2337S2368N64
private theorem r2337S2432N128 : Budget r2337Packed 2337 r2337Den 2432 128 45 := @join r2337Packed 2337 r2337Den 2432 64 64 19 26 r2337S2432N64 r2337S2496N64
private theorem r2337S2560N128 : Budget r2337Packed 2337 r2337Den 2560 128 217 := @join r2337Packed 2337 r2337Den 2560 64 64 40 177 r2337S2560N64 r2337S2624N64
private theorem r2337S2304N256 : Budget r2337Packed 2337 r2337Den 2304 256 141 := @join r2337Packed 2337 r2337Den 2304 128 128 96 45 r2337S2304N128 r2337S2432N128
private theorem r2337S2560N148 : Budget r2337Packed 2337 r2337Den 2560 148 218 := @join r2337Packed 2337 r2337Den 2560 128 20 217 1 r2337S2560N128 r2337S2688N20
private theorem r2337S2304N404 : Budget r2337Packed 2337 r2337Den 2304 404 359 := @join r2337Packed 2337 r2337Den 2304 256 148 141 218 r2337S2304N256 r2337S2560N148
theorem r2337Part3 : Budget r2337Packed 2337 r2337Den 2304 404 359 := r2337S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
