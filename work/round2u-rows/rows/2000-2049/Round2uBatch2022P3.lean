import Round2uBatch2022Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2022G144 : Budget r2022Packed 2022 r2022Den 2304 16 1 := by decide +kernel
private theorem r2022G145 : Budget r2022Packed 2022 r2022Den 2320 16 1 := by decide +kernel
private theorem r2022G146 : Budget r2022Packed 2022 r2022Den 2336 16 1 := by decide +kernel
private theorem r2022G147 : Budget r2022Packed 2022 r2022Den 2352 16 1 := by decide +kernel
private theorem r2022G148 : Budget r2022Packed 2022 r2022Den 2368 16 1 := by decide +kernel
private theorem r2022G149 : Budget r2022Packed 2022 r2022Den 2384 16 1 := by decide +kernel
private theorem r2022G150 : Budget r2022Packed 2022 r2022Den 2400 16 1 := by decide +kernel
private theorem r2022G151 : Budget r2022Packed 2022 r2022Den 2416 16 1 := by decide +kernel
private theorem r2022G152 : Budget r2022Packed 2022 r2022Den 2432 16 1 := by decide +kernel
private theorem r2022G153 : Budget r2022Packed 2022 r2022Den 2448 16 1 := by decide +kernel
private theorem r2022G154 : Budget r2022Packed 2022 r2022Den 2464 16 1 := by decide +kernel
private theorem r2022G155 : Budget r2022Packed 2022 r2022Den 2480 16 1 := by decide +kernel
private theorem r2022G156 : Budget r2022Packed 2022 r2022Den 2496 16 1 := by decide +kernel
private theorem r2022G157 : Budget r2022Packed 2022 r2022Den 2512 16 1 := by decide +kernel
private theorem r2022G158 : Budget r2022Packed 2022 r2022Den 2528 16 1 := by decide +kernel
private theorem r2022G159 : Budget r2022Packed 2022 r2022Den 2544 16 1 := by decide +kernel
private theorem r2022G160 : Budget r2022Packed 2022 r2022Den 2560 16 1 := by decide +kernel
private theorem r2022G161 : Budget r2022Packed 2022 r2022Den 2576 16 1 := by decide +kernel
private theorem r2022G162 : Budget r2022Packed 2022 r2022Den 2592 16 1 := by decide +kernel
private theorem r2022G163 : Budget r2022Packed 2022 r2022Den 2608 16 1 := by decide +kernel
private theorem r2022G164 : Budget r2022Packed 2022 r2022Den 2624 16 1 := by decide +kernel
private theorem r2022G165 : Budget r2022Packed 2022 r2022Den 2640 16 1 := by decide +kernel
private theorem r2022G166 : Budget r2022Packed 2022 r2022Den 2656 16 1 := by decide +kernel
private theorem r2022G167 : Budget r2022Packed 2022 r2022Den 2672 16 1 := by decide +kernel
private theorem r2022G168 : Budget r2022Packed 2022 r2022Den 2688 16 1 := by decide +kernel
private theorem r2022G169 : Budget r2022Packed 2022 r2022Den 2704 4 0 := by decide +kernel
private theorem r2022S2304N32 : Budget r2022Packed 2022 r2022Den 2304 32 2 := @join r2022Packed 2022 r2022Den 2304 16 16 1 1 r2022G144 r2022G145
private theorem r2022S2336N32 : Budget r2022Packed 2022 r2022Den 2336 32 2 := @join r2022Packed 2022 r2022Den 2336 16 16 1 1 r2022G146 r2022G147
private theorem r2022S2368N32 : Budget r2022Packed 2022 r2022Den 2368 32 2 := @join r2022Packed 2022 r2022Den 2368 16 16 1 1 r2022G148 r2022G149
private theorem r2022S2400N32 : Budget r2022Packed 2022 r2022Den 2400 32 2 := @join r2022Packed 2022 r2022Den 2400 16 16 1 1 r2022G150 r2022G151
private theorem r2022S2432N32 : Budget r2022Packed 2022 r2022Den 2432 32 2 := @join r2022Packed 2022 r2022Den 2432 16 16 1 1 r2022G152 r2022G153
private theorem r2022S2464N32 : Budget r2022Packed 2022 r2022Den 2464 32 2 := @join r2022Packed 2022 r2022Den 2464 16 16 1 1 r2022G154 r2022G155
private theorem r2022S2496N32 : Budget r2022Packed 2022 r2022Den 2496 32 2 := @join r2022Packed 2022 r2022Den 2496 16 16 1 1 r2022G156 r2022G157
private theorem r2022S2528N32 : Budget r2022Packed 2022 r2022Den 2528 32 2 := @join r2022Packed 2022 r2022Den 2528 16 16 1 1 r2022G158 r2022G159
private theorem r2022S2560N32 : Budget r2022Packed 2022 r2022Den 2560 32 2 := @join r2022Packed 2022 r2022Den 2560 16 16 1 1 r2022G160 r2022G161
private theorem r2022S2592N32 : Budget r2022Packed 2022 r2022Den 2592 32 2 := @join r2022Packed 2022 r2022Den 2592 16 16 1 1 r2022G162 r2022G163
private theorem r2022S2624N32 : Budget r2022Packed 2022 r2022Den 2624 32 2 := @join r2022Packed 2022 r2022Den 2624 16 16 1 1 r2022G164 r2022G165
private theorem r2022S2656N32 : Budget r2022Packed 2022 r2022Den 2656 32 2 := @join r2022Packed 2022 r2022Den 2656 16 16 1 1 r2022G166 r2022G167
private theorem r2022S2688N20 : Budget r2022Packed 2022 r2022Den 2688 20 1 := @join r2022Packed 2022 r2022Den 2688 16 4 1 0 r2022G168 r2022G169
private theorem r2022S2304N64 : Budget r2022Packed 2022 r2022Den 2304 64 4 := @join r2022Packed 2022 r2022Den 2304 32 32 2 2 r2022S2304N32 r2022S2336N32
private theorem r2022S2368N64 : Budget r2022Packed 2022 r2022Den 2368 64 4 := @join r2022Packed 2022 r2022Den 2368 32 32 2 2 r2022S2368N32 r2022S2400N32
private theorem r2022S2432N64 : Budget r2022Packed 2022 r2022Den 2432 64 4 := @join r2022Packed 2022 r2022Den 2432 32 32 2 2 r2022S2432N32 r2022S2464N32
private theorem r2022S2496N64 : Budget r2022Packed 2022 r2022Den 2496 64 4 := @join r2022Packed 2022 r2022Den 2496 32 32 2 2 r2022S2496N32 r2022S2528N32
private theorem r2022S2560N64 : Budget r2022Packed 2022 r2022Den 2560 64 4 := @join r2022Packed 2022 r2022Den 2560 32 32 2 2 r2022S2560N32 r2022S2592N32
private theorem r2022S2624N64 : Budget r2022Packed 2022 r2022Den 2624 64 4 := @join r2022Packed 2022 r2022Den 2624 32 32 2 2 r2022S2624N32 r2022S2656N32
private theorem r2022S2304N128 : Budget r2022Packed 2022 r2022Den 2304 128 8 := @join r2022Packed 2022 r2022Den 2304 64 64 4 4 r2022S2304N64 r2022S2368N64
private theorem r2022S2432N128 : Budget r2022Packed 2022 r2022Den 2432 128 8 := @join r2022Packed 2022 r2022Den 2432 64 64 4 4 r2022S2432N64 r2022S2496N64
private theorem r2022S2560N128 : Budget r2022Packed 2022 r2022Den 2560 128 8 := @join r2022Packed 2022 r2022Den 2560 64 64 4 4 r2022S2560N64 r2022S2624N64
private theorem r2022S2304N256 : Budget r2022Packed 2022 r2022Den 2304 256 16 := @join r2022Packed 2022 r2022Den 2304 128 128 8 8 r2022S2304N128 r2022S2432N128
private theorem r2022S2560N148 : Budget r2022Packed 2022 r2022Den 2560 148 9 := @join r2022Packed 2022 r2022Den 2560 128 20 8 1 r2022S2560N128 r2022S2688N20
private theorem r2022S2304N404 : Budget r2022Packed 2022 r2022Den 2304 404 25 := @join r2022Packed 2022 r2022Den 2304 256 148 16 9 r2022S2304N256 r2022S2560N148
theorem r2022Part3 : Budget r2022Packed 2022 r2022Den 2304 404 25 := r2022S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
