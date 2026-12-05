import Round2uBatch2458Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2458G144 : Budget r2458Packed 2458 r2458Den 2304 16 1 := by decide +kernel
private theorem r2458G145 : Budget r2458Packed 2458 r2458Den 2320 16 1 := by decide +kernel
private theorem r2458G146 : Budget r2458Packed 2458 r2458Den 2336 16 1 := by decide +kernel
private theorem r2458G147 : Budget r2458Packed 2458 r2458Den 2352 16 1 := by decide +kernel
private theorem r2458G148 : Budget r2458Packed 2458 r2458Den 2368 16 3 := by decide +kernel
private theorem r2458G149 : Budget r2458Packed 2458 r2458Den 2384 16 211 := by decide +kernel
private theorem r2458G150 : Budget r2458Packed 2458 r2458Den 2400 16 87 := by decide +kernel
private theorem r2458G151 : Budget r2458Packed 2458 r2458Den 2416 16 92 := by decide +kernel
private theorem r2458G152 : Budget r2458Packed 2458 r2458Den 2432 16 135 := by decide +kernel
private theorem r2458G153 : Budget r2458Packed 2458 r2458Den 2448 16 104 := by decide +kernel
private theorem r2458G154 : Budget r2458Packed 2458 r2458Den 2464 16 110 := by decide +kernel
private theorem r2458G155 : Budget r2458Packed 2458 r2458Den 2480 16 74 := by decide +kernel
private theorem r2458G156 : Budget r2458Packed 2458 r2458Den 2496 16 45 := by decide +kernel
private theorem r2458G157 : Budget r2458Packed 2458 r2458Den 2512 16 50 := by decide +kernel
private theorem r2458G158 : Budget r2458Packed 2458 r2458Den 2528 16 144 := by decide +kernel
private theorem r2458G159 : Budget r2458Packed 2458 r2458Den 2544 16 149 := by decide +kernel
private theorem r2458G160 : Budget r2458Packed 2458 r2458Den 2560 16 138 := by decide +kernel
private theorem r2458G161 : Budget r2458Packed 2458 r2458Den 2576 16 177 := by decide +kernel
private theorem r2458G162 : Budget r2458Packed 2458 r2458Den 2592 16 227 := by decide +kernel
private theorem r2458G163 : Budget r2458Packed 2458 r2458Den 2608 16 552 := by decide +kernel
private theorem r2458G164 : Budget r2458Packed 2458 r2458Den 2624 16 479 := by decide +kernel
private theorem r2458G165 : Budget r2458Packed 2458 r2458Den 2640 16 468 := by decide +kernel
private theorem r2458G166 : Budget r2458Packed 2458 r2458Den 2656 16 1054 := by decide +kernel
private theorem r2458G167 : Budget r2458Packed 2458 r2458Den 2672 16 460 := by decide +kernel
private theorem r2458G168 : Budget r2458Packed 2458 r2458Den 2688 16 16 := by decide +kernel
private theorem r2458G169 : Budget r2458Packed 2458 r2458Den 2704 4 0 := by decide +kernel
private theorem r2458S2304N32 : Budget r2458Packed 2458 r2458Den 2304 32 2 := @join r2458Packed 2458 r2458Den 2304 16 16 1 1 r2458G144 r2458G145
private theorem r2458S2336N32 : Budget r2458Packed 2458 r2458Den 2336 32 2 := @join r2458Packed 2458 r2458Den 2336 16 16 1 1 r2458G146 r2458G147
private theorem r2458S2368N32 : Budget r2458Packed 2458 r2458Den 2368 32 214 := @join r2458Packed 2458 r2458Den 2368 16 16 3 211 r2458G148 r2458G149
private theorem r2458S2400N32 : Budget r2458Packed 2458 r2458Den 2400 32 179 := @join r2458Packed 2458 r2458Den 2400 16 16 87 92 r2458G150 r2458G151
private theorem r2458S2432N32 : Budget r2458Packed 2458 r2458Den 2432 32 239 := @join r2458Packed 2458 r2458Den 2432 16 16 135 104 r2458G152 r2458G153
private theorem r2458S2464N32 : Budget r2458Packed 2458 r2458Den 2464 32 184 := @join r2458Packed 2458 r2458Den 2464 16 16 110 74 r2458G154 r2458G155
private theorem r2458S2496N32 : Budget r2458Packed 2458 r2458Den 2496 32 95 := @join r2458Packed 2458 r2458Den 2496 16 16 45 50 r2458G156 r2458G157
private theorem r2458S2528N32 : Budget r2458Packed 2458 r2458Den 2528 32 293 := @join r2458Packed 2458 r2458Den 2528 16 16 144 149 r2458G158 r2458G159
private theorem r2458S2560N32 : Budget r2458Packed 2458 r2458Den 2560 32 315 := @join r2458Packed 2458 r2458Den 2560 16 16 138 177 r2458G160 r2458G161
private theorem r2458S2592N32 : Budget r2458Packed 2458 r2458Den 2592 32 779 := @join r2458Packed 2458 r2458Den 2592 16 16 227 552 r2458G162 r2458G163
private theorem r2458S2624N32 : Budget r2458Packed 2458 r2458Den 2624 32 947 := @join r2458Packed 2458 r2458Den 2624 16 16 479 468 r2458G164 r2458G165
private theorem r2458S2656N32 : Budget r2458Packed 2458 r2458Den 2656 32 1514 := @join r2458Packed 2458 r2458Den 2656 16 16 1054 460 r2458G166 r2458G167
private theorem r2458S2688N20 : Budget r2458Packed 2458 r2458Den 2688 20 16 := @join r2458Packed 2458 r2458Den 2688 16 4 16 0 r2458G168 r2458G169
private theorem r2458S2304N64 : Budget r2458Packed 2458 r2458Den 2304 64 4 := @join r2458Packed 2458 r2458Den 2304 32 32 2 2 r2458S2304N32 r2458S2336N32
private theorem r2458S2368N64 : Budget r2458Packed 2458 r2458Den 2368 64 393 := @join r2458Packed 2458 r2458Den 2368 32 32 214 179 r2458S2368N32 r2458S2400N32
private theorem r2458S2432N64 : Budget r2458Packed 2458 r2458Den 2432 64 423 := @join r2458Packed 2458 r2458Den 2432 32 32 239 184 r2458S2432N32 r2458S2464N32
private theorem r2458S2496N64 : Budget r2458Packed 2458 r2458Den 2496 64 388 := @join r2458Packed 2458 r2458Den 2496 32 32 95 293 r2458S2496N32 r2458S2528N32
private theorem r2458S2560N64 : Budget r2458Packed 2458 r2458Den 2560 64 1094 := @join r2458Packed 2458 r2458Den 2560 32 32 315 779 r2458S2560N32 r2458S2592N32
private theorem r2458S2624N64 : Budget r2458Packed 2458 r2458Den 2624 64 2461 := @join r2458Packed 2458 r2458Den 2624 32 32 947 1514 r2458S2624N32 r2458S2656N32
private theorem r2458S2304N128 : Budget r2458Packed 2458 r2458Den 2304 128 397 := @join r2458Packed 2458 r2458Den 2304 64 64 4 393 r2458S2304N64 r2458S2368N64
private theorem r2458S2432N128 : Budget r2458Packed 2458 r2458Den 2432 128 811 := @join r2458Packed 2458 r2458Den 2432 64 64 423 388 r2458S2432N64 r2458S2496N64
private theorem r2458S2560N128 : Budget r2458Packed 2458 r2458Den 2560 128 3555 := @join r2458Packed 2458 r2458Den 2560 64 64 1094 2461 r2458S2560N64 r2458S2624N64
private theorem r2458S2304N256 : Budget r2458Packed 2458 r2458Den 2304 256 1208 := @join r2458Packed 2458 r2458Den 2304 128 128 397 811 r2458S2304N128 r2458S2432N128
private theorem r2458S2560N148 : Budget r2458Packed 2458 r2458Den 2560 148 3571 := @join r2458Packed 2458 r2458Den 2560 128 20 3555 16 r2458S2560N128 r2458S2688N20
private theorem r2458S2304N404 : Budget r2458Packed 2458 r2458Den 2304 404 4779 := @join r2458Packed 2458 r2458Den 2304 256 148 1208 3571 r2458S2304N256 r2458S2560N148
theorem r2458Part3 : Budget r2458Packed 2458 r2458Den 2304 404 4779 := r2458S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
