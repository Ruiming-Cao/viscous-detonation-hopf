import Round2uBatch2463Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2463G144 : Budget r2463Packed 2463 r2463Den 2304 16 1 := by decide +kernel
private theorem r2463G145 : Budget r2463Packed 2463 r2463Den 2320 16 1 := by decide +kernel
private theorem r2463G146 : Budget r2463Packed 2463 r2463Den 2336 16 1 := by decide +kernel
private theorem r2463G147 : Budget r2463Packed 2463 r2463Den 2352 16 1 := by decide +kernel
private theorem r2463G148 : Budget r2463Packed 2463 r2463Den 2368 16 1 := by decide +kernel
private theorem r2463G149 : Budget r2463Packed 2463 r2463Den 2384 16 80 := by decide +kernel
private theorem r2463G150 : Budget r2463Packed 2463 r2463Den 2400 16 53 := by decide +kernel
private theorem r2463G151 : Budget r2463Packed 2463 r2463Den 2416 16 42 := by decide +kernel
private theorem r2463G152 : Budget r2463Packed 2463 r2463Den 2432 16 55 := by decide +kernel
private theorem r2463G153 : Budget r2463Packed 2463 r2463Den 2448 16 79 := by decide +kernel
private theorem r2463G154 : Budget r2463Packed 2463 r2463Den 2464 16 11 := by decide +kernel
private theorem r2463G155 : Budget r2463Packed 2463 r2463Den 2480 16 26 := by decide +kernel
private theorem r2463G156 : Budget r2463Packed 2463 r2463Den 2496 16 47 := by decide +kernel
private theorem r2463G157 : Budget r2463Packed 2463 r2463Den 2512 16 29 := by decide +kernel
private theorem r2463G158 : Budget r2463Packed 2463 r2463Den 2528 16 19 := by decide +kernel
private theorem r2463G159 : Budget r2463Packed 2463 r2463Den 2544 16 42 := by decide +kernel
private theorem r2463G160 : Budget r2463Packed 2463 r2463Den 2560 16 31 := by decide +kernel
private theorem r2463G161 : Budget r2463Packed 2463 r2463Den 2576 16 88 := by decide +kernel
private theorem r2463G162 : Budget r2463Packed 2463 r2463Den 2592 16 100 := by decide +kernel
private theorem r2463G163 : Budget r2463Packed 2463 r2463Den 2608 16 57 := by decide +kernel
private theorem r2463G164 : Budget r2463Packed 2463 r2463Den 2624 16 180 := by decide +kernel
private theorem r2463G165 : Budget r2463Packed 2463 r2463Den 2640 16 207 := by decide +kernel
private theorem r2463G166 : Budget r2463Packed 2463 r2463Den 2656 16 276 := by decide +kernel
private theorem r2463G167 : Budget r2463Packed 2463 r2463Den 2672 16 138 := by decide +kernel
private theorem r2463G168 : Budget r2463Packed 2463 r2463Den 2688 16 6 := by decide +kernel
private theorem r2463G169 : Budget r2463Packed 2463 r2463Den 2704 4 0 := by decide +kernel
private theorem r2463S2304N32 : Budget r2463Packed 2463 r2463Den 2304 32 2 := @join r2463Packed 2463 r2463Den 2304 16 16 1 1 r2463G144 r2463G145
private theorem r2463S2336N32 : Budget r2463Packed 2463 r2463Den 2336 32 2 := @join r2463Packed 2463 r2463Den 2336 16 16 1 1 r2463G146 r2463G147
private theorem r2463S2368N32 : Budget r2463Packed 2463 r2463Den 2368 32 81 := @join r2463Packed 2463 r2463Den 2368 16 16 1 80 r2463G148 r2463G149
private theorem r2463S2400N32 : Budget r2463Packed 2463 r2463Den 2400 32 95 := @join r2463Packed 2463 r2463Den 2400 16 16 53 42 r2463G150 r2463G151
private theorem r2463S2432N32 : Budget r2463Packed 2463 r2463Den 2432 32 134 := @join r2463Packed 2463 r2463Den 2432 16 16 55 79 r2463G152 r2463G153
private theorem r2463S2464N32 : Budget r2463Packed 2463 r2463Den 2464 32 37 := @join r2463Packed 2463 r2463Den 2464 16 16 11 26 r2463G154 r2463G155
private theorem r2463S2496N32 : Budget r2463Packed 2463 r2463Den 2496 32 76 := @join r2463Packed 2463 r2463Den 2496 16 16 47 29 r2463G156 r2463G157
private theorem r2463S2528N32 : Budget r2463Packed 2463 r2463Den 2528 32 61 := @join r2463Packed 2463 r2463Den 2528 16 16 19 42 r2463G158 r2463G159
private theorem r2463S2560N32 : Budget r2463Packed 2463 r2463Den 2560 32 119 := @join r2463Packed 2463 r2463Den 2560 16 16 31 88 r2463G160 r2463G161
private theorem r2463S2592N32 : Budget r2463Packed 2463 r2463Den 2592 32 157 := @join r2463Packed 2463 r2463Den 2592 16 16 100 57 r2463G162 r2463G163
private theorem r2463S2624N32 : Budget r2463Packed 2463 r2463Den 2624 32 387 := @join r2463Packed 2463 r2463Den 2624 16 16 180 207 r2463G164 r2463G165
private theorem r2463S2656N32 : Budget r2463Packed 2463 r2463Den 2656 32 414 := @join r2463Packed 2463 r2463Den 2656 16 16 276 138 r2463G166 r2463G167
private theorem r2463S2688N20 : Budget r2463Packed 2463 r2463Den 2688 20 6 := @join r2463Packed 2463 r2463Den 2688 16 4 6 0 r2463G168 r2463G169
private theorem r2463S2304N64 : Budget r2463Packed 2463 r2463Den 2304 64 4 := @join r2463Packed 2463 r2463Den 2304 32 32 2 2 r2463S2304N32 r2463S2336N32
private theorem r2463S2368N64 : Budget r2463Packed 2463 r2463Den 2368 64 176 := @join r2463Packed 2463 r2463Den 2368 32 32 81 95 r2463S2368N32 r2463S2400N32
private theorem r2463S2432N64 : Budget r2463Packed 2463 r2463Den 2432 64 171 := @join r2463Packed 2463 r2463Den 2432 32 32 134 37 r2463S2432N32 r2463S2464N32
private theorem r2463S2496N64 : Budget r2463Packed 2463 r2463Den 2496 64 137 := @join r2463Packed 2463 r2463Den 2496 32 32 76 61 r2463S2496N32 r2463S2528N32
private theorem r2463S2560N64 : Budget r2463Packed 2463 r2463Den 2560 64 276 := @join r2463Packed 2463 r2463Den 2560 32 32 119 157 r2463S2560N32 r2463S2592N32
private theorem r2463S2624N64 : Budget r2463Packed 2463 r2463Den 2624 64 801 := @join r2463Packed 2463 r2463Den 2624 32 32 387 414 r2463S2624N32 r2463S2656N32
private theorem r2463S2304N128 : Budget r2463Packed 2463 r2463Den 2304 128 180 := @join r2463Packed 2463 r2463Den 2304 64 64 4 176 r2463S2304N64 r2463S2368N64
private theorem r2463S2432N128 : Budget r2463Packed 2463 r2463Den 2432 128 308 := @join r2463Packed 2463 r2463Den 2432 64 64 171 137 r2463S2432N64 r2463S2496N64
private theorem r2463S2560N128 : Budget r2463Packed 2463 r2463Den 2560 128 1077 := @join r2463Packed 2463 r2463Den 2560 64 64 276 801 r2463S2560N64 r2463S2624N64
private theorem r2463S2304N256 : Budget r2463Packed 2463 r2463Den 2304 256 488 := @join r2463Packed 2463 r2463Den 2304 128 128 180 308 r2463S2304N128 r2463S2432N128
private theorem r2463S2560N148 : Budget r2463Packed 2463 r2463Den 2560 148 1083 := @join r2463Packed 2463 r2463Den 2560 128 20 1077 6 r2463S2560N128 r2463S2688N20
private theorem r2463S2304N404 : Budget r2463Packed 2463 r2463Den 2304 404 1571 := @join r2463Packed 2463 r2463Den 2304 256 148 488 1083 r2463S2304N256 r2463S2560N148
theorem r2463Part3 : Budget r2463Packed 2463 r2463Den 2304 404 1571 := r2463S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
