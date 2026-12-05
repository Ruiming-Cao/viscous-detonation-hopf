import Round2uBatch2561Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2561G144 : Budget r2561Packed 2561 r2561Den 2304 16 1 := by decide +kernel
private theorem r2561G145 : Budget r2561Packed 2561 r2561Den 2320 16 1 := by decide +kernel
private theorem r2561G146 : Budget r2561Packed 2561 r2561Den 2336 16 1 := by decide +kernel
private theorem r2561G147 : Budget r2561Packed 2561 r2561Den 2352 16 1 := by decide +kernel
private theorem r2561G148 : Budget r2561Packed 2561 r2561Den 2368 16 2 := by decide +kernel
private theorem r2561G149 : Budget r2561Packed 2561 r2561Den 2384 16 133 := by decide +kernel
private theorem r2561G150 : Budget r2561Packed 2561 r2561Den 2400 16 83 := by decide +kernel
private theorem r2561G151 : Budget r2561Packed 2561 r2561Den 2416 16 78 := by decide +kernel
private theorem r2561G152 : Budget r2561Packed 2561 r2561Den 2432 16 52 := by decide +kernel
private theorem r2561G153 : Budget r2561Packed 2561 r2561Den 2448 16 56 := by decide +kernel
private theorem r2561G154 : Budget r2561Packed 2561 r2561Den 2464 16 22 := by decide +kernel
private theorem r2561G155 : Budget r2561Packed 2561 r2561Den 2480 16 38 := by decide +kernel
private theorem r2561G156 : Budget r2561Packed 2561 r2561Den 2496 16 56 := by decide +kernel
private theorem r2561G157 : Budget r2561Packed 2561 r2561Den 2512 16 98 := by decide +kernel
private theorem r2561G158 : Budget r2561Packed 2561 r2561Den 2528 16 59 := by decide +kernel
private theorem r2561G159 : Budget r2561Packed 2561 r2561Den 2544 16 81 := by decide +kernel
private theorem r2561G160 : Budget r2561Packed 2561 r2561Den 2560 16 118 := by decide +kernel
private theorem r2561G161 : Budget r2561Packed 2561 r2561Den 2576 16 186 := by decide +kernel
private theorem r2561G162 : Budget r2561Packed 2561 r2561Den 2592 16 121 := by decide +kernel
private theorem r2561G163 : Budget r2561Packed 2561 r2561Den 2608 16 169 := by decide +kernel
private theorem r2561G164 : Budget r2561Packed 2561 r2561Den 2624 16 313 := by decide +kernel
private theorem r2561G165 : Budget r2561Packed 2561 r2561Den 2640 16 374 := by decide +kernel
private theorem r2561G166 : Budget r2561Packed 2561 r2561Den 2656 16 298 := by decide +kernel
private theorem r2561G167 : Budget r2561Packed 2561 r2561Den 2672 16 175 := by decide +kernel
private theorem r2561G168 : Budget r2561Packed 2561 r2561Den 2688 16 9 := by decide +kernel
private theorem r2561G169 : Budget r2561Packed 2561 r2561Den 2704 4 0 := by decide +kernel
private theorem r2561S2304N32 : Budget r2561Packed 2561 r2561Den 2304 32 2 := @join r2561Packed 2561 r2561Den 2304 16 16 1 1 r2561G144 r2561G145
private theorem r2561S2336N32 : Budget r2561Packed 2561 r2561Den 2336 32 2 := @join r2561Packed 2561 r2561Den 2336 16 16 1 1 r2561G146 r2561G147
private theorem r2561S2368N32 : Budget r2561Packed 2561 r2561Den 2368 32 135 := @join r2561Packed 2561 r2561Den 2368 16 16 2 133 r2561G148 r2561G149
private theorem r2561S2400N32 : Budget r2561Packed 2561 r2561Den 2400 32 161 := @join r2561Packed 2561 r2561Den 2400 16 16 83 78 r2561G150 r2561G151
private theorem r2561S2432N32 : Budget r2561Packed 2561 r2561Den 2432 32 108 := @join r2561Packed 2561 r2561Den 2432 16 16 52 56 r2561G152 r2561G153
private theorem r2561S2464N32 : Budget r2561Packed 2561 r2561Den 2464 32 60 := @join r2561Packed 2561 r2561Den 2464 16 16 22 38 r2561G154 r2561G155
private theorem r2561S2496N32 : Budget r2561Packed 2561 r2561Den 2496 32 154 := @join r2561Packed 2561 r2561Den 2496 16 16 56 98 r2561G156 r2561G157
private theorem r2561S2528N32 : Budget r2561Packed 2561 r2561Den 2528 32 140 := @join r2561Packed 2561 r2561Den 2528 16 16 59 81 r2561G158 r2561G159
private theorem r2561S2560N32 : Budget r2561Packed 2561 r2561Den 2560 32 304 := @join r2561Packed 2561 r2561Den 2560 16 16 118 186 r2561G160 r2561G161
private theorem r2561S2592N32 : Budget r2561Packed 2561 r2561Den 2592 32 290 := @join r2561Packed 2561 r2561Den 2592 16 16 121 169 r2561G162 r2561G163
private theorem r2561S2624N32 : Budget r2561Packed 2561 r2561Den 2624 32 687 := @join r2561Packed 2561 r2561Den 2624 16 16 313 374 r2561G164 r2561G165
private theorem r2561S2656N32 : Budget r2561Packed 2561 r2561Den 2656 32 473 := @join r2561Packed 2561 r2561Den 2656 16 16 298 175 r2561G166 r2561G167
private theorem r2561S2688N20 : Budget r2561Packed 2561 r2561Den 2688 20 9 := @join r2561Packed 2561 r2561Den 2688 16 4 9 0 r2561G168 r2561G169
private theorem r2561S2304N64 : Budget r2561Packed 2561 r2561Den 2304 64 4 := @join r2561Packed 2561 r2561Den 2304 32 32 2 2 r2561S2304N32 r2561S2336N32
private theorem r2561S2368N64 : Budget r2561Packed 2561 r2561Den 2368 64 296 := @join r2561Packed 2561 r2561Den 2368 32 32 135 161 r2561S2368N32 r2561S2400N32
private theorem r2561S2432N64 : Budget r2561Packed 2561 r2561Den 2432 64 168 := @join r2561Packed 2561 r2561Den 2432 32 32 108 60 r2561S2432N32 r2561S2464N32
private theorem r2561S2496N64 : Budget r2561Packed 2561 r2561Den 2496 64 294 := @join r2561Packed 2561 r2561Den 2496 32 32 154 140 r2561S2496N32 r2561S2528N32
private theorem r2561S2560N64 : Budget r2561Packed 2561 r2561Den 2560 64 594 := @join r2561Packed 2561 r2561Den 2560 32 32 304 290 r2561S2560N32 r2561S2592N32
private theorem r2561S2624N64 : Budget r2561Packed 2561 r2561Den 2624 64 1160 := @join r2561Packed 2561 r2561Den 2624 32 32 687 473 r2561S2624N32 r2561S2656N32
private theorem r2561S2304N128 : Budget r2561Packed 2561 r2561Den 2304 128 300 := @join r2561Packed 2561 r2561Den 2304 64 64 4 296 r2561S2304N64 r2561S2368N64
private theorem r2561S2432N128 : Budget r2561Packed 2561 r2561Den 2432 128 462 := @join r2561Packed 2561 r2561Den 2432 64 64 168 294 r2561S2432N64 r2561S2496N64
private theorem r2561S2560N128 : Budget r2561Packed 2561 r2561Den 2560 128 1754 := @join r2561Packed 2561 r2561Den 2560 64 64 594 1160 r2561S2560N64 r2561S2624N64
private theorem r2561S2304N256 : Budget r2561Packed 2561 r2561Den 2304 256 762 := @join r2561Packed 2561 r2561Den 2304 128 128 300 462 r2561S2304N128 r2561S2432N128
private theorem r2561S2560N148 : Budget r2561Packed 2561 r2561Den 2560 148 1763 := @join r2561Packed 2561 r2561Den 2560 128 20 1754 9 r2561S2560N128 r2561S2688N20
private theorem r2561S2304N404 : Budget r2561Packed 2561 r2561Den 2304 404 2525 := @join r2561Packed 2561 r2561Den 2304 256 148 762 1763 r2561S2304N256 r2561S2560N148
theorem r2561Part3 : Budget r2561Packed 2561 r2561Den 2304 404 2525 := r2561S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
