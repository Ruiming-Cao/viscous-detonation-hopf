import Round2uBatch0130Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0130G144 : Budget r0130Packed 130 r0130Den 2304 16 2 := by decide +kernel
private theorem r0130G145 : Budget r0130Packed 130 r0130Den 2320 16 1 := by decide +kernel
private theorem r0130G146 : Budget r0130Packed 130 r0130Den 2336 16 1 := by decide +kernel
private theorem r0130G147 : Budget r0130Packed 130 r0130Den 2352 16 1 := by decide +kernel
private theorem r0130G148 : Budget r0130Packed 130 r0130Den 2368 16 1 := by decide +kernel
private theorem r0130G149 : Budget r0130Packed 130 r0130Den 2384 16 1 := by decide +kernel
private theorem r0130G150 : Budget r0130Packed 130 r0130Den 2400 16 1 := by decide +kernel
private theorem r0130G151 : Budget r0130Packed 130 r0130Den 2416 16 1 := by decide +kernel
private theorem r0130G152 : Budget r0130Packed 130 r0130Den 2432 16 1 := by decide +kernel
private theorem r0130G153 : Budget r0130Packed 130 r0130Den 2448 16 1 := by decide +kernel
private theorem r0130G154 : Budget r0130Packed 130 r0130Den 2464 16 1 := by decide +kernel
private theorem r0130G155 : Budget r0130Packed 130 r0130Den 2480 16 1 := by decide +kernel
private theorem r0130G156 : Budget r0130Packed 130 r0130Den 2496 16 1 := by decide +kernel
private theorem r0130G157 : Budget r0130Packed 130 r0130Den 2512 16 1 := by decide +kernel
private theorem r0130G158 : Budget r0130Packed 130 r0130Den 2528 16 1 := by decide +kernel
private theorem r0130G159 : Budget r0130Packed 130 r0130Den 2544 16 1 := by decide +kernel
private theorem r0130G160 : Budget r0130Packed 130 r0130Den 2560 16 1 := by decide +kernel
private theorem r0130G161 : Budget r0130Packed 130 r0130Den 2576 16 1 := by decide +kernel
private theorem r0130G162 : Budget r0130Packed 130 r0130Den 2592 16 1 := by decide +kernel
private theorem r0130G163 : Budget r0130Packed 130 r0130Den 2608 16 1 := by decide +kernel
private theorem r0130G164 : Budget r0130Packed 130 r0130Den 2624 16 1 := by decide +kernel
private theorem r0130G165 : Budget r0130Packed 130 r0130Den 2640 16 1 := by decide +kernel
private theorem r0130G166 : Budget r0130Packed 130 r0130Den 2656 16 1 := by decide +kernel
private theorem r0130G167 : Budget r0130Packed 130 r0130Den 2672 16 1 := by decide +kernel
private theorem r0130G168 : Budget r0130Packed 130 r0130Den 2688 16 1 := by decide +kernel
private theorem r0130G169 : Budget r0130Packed 130 r0130Den 2704 4 0 := by decide +kernel
private theorem r0130S2304N32 : Budget r0130Packed 130 r0130Den 2304 32 3 := @join r0130Packed 130 r0130Den 2304 16 16 2 1 r0130G144 r0130G145
private theorem r0130S2336N32 : Budget r0130Packed 130 r0130Den 2336 32 2 := @join r0130Packed 130 r0130Den 2336 16 16 1 1 r0130G146 r0130G147
private theorem r0130S2368N32 : Budget r0130Packed 130 r0130Den 2368 32 2 := @join r0130Packed 130 r0130Den 2368 16 16 1 1 r0130G148 r0130G149
private theorem r0130S2400N32 : Budget r0130Packed 130 r0130Den 2400 32 2 := @join r0130Packed 130 r0130Den 2400 16 16 1 1 r0130G150 r0130G151
private theorem r0130S2432N32 : Budget r0130Packed 130 r0130Den 2432 32 2 := @join r0130Packed 130 r0130Den 2432 16 16 1 1 r0130G152 r0130G153
private theorem r0130S2464N32 : Budget r0130Packed 130 r0130Den 2464 32 2 := @join r0130Packed 130 r0130Den 2464 16 16 1 1 r0130G154 r0130G155
private theorem r0130S2496N32 : Budget r0130Packed 130 r0130Den 2496 32 2 := @join r0130Packed 130 r0130Den 2496 16 16 1 1 r0130G156 r0130G157
private theorem r0130S2528N32 : Budget r0130Packed 130 r0130Den 2528 32 2 := @join r0130Packed 130 r0130Den 2528 16 16 1 1 r0130G158 r0130G159
private theorem r0130S2560N32 : Budget r0130Packed 130 r0130Den 2560 32 2 := @join r0130Packed 130 r0130Den 2560 16 16 1 1 r0130G160 r0130G161
private theorem r0130S2592N32 : Budget r0130Packed 130 r0130Den 2592 32 2 := @join r0130Packed 130 r0130Den 2592 16 16 1 1 r0130G162 r0130G163
private theorem r0130S2624N32 : Budget r0130Packed 130 r0130Den 2624 32 2 := @join r0130Packed 130 r0130Den 2624 16 16 1 1 r0130G164 r0130G165
private theorem r0130S2656N32 : Budget r0130Packed 130 r0130Den 2656 32 2 := @join r0130Packed 130 r0130Den 2656 16 16 1 1 r0130G166 r0130G167
private theorem r0130S2688N20 : Budget r0130Packed 130 r0130Den 2688 20 1 := @join r0130Packed 130 r0130Den 2688 16 4 1 0 r0130G168 r0130G169
private theorem r0130S2304N64 : Budget r0130Packed 130 r0130Den 2304 64 5 := @join r0130Packed 130 r0130Den 2304 32 32 3 2 r0130S2304N32 r0130S2336N32
private theorem r0130S2368N64 : Budget r0130Packed 130 r0130Den 2368 64 4 := @join r0130Packed 130 r0130Den 2368 32 32 2 2 r0130S2368N32 r0130S2400N32
private theorem r0130S2432N64 : Budget r0130Packed 130 r0130Den 2432 64 4 := @join r0130Packed 130 r0130Den 2432 32 32 2 2 r0130S2432N32 r0130S2464N32
private theorem r0130S2496N64 : Budget r0130Packed 130 r0130Den 2496 64 4 := @join r0130Packed 130 r0130Den 2496 32 32 2 2 r0130S2496N32 r0130S2528N32
private theorem r0130S2560N64 : Budget r0130Packed 130 r0130Den 2560 64 4 := @join r0130Packed 130 r0130Den 2560 32 32 2 2 r0130S2560N32 r0130S2592N32
private theorem r0130S2624N64 : Budget r0130Packed 130 r0130Den 2624 64 4 := @join r0130Packed 130 r0130Den 2624 32 32 2 2 r0130S2624N32 r0130S2656N32
private theorem r0130S2304N128 : Budget r0130Packed 130 r0130Den 2304 128 9 := @join r0130Packed 130 r0130Den 2304 64 64 5 4 r0130S2304N64 r0130S2368N64
private theorem r0130S2432N128 : Budget r0130Packed 130 r0130Den 2432 128 8 := @join r0130Packed 130 r0130Den 2432 64 64 4 4 r0130S2432N64 r0130S2496N64
private theorem r0130S2560N128 : Budget r0130Packed 130 r0130Den 2560 128 8 := @join r0130Packed 130 r0130Den 2560 64 64 4 4 r0130S2560N64 r0130S2624N64
private theorem r0130S2304N256 : Budget r0130Packed 130 r0130Den 2304 256 17 := @join r0130Packed 130 r0130Den 2304 128 128 9 8 r0130S2304N128 r0130S2432N128
private theorem r0130S2560N148 : Budget r0130Packed 130 r0130Den 2560 148 9 := @join r0130Packed 130 r0130Den 2560 128 20 8 1 r0130S2560N128 r0130S2688N20
private theorem r0130S2304N404 : Budget r0130Packed 130 r0130Den 2304 404 26 := @join r0130Packed 130 r0130Den 2304 256 148 17 9 r0130S2304N256 r0130S2560N148
theorem r0130Part3 : Budget r0130Packed 130 r0130Den 2304 404 26 := r0130S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
