import Round2uBatch2366Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2366G144 : Budget r2366Packed 2366 r2366Den 2304 16 1 := by decide +kernel
private theorem r2366G145 : Budget r2366Packed 2366 r2366Den 2320 16 2 := by decide +kernel
private theorem r2366G146 : Budget r2366Packed 2366 r2366Den 2336 16 8 := by decide +kernel
private theorem r2366G147 : Budget r2366Packed 2366 r2366Den 2352 16 49 := by decide +kernel
private theorem r2366G148 : Budget r2366Packed 2366 r2366Den 2368 16 34 := by decide +kernel
private theorem r2366G149 : Budget r2366Packed 2366 r2366Den 2384 16 27 := by decide +kernel
private theorem r2366G150 : Budget r2366Packed 2366 r2366Den 2400 16 24 := by decide +kernel
private theorem r2366G151 : Budget r2366Packed 2366 r2366Den 2416 16 16 := by decide +kernel
private theorem r2366G152 : Budget r2366Packed 2366 r2366Den 2432 16 18 := by decide +kernel
private theorem r2366G153 : Budget r2366Packed 2366 r2366Den 2448 16 15 := by decide +kernel
private theorem r2366G154 : Budget r2366Packed 2366 r2366Den 2464 16 10 := by decide +kernel
private theorem r2366G155 : Budget r2366Packed 2366 r2366Den 2480 16 12 := by decide +kernel
private theorem r2366G156 : Budget r2366Packed 2366 r2366Den 2496 16 12 := by decide +kernel
private theorem r2366G157 : Budget r2366Packed 2366 r2366Den 2512 16 12 := by decide +kernel
private theorem r2366G158 : Budget r2366Packed 2366 r2366Den 2528 16 27 := by decide +kernel
private theorem r2366G159 : Budget r2366Packed 2366 r2366Den 2544 16 23 := by decide +kernel
private theorem r2366G160 : Budget r2366Packed 2366 r2366Den 2560 16 28 := by decide +kernel
private theorem r2366G161 : Budget r2366Packed 2366 r2366Den 2576 16 30 := by decide +kernel
private theorem r2366G162 : Budget r2366Packed 2366 r2366Den 2592 16 53 := by decide +kernel
private theorem r2366G163 : Budget r2366Packed 2366 r2366Den 2608 16 63 := by decide +kernel
private theorem r2366G164 : Budget r2366Packed 2366 r2366Den 2624 16 102 := by decide +kernel
private theorem r2366G165 : Budget r2366Packed 2366 r2366Den 2640 16 149 := by decide +kernel
private theorem r2366G166 : Budget r2366Packed 2366 r2366Den 2656 16 118 := by decide +kernel
private theorem r2366G167 : Budget r2366Packed 2366 r2366Den 2672 16 179 := by decide +kernel
private theorem r2366G168 : Budget r2366Packed 2366 r2366Den 2688 16 4 := by decide +kernel
private theorem r2366G169 : Budget r2366Packed 2366 r2366Den 2704 4 0 := by decide +kernel
private theorem r2366S2304N32 : Budget r2366Packed 2366 r2366Den 2304 32 3 := @join r2366Packed 2366 r2366Den 2304 16 16 1 2 r2366G144 r2366G145
private theorem r2366S2336N32 : Budget r2366Packed 2366 r2366Den 2336 32 57 := @join r2366Packed 2366 r2366Den 2336 16 16 8 49 r2366G146 r2366G147
private theorem r2366S2368N32 : Budget r2366Packed 2366 r2366Den 2368 32 61 := @join r2366Packed 2366 r2366Den 2368 16 16 34 27 r2366G148 r2366G149
private theorem r2366S2400N32 : Budget r2366Packed 2366 r2366Den 2400 32 40 := @join r2366Packed 2366 r2366Den 2400 16 16 24 16 r2366G150 r2366G151
private theorem r2366S2432N32 : Budget r2366Packed 2366 r2366Den 2432 32 33 := @join r2366Packed 2366 r2366Den 2432 16 16 18 15 r2366G152 r2366G153
private theorem r2366S2464N32 : Budget r2366Packed 2366 r2366Den 2464 32 22 := @join r2366Packed 2366 r2366Den 2464 16 16 10 12 r2366G154 r2366G155
private theorem r2366S2496N32 : Budget r2366Packed 2366 r2366Den 2496 32 24 := @join r2366Packed 2366 r2366Den 2496 16 16 12 12 r2366G156 r2366G157
private theorem r2366S2528N32 : Budget r2366Packed 2366 r2366Den 2528 32 50 := @join r2366Packed 2366 r2366Den 2528 16 16 27 23 r2366G158 r2366G159
private theorem r2366S2560N32 : Budget r2366Packed 2366 r2366Den 2560 32 58 := @join r2366Packed 2366 r2366Den 2560 16 16 28 30 r2366G160 r2366G161
private theorem r2366S2592N32 : Budget r2366Packed 2366 r2366Den 2592 32 116 := @join r2366Packed 2366 r2366Den 2592 16 16 53 63 r2366G162 r2366G163
private theorem r2366S2624N32 : Budget r2366Packed 2366 r2366Den 2624 32 251 := @join r2366Packed 2366 r2366Den 2624 16 16 102 149 r2366G164 r2366G165
private theorem r2366S2656N32 : Budget r2366Packed 2366 r2366Den 2656 32 297 := @join r2366Packed 2366 r2366Den 2656 16 16 118 179 r2366G166 r2366G167
private theorem r2366S2688N20 : Budget r2366Packed 2366 r2366Den 2688 20 4 := @join r2366Packed 2366 r2366Den 2688 16 4 4 0 r2366G168 r2366G169
private theorem r2366S2304N64 : Budget r2366Packed 2366 r2366Den 2304 64 60 := @join r2366Packed 2366 r2366Den 2304 32 32 3 57 r2366S2304N32 r2366S2336N32
private theorem r2366S2368N64 : Budget r2366Packed 2366 r2366Den 2368 64 101 := @join r2366Packed 2366 r2366Den 2368 32 32 61 40 r2366S2368N32 r2366S2400N32
private theorem r2366S2432N64 : Budget r2366Packed 2366 r2366Den 2432 64 55 := @join r2366Packed 2366 r2366Den 2432 32 32 33 22 r2366S2432N32 r2366S2464N32
private theorem r2366S2496N64 : Budget r2366Packed 2366 r2366Den 2496 64 74 := @join r2366Packed 2366 r2366Den 2496 32 32 24 50 r2366S2496N32 r2366S2528N32
private theorem r2366S2560N64 : Budget r2366Packed 2366 r2366Den 2560 64 174 := @join r2366Packed 2366 r2366Den 2560 32 32 58 116 r2366S2560N32 r2366S2592N32
private theorem r2366S2624N64 : Budget r2366Packed 2366 r2366Den 2624 64 548 := @join r2366Packed 2366 r2366Den 2624 32 32 251 297 r2366S2624N32 r2366S2656N32
private theorem r2366S2304N128 : Budget r2366Packed 2366 r2366Den 2304 128 161 := @join r2366Packed 2366 r2366Den 2304 64 64 60 101 r2366S2304N64 r2366S2368N64
private theorem r2366S2432N128 : Budget r2366Packed 2366 r2366Den 2432 128 129 := @join r2366Packed 2366 r2366Den 2432 64 64 55 74 r2366S2432N64 r2366S2496N64
private theorem r2366S2560N128 : Budget r2366Packed 2366 r2366Den 2560 128 722 := @join r2366Packed 2366 r2366Den 2560 64 64 174 548 r2366S2560N64 r2366S2624N64
private theorem r2366S2304N256 : Budget r2366Packed 2366 r2366Den 2304 256 290 := @join r2366Packed 2366 r2366Den 2304 128 128 161 129 r2366S2304N128 r2366S2432N128
private theorem r2366S2560N148 : Budget r2366Packed 2366 r2366Den 2560 148 726 := @join r2366Packed 2366 r2366Den 2560 128 20 722 4 r2366S2560N128 r2366S2688N20
private theorem r2366S2304N404 : Budget r2366Packed 2366 r2366Den 2304 404 1016 := @join r2366Packed 2366 r2366Den 2304 256 148 290 726 r2366S2304N256 r2366S2560N148
theorem r2366Part3 : Budget r2366Packed 2366 r2366Den 2304 404 1016 := r2366S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
