import Round2uBatch0660Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0660G144 : Budget r0660Packed 660 r0660Den 2304 16 1 := by decide +kernel
private theorem r0660G145 : Budget r0660Packed 660 r0660Den 2320 16 1 := by decide +kernel
private theorem r0660G146 : Budget r0660Packed 660 r0660Den 2336 16 1 := by decide +kernel
private theorem r0660G147 : Budget r0660Packed 660 r0660Den 2352 16 1 := by decide +kernel
private theorem r0660G148 : Budget r0660Packed 660 r0660Den 2368 16 1 := by decide +kernel
private theorem r0660G149 : Budget r0660Packed 660 r0660Den 2384 16 1 := by decide +kernel
private theorem r0660G150 : Budget r0660Packed 660 r0660Den 2400 16 1 := by decide +kernel
private theorem r0660G151 : Budget r0660Packed 660 r0660Den 2416 16 1 := by decide +kernel
private theorem r0660G152 : Budget r0660Packed 660 r0660Den 2432 16 1 := by decide +kernel
private theorem r0660G153 : Budget r0660Packed 660 r0660Den 2448 16 1 := by decide +kernel
private theorem r0660G154 : Budget r0660Packed 660 r0660Den 2464 16 1 := by decide +kernel
private theorem r0660G155 : Budget r0660Packed 660 r0660Den 2480 16 1 := by decide +kernel
private theorem r0660G156 : Budget r0660Packed 660 r0660Den 2496 16 1 := by decide +kernel
private theorem r0660G157 : Budget r0660Packed 660 r0660Den 2512 16 1 := by decide +kernel
private theorem r0660G158 : Budget r0660Packed 660 r0660Den 2528 16 1 := by decide +kernel
private theorem r0660G159 : Budget r0660Packed 660 r0660Den 2544 16 1 := by decide +kernel
private theorem r0660G160 : Budget r0660Packed 660 r0660Den 2560 16 1 := by decide +kernel
private theorem r0660G161 : Budget r0660Packed 660 r0660Den 2576 16 1 := by decide +kernel
private theorem r0660G162 : Budget r0660Packed 660 r0660Den 2592 16 1 := by decide +kernel
private theorem r0660G163 : Budget r0660Packed 660 r0660Den 2608 16 1 := by decide +kernel
private theorem r0660G164 : Budget r0660Packed 660 r0660Den 2624 16 1 := by decide +kernel
private theorem r0660G165 : Budget r0660Packed 660 r0660Den 2640 16 1 := by decide +kernel
private theorem r0660G166 : Budget r0660Packed 660 r0660Den 2656 16 1 := by decide +kernel
private theorem r0660G167 : Budget r0660Packed 660 r0660Den 2672 16 1 := by decide +kernel
private theorem r0660G168 : Budget r0660Packed 660 r0660Den 2688 16 1 := by decide +kernel
private theorem r0660G169 : Budget r0660Packed 660 r0660Den 2704 4 0 := by decide +kernel
private theorem r0660S2304N32 : Budget r0660Packed 660 r0660Den 2304 32 2 := @join r0660Packed 660 r0660Den 2304 16 16 1 1 r0660G144 r0660G145
private theorem r0660S2336N32 : Budget r0660Packed 660 r0660Den 2336 32 2 := @join r0660Packed 660 r0660Den 2336 16 16 1 1 r0660G146 r0660G147
private theorem r0660S2368N32 : Budget r0660Packed 660 r0660Den 2368 32 2 := @join r0660Packed 660 r0660Den 2368 16 16 1 1 r0660G148 r0660G149
private theorem r0660S2400N32 : Budget r0660Packed 660 r0660Den 2400 32 2 := @join r0660Packed 660 r0660Den 2400 16 16 1 1 r0660G150 r0660G151
private theorem r0660S2432N32 : Budget r0660Packed 660 r0660Den 2432 32 2 := @join r0660Packed 660 r0660Den 2432 16 16 1 1 r0660G152 r0660G153
private theorem r0660S2464N32 : Budget r0660Packed 660 r0660Den 2464 32 2 := @join r0660Packed 660 r0660Den 2464 16 16 1 1 r0660G154 r0660G155
private theorem r0660S2496N32 : Budget r0660Packed 660 r0660Den 2496 32 2 := @join r0660Packed 660 r0660Den 2496 16 16 1 1 r0660G156 r0660G157
private theorem r0660S2528N32 : Budget r0660Packed 660 r0660Den 2528 32 2 := @join r0660Packed 660 r0660Den 2528 16 16 1 1 r0660G158 r0660G159
private theorem r0660S2560N32 : Budget r0660Packed 660 r0660Den 2560 32 2 := @join r0660Packed 660 r0660Den 2560 16 16 1 1 r0660G160 r0660G161
private theorem r0660S2592N32 : Budget r0660Packed 660 r0660Den 2592 32 2 := @join r0660Packed 660 r0660Den 2592 16 16 1 1 r0660G162 r0660G163
private theorem r0660S2624N32 : Budget r0660Packed 660 r0660Den 2624 32 2 := @join r0660Packed 660 r0660Den 2624 16 16 1 1 r0660G164 r0660G165
private theorem r0660S2656N32 : Budget r0660Packed 660 r0660Den 2656 32 2 := @join r0660Packed 660 r0660Den 2656 16 16 1 1 r0660G166 r0660G167
private theorem r0660S2688N20 : Budget r0660Packed 660 r0660Den 2688 20 1 := @join r0660Packed 660 r0660Den 2688 16 4 1 0 r0660G168 r0660G169
private theorem r0660S2304N64 : Budget r0660Packed 660 r0660Den 2304 64 4 := @join r0660Packed 660 r0660Den 2304 32 32 2 2 r0660S2304N32 r0660S2336N32
private theorem r0660S2368N64 : Budget r0660Packed 660 r0660Den 2368 64 4 := @join r0660Packed 660 r0660Den 2368 32 32 2 2 r0660S2368N32 r0660S2400N32
private theorem r0660S2432N64 : Budget r0660Packed 660 r0660Den 2432 64 4 := @join r0660Packed 660 r0660Den 2432 32 32 2 2 r0660S2432N32 r0660S2464N32
private theorem r0660S2496N64 : Budget r0660Packed 660 r0660Den 2496 64 4 := @join r0660Packed 660 r0660Den 2496 32 32 2 2 r0660S2496N32 r0660S2528N32
private theorem r0660S2560N64 : Budget r0660Packed 660 r0660Den 2560 64 4 := @join r0660Packed 660 r0660Den 2560 32 32 2 2 r0660S2560N32 r0660S2592N32
private theorem r0660S2624N64 : Budget r0660Packed 660 r0660Den 2624 64 4 := @join r0660Packed 660 r0660Den 2624 32 32 2 2 r0660S2624N32 r0660S2656N32
private theorem r0660S2304N128 : Budget r0660Packed 660 r0660Den 2304 128 8 := @join r0660Packed 660 r0660Den 2304 64 64 4 4 r0660S2304N64 r0660S2368N64
private theorem r0660S2432N128 : Budget r0660Packed 660 r0660Den 2432 128 8 := @join r0660Packed 660 r0660Den 2432 64 64 4 4 r0660S2432N64 r0660S2496N64
private theorem r0660S2560N128 : Budget r0660Packed 660 r0660Den 2560 128 8 := @join r0660Packed 660 r0660Den 2560 64 64 4 4 r0660S2560N64 r0660S2624N64
private theorem r0660S2304N256 : Budget r0660Packed 660 r0660Den 2304 256 16 := @join r0660Packed 660 r0660Den 2304 128 128 8 8 r0660S2304N128 r0660S2432N128
private theorem r0660S2560N148 : Budget r0660Packed 660 r0660Den 2560 148 9 := @join r0660Packed 660 r0660Den 2560 128 20 8 1 r0660S2560N128 r0660S2688N20
private theorem r0660S2304N404 : Budget r0660Packed 660 r0660Den 2304 404 25 := @join r0660Packed 660 r0660Den 2304 256 148 16 9 r0660S2304N256 r0660S2560N148
theorem r0660Part3 : Budget r0660Packed 660 r0660Den 2304 404 25 := r0660S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
