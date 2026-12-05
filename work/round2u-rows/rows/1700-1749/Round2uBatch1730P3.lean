import Round2uBatch1730Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1730G144 : Budget r1730Packed 1730 r1730Den 2304 16 2 := by decide +kernel
private theorem r1730G145 : Budget r1730Packed 1730 r1730Den 2320 16 1 := by decide +kernel
private theorem r1730G146 : Budget r1730Packed 1730 r1730Den 2336 16 1 := by decide +kernel
private theorem r1730G147 : Budget r1730Packed 1730 r1730Den 2352 16 1 := by decide +kernel
private theorem r1730G148 : Budget r1730Packed 1730 r1730Den 2368 16 1 := by decide +kernel
private theorem r1730G149 : Budget r1730Packed 1730 r1730Den 2384 16 1 := by decide +kernel
private theorem r1730G150 : Budget r1730Packed 1730 r1730Den 2400 16 1 := by decide +kernel
private theorem r1730G151 : Budget r1730Packed 1730 r1730Den 2416 16 1 := by decide +kernel
private theorem r1730G152 : Budget r1730Packed 1730 r1730Den 2432 16 1 := by decide +kernel
private theorem r1730G153 : Budget r1730Packed 1730 r1730Den 2448 16 1 := by decide +kernel
private theorem r1730G154 : Budget r1730Packed 1730 r1730Den 2464 16 1 := by decide +kernel
private theorem r1730G155 : Budget r1730Packed 1730 r1730Den 2480 16 1 := by decide +kernel
private theorem r1730G156 : Budget r1730Packed 1730 r1730Den 2496 16 1 := by decide +kernel
private theorem r1730G157 : Budget r1730Packed 1730 r1730Den 2512 16 1 := by decide +kernel
private theorem r1730G158 : Budget r1730Packed 1730 r1730Den 2528 16 1 := by decide +kernel
private theorem r1730G159 : Budget r1730Packed 1730 r1730Den 2544 16 1 := by decide +kernel
private theorem r1730G160 : Budget r1730Packed 1730 r1730Den 2560 16 1 := by decide +kernel
private theorem r1730G161 : Budget r1730Packed 1730 r1730Den 2576 16 1 := by decide +kernel
private theorem r1730G162 : Budget r1730Packed 1730 r1730Den 2592 16 1 := by decide +kernel
private theorem r1730G163 : Budget r1730Packed 1730 r1730Den 2608 16 1 := by decide +kernel
private theorem r1730G164 : Budget r1730Packed 1730 r1730Den 2624 16 1 := by decide +kernel
private theorem r1730G165 : Budget r1730Packed 1730 r1730Den 2640 16 1 := by decide +kernel
private theorem r1730G166 : Budget r1730Packed 1730 r1730Den 2656 16 1 := by decide +kernel
private theorem r1730G167 : Budget r1730Packed 1730 r1730Den 2672 16 1 := by decide +kernel
private theorem r1730G168 : Budget r1730Packed 1730 r1730Den 2688 16 1 := by decide +kernel
private theorem r1730G169 : Budget r1730Packed 1730 r1730Den 2704 4 0 := by decide +kernel
private theorem r1730S2304N32 : Budget r1730Packed 1730 r1730Den 2304 32 3 := @join r1730Packed 1730 r1730Den 2304 16 16 2 1 r1730G144 r1730G145
private theorem r1730S2336N32 : Budget r1730Packed 1730 r1730Den 2336 32 2 := @join r1730Packed 1730 r1730Den 2336 16 16 1 1 r1730G146 r1730G147
private theorem r1730S2368N32 : Budget r1730Packed 1730 r1730Den 2368 32 2 := @join r1730Packed 1730 r1730Den 2368 16 16 1 1 r1730G148 r1730G149
private theorem r1730S2400N32 : Budget r1730Packed 1730 r1730Den 2400 32 2 := @join r1730Packed 1730 r1730Den 2400 16 16 1 1 r1730G150 r1730G151
private theorem r1730S2432N32 : Budget r1730Packed 1730 r1730Den 2432 32 2 := @join r1730Packed 1730 r1730Den 2432 16 16 1 1 r1730G152 r1730G153
private theorem r1730S2464N32 : Budget r1730Packed 1730 r1730Den 2464 32 2 := @join r1730Packed 1730 r1730Den 2464 16 16 1 1 r1730G154 r1730G155
private theorem r1730S2496N32 : Budget r1730Packed 1730 r1730Den 2496 32 2 := @join r1730Packed 1730 r1730Den 2496 16 16 1 1 r1730G156 r1730G157
private theorem r1730S2528N32 : Budget r1730Packed 1730 r1730Den 2528 32 2 := @join r1730Packed 1730 r1730Den 2528 16 16 1 1 r1730G158 r1730G159
private theorem r1730S2560N32 : Budget r1730Packed 1730 r1730Den 2560 32 2 := @join r1730Packed 1730 r1730Den 2560 16 16 1 1 r1730G160 r1730G161
private theorem r1730S2592N32 : Budget r1730Packed 1730 r1730Den 2592 32 2 := @join r1730Packed 1730 r1730Den 2592 16 16 1 1 r1730G162 r1730G163
private theorem r1730S2624N32 : Budget r1730Packed 1730 r1730Den 2624 32 2 := @join r1730Packed 1730 r1730Den 2624 16 16 1 1 r1730G164 r1730G165
private theorem r1730S2656N32 : Budget r1730Packed 1730 r1730Den 2656 32 2 := @join r1730Packed 1730 r1730Den 2656 16 16 1 1 r1730G166 r1730G167
private theorem r1730S2688N20 : Budget r1730Packed 1730 r1730Den 2688 20 1 := @join r1730Packed 1730 r1730Den 2688 16 4 1 0 r1730G168 r1730G169
private theorem r1730S2304N64 : Budget r1730Packed 1730 r1730Den 2304 64 5 := @join r1730Packed 1730 r1730Den 2304 32 32 3 2 r1730S2304N32 r1730S2336N32
private theorem r1730S2368N64 : Budget r1730Packed 1730 r1730Den 2368 64 4 := @join r1730Packed 1730 r1730Den 2368 32 32 2 2 r1730S2368N32 r1730S2400N32
private theorem r1730S2432N64 : Budget r1730Packed 1730 r1730Den 2432 64 4 := @join r1730Packed 1730 r1730Den 2432 32 32 2 2 r1730S2432N32 r1730S2464N32
private theorem r1730S2496N64 : Budget r1730Packed 1730 r1730Den 2496 64 4 := @join r1730Packed 1730 r1730Den 2496 32 32 2 2 r1730S2496N32 r1730S2528N32
private theorem r1730S2560N64 : Budget r1730Packed 1730 r1730Den 2560 64 4 := @join r1730Packed 1730 r1730Den 2560 32 32 2 2 r1730S2560N32 r1730S2592N32
private theorem r1730S2624N64 : Budget r1730Packed 1730 r1730Den 2624 64 4 := @join r1730Packed 1730 r1730Den 2624 32 32 2 2 r1730S2624N32 r1730S2656N32
private theorem r1730S2304N128 : Budget r1730Packed 1730 r1730Den 2304 128 9 := @join r1730Packed 1730 r1730Den 2304 64 64 5 4 r1730S2304N64 r1730S2368N64
private theorem r1730S2432N128 : Budget r1730Packed 1730 r1730Den 2432 128 8 := @join r1730Packed 1730 r1730Den 2432 64 64 4 4 r1730S2432N64 r1730S2496N64
private theorem r1730S2560N128 : Budget r1730Packed 1730 r1730Den 2560 128 8 := @join r1730Packed 1730 r1730Den 2560 64 64 4 4 r1730S2560N64 r1730S2624N64
private theorem r1730S2304N256 : Budget r1730Packed 1730 r1730Den 2304 256 17 := @join r1730Packed 1730 r1730Den 2304 128 128 9 8 r1730S2304N128 r1730S2432N128
private theorem r1730S2560N148 : Budget r1730Packed 1730 r1730Den 2560 148 9 := @join r1730Packed 1730 r1730Den 2560 128 20 8 1 r1730S2560N128 r1730S2688N20
private theorem r1730S2304N404 : Budget r1730Packed 1730 r1730Den 2304 404 26 := @join r1730Packed 1730 r1730Den 2304 256 148 17 9 r1730S2304N256 r1730S2560N148
theorem r1730Part3 : Budget r1730Packed 1730 r1730Den 2304 404 26 := r1730S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
