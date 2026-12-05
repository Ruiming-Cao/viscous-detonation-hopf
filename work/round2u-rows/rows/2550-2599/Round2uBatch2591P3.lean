import Round2uBatch2591Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2591G144 : Budget r2591Packed 2591 r2591Den 2304 16 1 := by decide +kernel
private theorem r2591G145 : Budget r2591Packed 2591 r2591Den 2320 16 1 := by decide +kernel
private theorem r2591G146 : Budget r2591Packed 2591 r2591Den 2336 16 1 := by decide +kernel
private theorem r2591G147 : Budget r2591Packed 2591 r2591Den 2352 16 1 := by decide +kernel
private theorem r2591G148 : Budget r2591Packed 2591 r2591Den 2368 16 1 := by decide +kernel
private theorem r2591G149 : Budget r2591Packed 2591 r2591Den 2384 16 8 := by decide +kernel
private theorem r2591G150 : Budget r2591Packed 2591 r2591Den 2400 16 3 := by decide +kernel
private theorem r2591G151 : Budget r2591Packed 2591 r2591Den 2416 16 5 := by decide +kernel
private theorem r2591G152 : Budget r2591Packed 2591 r2591Den 2432 16 3 := by decide +kernel
private theorem r2591G153 : Budget r2591Packed 2591 r2591Den 2448 16 3 := by decide +kernel
private theorem r2591G154 : Budget r2591Packed 2591 r2591Den 2464 16 4 := by decide +kernel
private theorem r2591G155 : Budget r2591Packed 2591 r2591Den 2480 16 3 := by decide +kernel
private theorem r2591G156 : Budget r2591Packed 2591 r2591Den 2496 16 7 := by decide +kernel
private theorem r2591G157 : Budget r2591Packed 2591 r2591Den 2512 16 12 := by decide +kernel
private theorem r2591G158 : Budget r2591Packed 2591 r2591Den 2528 16 34 := by decide +kernel
private theorem r2591G159 : Budget r2591Packed 2591 r2591Den 2544 16 66 := by decide +kernel
private theorem r2591G160 : Budget r2591Packed 2591 r2591Den 2560 16 192 := by decide +kernel
private theorem r2591G161 : Budget r2591Packed 2591 r2591Den 2576 16 182 := by decide +kernel
private theorem r2591G162 : Budget r2591Packed 2591 r2591Den 2592 16 15 := by decide +kernel
private theorem r2591G163 : Budget r2591Packed 2591 r2591Den 2608 16 9 := by decide +kernel
private theorem r2591G164 : Budget r2591Packed 2591 r2591Den 2624 16 7 := by decide +kernel
private theorem r2591G165 : Budget r2591Packed 2591 r2591Den 2640 16 26 := by decide +kernel
private theorem r2591G166 : Budget r2591Packed 2591 r2591Den 2656 16 29 := by decide +kernel
private theorem r2591G167 : Budget r2591Packed 2591 r2591Den 2672 16 30 := by decide +kernel
private theorem r2591G168 : Budget r2591Packed 2591 r2591Den 2688 16 1 := by decide +kernel
private theorem r2591G169 : Budget r2591Packed 2591 r2591Den 2704 4 0 := by decide +kernel
private theorem r2591S2304N32 : Budget r2591Packed 2591 r2591Den 2304 32 2 := @join r2591Packed 2591 r2591Den 2304 16 16 1 1 r2591G144 r2591G145
private theorem r2591S2336N32 : Budget r2591Packed 2591 r2591Den 2336 32 2 := @join r2591Packed 2591 r2591Den 2336 16 16 1 1 r2591G146 r2591G147
private theorem r2591S2368N32 : Budget r2591Packed 2591 r2591Den 2368 32 9 := @join r2591Packed 2591 r2591Den 2368 16 16 1 8 r2591G148 r2591G149
private theorem r2591S2400N32 : Budget r2591Packed 2591 r2591Den 2400 32 8 := @join r2591Packed 2591 r2591Den 2400 16 16 3 5 r2591G150 r2591G151
private theorem r2591S2432N32 : Budget r2591Packed 2591 r2591Den 2432 32 6 := @join r2591Packed 2591 r2591Den 2432 16 16 3 3 r2591G152 r2591G153
private theorem r2591S2464N32 : Budget r2591Packed 2591 r2591Den 2464 32 7 := @join r2591Packed 2591 r2591Den 2464 16 16 4 3 r2591G154 r2591G155
private theorem r2591S2496N32 : Budget r2591Packed 2591 r2591Den 2496 32 19 := @join r2591Packed 2591 r2591Den 2496 16 16 7 12 r2591G156 r2591G157
private theorem r2591S2528N32 : Budget r2591Packed 2591 r2591Den 2528 32 100 := @join r2591Packed 2591 r2591Den 2528 16 16 34 66 r2591G158 r2591G159
private theorem r2591S2560N32 : Budget r2591Packed 2591 r2591Den 2560 32 374 := @join r2591Packed 2591 r2591Den 2560 16 16 192 182 r2591G160 r2591G161
private theorem r2591S2592N32 : Budget r2591Packed 2591 r2591Den 2592 32 24 := @join r2591Packed 2591 r2591Den 2592 16 16 15 9 r2591G162 r2591G163
private theorem r2591S2624N32 : Budget r2591Packed 2591 r2591Den 2624 32 33 := @join r2591Packed 2591 r2591Den 2624 16 16 7 26 r2591G164 r2591G165
private theorem r2591S2656N32 : Budget r2591Packed 2591 r2591Den 2656 32 59 := @join r2591Packed 2591 r2591Den 2656 16 16 29 30 r2591G166 r2591G167
private theorem r2591S2688N20 : Budget r2591Packed 2591 r2591Den 2688 20 1 := @join r2591Packed 2591 r2591Den 2688 16 4 1 0 r2591G168 r2591G169
private theorem r2591S2304N64 : Budget r2591Packed 2591 r2591Den 2304 64 4 := @join r2591Packed 2591 r2591Den 2304 32 32 2 2 r2591S2304N32 r2591S2336N32
private theorem r2591S2368N64 : Budget r2591Packed 2591 r2591Den 2368 64 17 := @join r2591Packed 2591 r2591Den 2368 32 32 9 8 r2591S2368N32 r2591S2400N32
private theorem r2591S2432N64 : Budget r2591Packed 2591 r2591Den 2432 64 13 := @join r2591Packed 2591 r2591Den 2432 32 32 6 7 r2591S2432N32 r2591S2464N32
private theorem r2591S2496N64 : Budget r2591Packed 2591 r2591Den 2496 64 119 := @join r2591Packed 2591 r2591Den 2496 32 32 19 100 r2591S2496N32 r2591S2528N32
private theorem r2591S2560N64 : Budget r2591Packed 2591 r2591Den 2560 64 398 := @join r2591Packed 2591 r2591Den 2560 32 32 374 24 r2591S2560N32 r2591S2592N32
private theorem r2591S2624N64 : Budget r2591Packed 2591 r2591Den 2624 64 92 := @join r2591Packed 2591 r2591Den 2624 32 32 33 59 r2591S2624N32 r2591S2656N32
private theorem r2591S2304N128 : Budget r2591Packed 2591 r2591Den 2304 128 21 := @join r2591Packed 2591 r2591Den 2304 64 64 4 17 r2591S2304N64 r2591S2368N64
private theorem r2591S2432N128 : Budget r2591Packed 2591 r2591Den 2432 128 132 := @join r2591Packed 2591 r2591Den 2432 64 64 13 119 r2591S2432N64 r2591S2496N64
private theorem r2591S2560N128 : Budget r2591Packed 2591 r2591Den 2560 128 490 := @join r2591Packed 2591 r2591Den 2560 64 64 398 92 r2591S2560N64 r2591S2624N64
private theorem r2591S2304N256 : Budget r2591Packed 2591 r2591Den 2304 256 153 := @join r2591Packed 2591 r2591Den 2304 128 128 21 132 r2591S2304N128 r2591S2432N128
private theorem r2591S2560N148 : Budget r2591Packed 2591 r2591Den 2560 148 491 := @join r2591Packed 2591 r2591Den 2560 128 20 490 1 r2591S2560N128 r2591S2688N20
private theorem r2591S2304N404 : Budget r2591Packed 2591 r2591Den 2304 404 644 := @join r2591Packed 2591 r2591Den 2304 256 148 153 491 r2591S2304N256 r2591S2560N148
theorem r2591Part3 : Budget r2591Packed 2591 r2591Den 2304 404 644 := r2591S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
