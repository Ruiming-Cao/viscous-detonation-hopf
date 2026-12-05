import Round2uBatch2602Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2602G144 : Budget r2602Packed 2602 r2602Den 2304 16 1 := by decide +kernel
private theorem r2602G145 : Budget r2602Packed 2602 r2602Den 2320 16 1 := by decide +kernel
private theorem r2602G146 : Budget r2602Packed 2602 r2602Den 2336 16 1 := by decide +kernel
private theorem r2602G147 : Budget r2602Packed 2602 r2602Den 2352 16 1 := by decide +kernel
private theorem r2602G148 : Budget r2602Packed 2602 r2602Den 2368 16 2 := by decide +kernel
private theorem r2602G149 : Budget r2602Packed 2602 r2602Den 2384 16 180 := by decide +kernel
private theorem r2602G150 : Budget r2602Packed 2602 r2602Den 2400 16 82 := by decide +kernel
private theorem r2602G151 : Budget r2602Packed 2602 r2602Den 2416 16 96 := by decide +kernel
private theorem r2602G152 : Budget r2602Packed 2602 r2602Den 2432 16 81 := by decide +kernel
private theorem r2602G153 : Budget r2602Packed 2602 r2602Den 2448 16 77 := by decide +kernel
private theorem r2602G154 : Budget r2602Packed 2602 r2602Den 2464 16 40 := by decide +kernel
private theorem r2602G155 : Budget r2602Packed 2602 r2602Den 2480 16 49 := by decide +kernel
private theorem r2602G156 : Budget r2602Packed 2602 r2602Den 2496 16 71 := by decide +kernel
private theorem r2602G157 : Budget r2602Packed 2602 r2602Den 2512 16 71 := by decide +kernel
private theorem r2602G158 : Budget r2602Packed 2602 r2602Den 2528 16 109 := by decide +kernel
private theorem r2602G159 : Budget r2602Packed 2602 r2602Den 2544 16 146 := by decide +kernel
private theorem r2602G160 : Budget r2602Packed 2602 r2602Den 2560 16 191 := by decide +kernel
private theorem r2602G161 : Budget r2602Packed 2602 r2602Den 2576 16 176 := by decide +kernel
private theorem r2602G162 : Budget r2602Packed 2602 r2602Den 2592 16 261 := by decide +kernel
private theorem r2602G163 : Budget r2602Packed 2602 r2602Den 2608 16 482 := by decide +kernel
private theorem r2602G164 : Budget r2602Packed 2602 r2602Den 2624 16 204 := by decide +kernel
private theorem r2602G165 : Budget r2602Packed 2602 r2602Den 2640 16 621 := by decide +kernel
private theorem r2602G166 : Budget r2602Packed 2602 r2602Den 2656 16 483 := by decide +kernel
private theorem r2602G167 : Budget r2602Packed 2602 r2602Den 2672 16 341 := by decide +kernel
private theorem r2602G168 : Budget r2602Packed 2602 r2602Den 2688 16 18 := by decide +kernel
private theorem r2602G169 : Budget r2602Packed 2602 r2602Den 2704 4 0 := by decide +kernel
private theorem r2602S2304N32 : Budget r2602Packed 2602 r2602Den 2304 32 2 := @join r2602Packed 2602 r2602Den 2304 16 16 1 1 r2602G144 r2602G145
private theorem r2602S2336N32 : Budget r2602Packed 2602 r2602Den 2336 32 2 := @join r2602Packed 2602 r2602Den 2336 16 16 1 1 r2602G146 r2602G147
private theorem r2602S2368N32 : Budget r2602Packed 2602 r2602Den 2368 32 182 := @join r2602Packed 2602 r2602Den 2368 16 16 2 180 r2602G148 r2602G149
private theorem r2602S2400N32 : Budget r2602Packed 2602 r2602Den 2400 32 178 := @join r2602Packed 2602 r2602Den 2400 16 16 82 96 r2602G150 r2602G151
private theorem r2602S2432N32 : Budget r2602Packed 2602 r2602Den 2432 32 158 := @join r2602Packed 2602 r2602Den 2432 16 16 81 77 r2602G152 r2602G153
private theorem r2602S2464N32 : Budget r2602Packed 2602 r2602Den 2464 32 89 := @join r2602Packed 2602 r2602Den 2464 16 16 40 49 r2602G154 r2602G155
private theorem r2602S2496N32 : Budget r2602Packed 2602 r2602Den 2496 32 142 := @join r2602Packed 2602 r2602Den 2496 16 16 71 71 r2602G156 r2602G157
private theorem r2602S2528N32 : Budget r2602Packed 2602 r2602Den 2528 32 255 := @join r2602Packed 2602 r2602Den 2528 16 16 109 146 r2602G158 r2602G159
private theorem r2602S2560N32 : Budget r2602Packed 2602 r2602Den 2560 32 367 := @join r2602Packed 2602 r2602Den 2560 16 16 191 176 r2602G160 r2602G161
private theorem r2602S2592N32 : Budget r2602Packed 2602 r2602Den 2592 32 743 := @join r2602Packed 2602 r2602Den 2592 16 16 261 482 r2602G162 r2602G163
private theorem r2602S2624N32 : Budget r2602Packed 2602 r2602Den 2624 32 825 := @join r2602Packed 2602 r2602Den 2624 16 16 204 621 r2602G164 r2602G165
private theorem r2602S2656N32 : Budget r2602Packed 2602 r2602Den 2656 32 824 := @join r2602Packed 2602 r2602Den 2656 16 16 483 341 r2602G166 r2602G167
private theorem r2602S2688N20 : Budget r2602Packed 2602 r2602Den 2688 20 18 := @join r2602Packed 2602 r2602Den 2688 16 4 18 0 r2602G168 r2602G169
private theorem r2602S2304N64 : Budget r2602Packed 2602 r2602Den 2304 64 4 := @join r2602Packed 2602 r2602Den 2304 32 32 2 2 r2602S2304N32 r2602S2336N32
private theorem r2602S2368N64 : Budget r2602Packed 2602 r2602Den 2368 64 360 := @join r2602Packed 2602 r2602Den 2368 32 32 182 178 r2602S2368N32 r2602S2400N32
private theorem r2602S2432N64 : Budget r2602Packed 2602 r2602Den 2432 64 247 := @join r2602Packed 2602 r2602Den 2432 32 32 158 89 r2602S2432N32 r2602S2464N32
private theorem r2602S2496N64 : Budget r2602Packed 2602 r2602Den 2496 64 397 := @join r2602Packed 2602 r2602Den 2496 32 32 142 255 r2602S2496N32 r2602S2528N32
private theorem r2602S2560N64 : Budget r2602Packed 2602 r2602Den 2560 64 1110 := @join r2602Packed 2602 r2602Den 2560 32 32 367 743 r2602S2560N32 r2602S2592N32
private theorem r2602S2624N64 : Budget r2602Packed 2602 r2602Den 2624 64 1649 := @join r2602Packed 2602 r2602Den 2624 32 32 825 824 r2602S2624N32 r2602S2656N32
private theorem r2602S2304N128 : Budget r2602Packed 2602 r2602Den 2304 128 364 := @join r2602Packed 2602 r2602Den 2304 64 64 4 360 r2602S2304N64 r2602S2368N64
private theorem r2602S2432N128 : Budget r2602Packed 2602 r2602Den 2432 128 644 := @join r2602Packed 2602 r2602Den 2432 64 64 247 397 r2602S2432N64 r2602S2496N64
private theorem r2602S2560N128 : Budget r2602Packed 2602 r2602Den 2560 128 2759 := @join r2602Packed 2602 r2602Den 2560 64 64 1110 1649 r2602S2560N64 r2602S2624N64
private theorem r2602S2304N256 : Budget r2602Packed 2602 r2602Den 2304 256 1008 := @join r2602Packed 2602 r2602Den 2304 128 128 364 644 r2602S2304N128 r2602S2432N128
private theorem r2602S2560N148 : Budget r2602Packed 2602 r2602Den 2560 148 2777 := @join r2602Packed 2602 r2602Den 2560 128 20 2759 18 r2602S2560N128 r2602S2688N20
private theorem r2602S2304N404 : Budget r2602Packed 2602 r2602Den 2304 404 3785 := @join r2602Packed 2602 r2602Den 2304 256 148 1008 2777 r2602S2304N256 r2602S2560N148
theorem r2602Part3 : Budget r2602Packed 2602 r2602Den 2304 404 3785 := r2602S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
