import Round2uBatch0052Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0052G144 : Budget r0052Packed 52 r0052Den 2304 16 1 := by decide +kernel
private theorem r0052G145 : Budget r0052Packed 52 r0052Den 2320 16 1 := by decide +kernel
private theorem r0052G146 : Budget r0052Packed 52 r0052Den 2336 16 1 := by decide +kernel
private theorem r0052G147 : Budget r0052Packed 52 r0052Den 2352 16 1 := by decide +kernel
private theorem r0052G148 : Budget r0052Packed 52 r0052Den 2368 16 1 := by decide +kernel
private theorem r0052G149 : Budget r0052Packed 52 r0052Den 2384 16 1 := by decide +kernel
private theorem r0052G150 : Budget r0052Packed 52 r0052Den 2400 16 1 := by decide +kernel
private theorem r0052G151 : Budget r0052Packed 52 r0052Den 2416 16 1 := by decide +kernel
private theorem r0052G152 : Budget r0052Packed 52 r0052Den 2432 16 1 := by decide +kernel
private theorem r0052G153 : Budget r0052Packed 52 r0052Den 2448 16 1 := by decide +kernel
private theorem r0052G154 : Budget r0052Packed 52 r0052Den 2464 16 1 := by decide +kernel
private theorem r0052G155 : Budget r0052Packed 52 r0052Den 2480 16 1 := by decide +kernel
private theorem r0052G156 : Budget r0052Packed 52 r0052Den 2496 16 1 := by decide +kernel
private theorem r0052G157 : Budget r0052Packed 52 r0052Den 2512 16 1 := by decide +kernel
private theorem r0052G158 : Budget r0052Packed 52 r0052Den 2528 16 1 := by decide +kernel
private theorem r0052G159 : Budget r0052Packed 52 r0052Den 2544 16 1 := by decide +kernel
private theorem r0052G160 : Budget r0052Packed 52 r0052Den 2560 16 1 := by decide +kernel
private theorem r0052G161 : Budget r0052Packed 52 r0052Den 2576 16 1 := by decide +kernel
private theorem r0052G162 : Budget r0052Packed 52 r0052Den 2592 16 1 := by decide +kernel
private theorem r0052G163 : Budget r0052Packed 52 r0052Den 2608 16 1 := by decide +kernel
private theorem r0052G164 : Budget r0052Packed 52 r0052Den 2624 16 1 := by decide +kernel
private theorem r0052G165 : Budget r0052Packed 52 r0052Den 2640 16 1 := by decide +kernel
private theorem r0052G166 : Budget r0052Packed 52 r0052Den 2656 16 1 := by decide +kernel
private theorem r0052G167 : Budget r0052Packed 52 r0052Den 2672 16 1 := by decide +kernel
private theorem r0052G168 : Budget r0052Packed 52 r0052Den 2688 16 1 := by decide +kernel
private theorem r0052G169 : Budget r0052Packed 52 r0052Den 2704 4 0 := by decide +kernel
private theorem r0052S2304N32 : Budget r0052Packed 52 r0052Den 2304 32 2 := @join r0052Packed 52 r0052Den 2304 16 16 1 1 r0052G144 r0052G145
private theorem r0052S2336N32 : Budget r0052Packed 52 r0052Den 2336 32 2 := @join r0052Packed 52 r0052Den 2336 16 16 1 1 r0052G146 r0052G147
private theorem r0052S2368N32 : Budget r0052Packed 52 r0052Den 2368 32 2 := @join r0052Packed 52 r0052Den 2368 16 16 1 1 r0052G148 r0052G149
private theorem r0052S2400N32 : Budget r0052Packed 52 r0052Den 2400 32 2 := @join r0052Packed 52 r0052Den 2400 16 16 1 1 r0052G150 r0052G151
private theorem r0052S2432N32 : Budget r0052Packed 52 r0052Den 2432 32 2 := @join r0052Packed 52 r0052Den 2432 16 16 1 1 r0052G152 r0052G153
private theorem r0052S2464N32 : Budget r0052Packed 52 r0052Den 2464 32 2 := @join r0052Packed 52 r0052Den 2464 16 16 1 1 r0052G154 r0052G155
private theorem r0052S2496N32 : Budget r0052Packed 52 r0052Den 2496 32 2 := @join r0052Packed 52 r0052Den 2496 16 16 1 1 r0052G156 r0052G157
private theorem r0052S2528N32 : Budget r0052Packed 52 r0052Den 2528 32 2 := @join r0052Packed 52 r0052Den 2528 16 16 1 1 r0052G158 r0052G159
private theorem r0052S2560N32 : Budget r0052Packed 52 r0052Den 2560 32 2 := @join r0052Packed 52 r0052Den 2560 16 16 1 1 r0052G160 r0052G161
private theorem r0052S2592N32 : Budget r0052Packed 52 r0052Den 2592 32 2 := @join r0052Packed 52 r0052Den 2592 16 16 1 1 r0052G162 r0052G163
private theorem r0052S2624N32 : Budget r0052Packed 52 r0052Den 2624 32 2 := @join r0052Packed 52 r0052Den 2624 16 16 1 1 r0052G164 r0052G165
private theorem r0052S2656N32 : Budget r0052Packed 52 r0052Den 2656 32 2 := @join r0052Packed 52 r0052Den 2656 16 16 1 1 r0052G166 r0052G167
private theorem r0052S2688N20 : Budget r0052Packed 52 r0052Den 2688 20 1 := @join r0052Packed 52 r0052Den 2688 16 4 1 0 r0052G168 r0052G169
private theorem r0052S2304N64 : Budget r0052Packed 52 r0052Den 2304 64 4 := @join r0052Packed 52 r0052Den 2304 32 32 2 2 r0052S2304N32 r0052S2336N32
private theorem r0052S2368N64 : Budget r0052Packed 52 r0052Den 2368 64 4 := @join r0052Packed 52 r0052Den 2368 32 32 2 2 r0052S2368N32 r0052S2400N32
private theorem r0052S2432N64 : Budget r0052Packed 52 r0052Den 2432 64 4 := @join r0052Packed 52 r0052Den 2432 32 32 2 2 r0052S2432N32 r0052S2464N32
private theorem r0052S2496N64 : Budget r0052Packed 52 r0052Den 2496 64 4 := @join r0052Packed 52 r0052Den 2496 32 32 2 2 r0052S2496N32 r0052S2528N32
private theorem r0052S2560N64 : Budget r0052Packed 52 r0052Den 2560 64 4 := @join r0052Packed 52 r0052Den 2560 32 32 2 2 r0052S2560N32 r0052S2592N32
private theorem r0052S2624N64 : Budget r0052Packed 52 r0052Den 2624 64 4 := @join r0052Packed 52 r0052Den 2624 32 32 2 2 r0052S2624N32 r0052S2656N32
private theorem r0052S2304N128 : Budget r0052Packed 52 r0052Den 2304 128 8 := @join r0052Packed 52 r0052Den 2304 64 64 4 4 r0052S2304N64 r0052S2368N64
private theorem r0052S2432N128 : Budget r0052Packed 52 r0052Den 2432 128 8 := @join r0052Packed 52 r0052Den 2432 64 64 4 4 r0052S2432N64 r0052S2496N64
private theorem r0052S2560N128 : Budget r0052Packed 52 r0052Den 2560 128 8 := @join r0052Packed 52 r0052Den 2560 64 64 4 4 r0052S2560N64 r0052S2624N64
private theorem r0052S2304N256 : Budget r0052Packed 52 r0052Den 2304 256 16 := @join r0052Packed 52 r0052Den 2304 128 128 8 8 r0052S2304N128 r0052S2432N128
private theorem r0052S2560N148 : Budget r0052Packed 52 r0052Den 2560 148 9 := @join r0052Packed 52 r0052Den 2560 128 20 8 1 r0052S2560N128 r0052S2688N20
private theorem r0052S2304N404 : Budget r0052Packed 52 r0052Den 2304 404 25 := @join r0052Packed 52 r0052Den 2304 256 148 16 9 r0052S2304N256 r0052S2560N148
theorem r0052Part3 : Budget r0052Packed 52 r0052Den 2304 404 25 := r0052S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
