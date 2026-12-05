import Round2uBatch2265Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2265G144 : Budget r2265Packed 2265 r2265Den 2304 16 10 := by decide +kernel
private theorem r2265G145 : Budget r2265Packed 2265 r2265Den 2320 16 6 := by decide +kernel
private theorem r2265G146 : Budget r2265Packed 2265 r2265Den 2336 16 4 := by decide +kernel
private theorem r2265G147 : Budget r2265Packed 2265 r2265Den 2352 16 3 := by decide +kernel
private theorem r2265G148 : Budget r2265Packed 2265 r2265Den 2368 16 2 := by decide +kernel
private theorem r2265G149 : Budget r2265Packed 2265 r2265Den 2384 16 1 := by decide +kernel
private theorem r2265G150 : Budget r2265Packed 2265 r2265Den 2400 16 1 := by decide +kernel
private theorem r2265G151 : Budget r2265Packed 2265 r2265Den 2416 16 1 := by decide +kernel
private theorem r2265G152 : Budget r2265Packed 2265 r2265Den 2432 16 1 := by decide +kernel
private theorem r2265G153 : Budget r2265Packed 2265 r2265Den 2448 16 1 := by decide +kernel
private theorem r2265G154 : Budget r2265Packed 2265 r2265Den 2464 16 1 := by decide +kernel
private theorem r2265G155 : Budget r2265Packed 2265 r2265Den 2480 16 1 := by decide +kernel
private theorem r2265G156 : Budget r2265Packed 2265 r2265Den 2496 16 1 := by decide +kernel
private theorem r2265G157 : Budget r2265Packed 2265 r2265Den 2512 16 1 := by decide +kernel
private theorem r2265G158 : Budget r2265Packed 2265 r2265Den 2528 16 1 := by decide +kernel
private theorem r2265G159 : Budget r2265Packed 2265 r2265Den 2544 16 1 := by decide +kernel
private theorem r2265G160 : Budget r2265Packed 2265 r2265Den 2560 16 2 := by decide +kernel
private theorem r2265G161 : Budget r2265Packed 2265 r2265Den 2576 16 2 := by decide +kernel
private theorem r2265G162 : Budget r2265Packed 2265 r2265Den 2592 16 4 := by decide +kernel
private theorem r2265G163 : Budget r2265Packed 2265 r2265Den 2608 16 4 := by decide +kernel
private theorem r2265G164 : Budget r2265Packed 2265 r2265Den 2624 16 3 := by decide +kernel
private theorem r2265G165 : Budget r2265Packed 2265 r2265Den 2640 16 5 := by decide +kernel
private theorem r2265G166 : Budget r2265Packed 2265 r2265Den 2656 16 8 := by decide +kernel
private theorem r2265G167 : Budget r2265Packed 2265 r2265Den 2672 16 6 := by decide +kernel
private theorem r2265G168 : Budget r2265Packed 2265 r2265Den 2688 16 1 := by decide +kernel
private theorem r2265G169 : Budget r2265Packed 2265 r2265Den 2704 4 0 := by decide +kernel
private theorem r2265S2304N32 : Budget r2265Packed 2265 r2265Den 2304 32 16 := @join r2265Packed 2265 r2265Den 2304 16 16 10 6 r2265G144 r2265G145
private theorem r2265S2336N32 : Budget r2265Packed 2265 r2265Den 2336 32 7 := @join r2265Packed 2265 r2265Den 2336 16 16 4 3 r2265G146 r2265G147
private theorem r2265S2368N32 : Budget r2265Packed 2265 r2265Den 2368 32 3 := @join r2265Packed 2265 r2265Den 2368 16 16 2 1 r2265G148 r2265G149
private theorem r2265S2400N32 : Budget r2265Packed 2265 r2265Den 2400 32 2 := @join r2265Packed 2265 r2265Den 2400 16 16 1 1 r2265G150 r2265G151
private theorem r2265S2432N32 : Budget r2265Packed 2265 r2265Den 2432 32 2 := @join r2265Packed 2265 r2265Den 2432 16 16 1 1 r2265G152 r2265G153
private theorem r2265S2464N32 : Budget r2265Packed 2265 r2265Den 2464 32 2 := @join r2265Packed 2265 r2265Den 2464 16 16 1 1 r2265G154 r2265G155
private theorem r2265S2496N32 : Budget r2265Packed 2265 r2265Den 2496 32 2 := @join r2265Packed 2265 r2265Den 2496 16 16 1 1 r2265G156 r2265G157
private theorem r2265S2528N32 : Budget r2265Packed 2265 r2265Den 2528 32 2 := @join r2265Packed 2265 r2265Den 2528 16 16 1 1 r2265G158 r2265G159
private theorem r2265S2560N32 : Budget r2265Packed 2265 r2265Den 2560 32 4 := @join r2265Packed 2265 r2265Den 2560 16 16 2 2 r2265G160 r2265G161
private theorem r2265S2592N32 : Budget r2265Packed 2265 r2265Den 2592 32 8 := @join r2265Packed 2265 r2265Den 2592 16 16 4 4 r2265G162 r2265G163
private theorem r2265S2624N32 : Budget r2265Packed 2265 r2265Den 2624 32 8 := @join r2265Packed 2265 r2265Den 2624 16 16 3 5 r2265G164 r2265G165
private theorem r2265S2656N32 : Budget r2265Packed 2265 r2265Den 2656 32 14 := @join r2265Packed 2265 r2265Den 2656 16 16 8 6 r2265G166 r2265G167
private theorem r2265S2688N20 : Budget r2265Packed 2265 r2265Den 2688 20 1 := @join r2265Packed 2265 r2265Den 2688 16 4 1 0 r2265G168 r2265G169
private theorem r2265S2304N64 : Budget r2265Packed 2265 r2265Den 2304 64 23 := @join r2265Packed 2265 r2265Den 2304 32 32 16 7 r2265S2304N32 r2265S2336N32
private theorem r2265S2368N64 : Budget r2265Packed 2265 r2265Den 2368 64 5 := @join r2265Packed 2265 r2265Den 2368 32 32 3 2 r2265S2368N32 r2265S2400N32
private theorem r2265S2432N64 : Budget r2265Packed 2265 r2265Den 2432 64 4 := @join r2265Packed 2265 r2265Den 2432 32 32 2 2 r2265S2432N32 r2265S2464N32
private theorem r2265S2496N64 : Budget r2265Packed 2265 r2265Den 2496 64 4 := @join r2265Packed 2265 r2265Den 2496 32 32 2 2 r2265S2496N32 r2265S2528N32
private theorem r2265S2560N64 : Budget r2265Packed 2265 r2265Den 2560 64 12 := @join r2265Packed 2265 r2265Den 2560 32 32 4 8 r2265S2560N32 r2265S2592N32
private theorem r2265S2624N64 : Budget r2265Packed 2265 r2265Den 2624 64 22 := @join r2265Packed 2265 r2265Den 2624 32 32 8 14 r2265S2624N32 r2265S2656N32
private theorem r2265S2304N128 : Budget r2265Packed 2265 r2265Den 2304 128 28 := @join r2265Packed 2265 r2265Den 2304 64 64 23 5 r2265S2304N64 r2265S2368N64
private theorem r2265S2432N128 : Budget r2265Packed 2265 r2265Den 2432 128 8 := @join r2265Packed 2265 r2265Den 2432 64 64 4 4 r2265S2432N64 r2265S2496N64
private theorem r2265S2560N128 : Budget r2265Packed 2265 r2265Den 2560 128 34 := @join r2265Packed 2265 r2265Den 2560 64 64 12 22 r2265S2560N64 r2265S2624N64
private theorem r2265S2304N256 : Budget r2265Packed 2265 r2265Den 2304 256 36 := @join r2265Packed 2265 r2265Den 2304 128 128 28 8 r2265S2304N128 r2265S2432N128
private theorem r2265S2560N148 : Budget r2265Packed 2265 r2265Den 2560 148 35 := @join r2265Packed 2265 r2265Den 2560 128 20 34 1 r2265S2560N128 r2265S2688N20
private theorem r2265S2304N404 : Budget r2265Packed 2265 r2265Den 2304 404 71 := @join r2265Packed 2265 r2265Den 2304 256 148 36 35 r2265S2304N256 r2265S2560N148
theorem r2265Part3 : Budget r2265Packed 2265 r2265Den 2304 404 71 := r2265S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
