import Round2uBatch2502Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2502G144 : Budget r2502Packed 2502 r2502Den 2304 16 1 := by decide +kernel
private theorem r2502G145 : Budget r2502Packed 2502 r2502Den 2320 16 1 := by decide +kernel
private theorem r2502G146 : Budget r2502Packed 2502 r2502Den 2336 16 1 := by decide +kernel
private theorem r2502G147 : Budget r2502Packed 2502 r2502Den 2352 16 1 := by decide +kernel
private theorem r2502G148 : Budget r2502Packed 2502 r2502Den 2368 16 6 := by decide +kernel
private theorem r2502G149 : Budget r2502Packed 2502 r2502Den 2384 16 209 := by decide +kernel
private theorem r2502G150 : Budget r2502Packed 2502 r2502Den 2400 16 92 := by decide +kernel
private theorem r2502G151 : Budget r2502Packed 2502 r2502Den 2416 16 232 := by decide +kernel
private theorem r2502G152 : Budget r2502Packed 2502 r2502Den 2432 16 135 := by decide +kernel
private theorem r2502G153 : Budget r2502Packed 2502 r2502Den 2448 16 100 := by decide +kernel
private theorem r2502G154 : Budget r2502Packed 2502 r2502Den 2464 16 101 := by decide +kernel
private theorem r2502G155 : Budget r2502Packed 2502 r2502Den 2480 16 90 := by decide +kernel
private theorem r2502G156 : Budget r2502Packed 2502 r2502Den 2496 16 113 := by decide +kernel
private theorem r2502G157 : Budget r2502Packed 2502 r2502Den 2512 16 150 := by decide +kernel
private theorem r2502G158 : Budget r2502Packed 2502 r2502Den 2528 16 118 := by decide +kernel
private theorem r2502G159 : Budget r2502Packed 2502 r2502Den 2544 16 231 := by decide +kernel
private theorem r2502G160 : Budget r2502Packed 2502 r2502Den 2560 16 248 := by decide +kernel
private theorem r2502G161 : Budget r2502Packed 2502 r2502Den 2576 16 215 := by decide +kernel
private theorem r2502G162 : Budget r2502Packed 2502 r2502Den 2592 16 379 := by decide +kernel
private theorem r2502G163 : Budget r2502Packed 2502 r2502Den 2608 16 379 := by decide +kernel
private theorem r2502G164 : Budget r2502Packed 2502 r2502Den 2624 16 487 := by decide +kernel
private theorem r2502G165 : Budget r2502Packed 2502 r2502Den 2640 16 552 := by decide +kernel
private theorem r2502G166 : Budget r2502Packed 2502 r2502Den 2656 16 887 := by decide +kernel
private theorem r2502G167 : Budget r2502Packed 2502 r2502Den 2672 16 1249 := by decide +kernel
private theorem r2502G168 : Budget r2502Packed 2502 r2502Den 2688 16 29 := by decide +kernel
private theorem r2502G169 : Budget r2502Packed 2502 r2502Den 2704 4 0 := by decide +kernel
private theorem r2502S2304N32 : Budget r2502Packed 2502 r2502Den 2304 32 2 := @join r2502Packed 2502 r2502Den 2304 16 16 1 1 r2502G144 r2502G145
private theorem r2502S2336N32 : Budget r2502Packed 2502 r2502Den 2336 32 2 := @join r2502Packed 2502 r2502Den 2336 16 16 1 1 r2502G146 r2502G147
private theorem r2502S2368N32 : Budget r2502Packed 2502 r2502Den 2368 32 215 := @join r2502Packed 2502 r2502Den 2368 16 16 6 209 r2502G148 r2502G149
private theorem r2502S2400N32 : Budget r2502Packed 2502 r2502Den 2400 32 324 := @join r2502Packed 2502 r2502Den 2400 16 16 92 232 r2502G150 r2502G151
private theorem r2502S2432N32 : Budget r2502Packed 2502 r2502Den 2432 32 235 := @join r2502Packed 2502 r2502Den 2432 16 16 135 100 r2502G152 r2502G153
private theorem r2502S2464N32 : Budget r2502Packed 2502 r2502Den 2464 32 191 := @join r2502Packed 2502 r2502Den 2464 16 16 101 90 r2502G154 r2502G155
private theorem r2502S2496N32 : Budget r2502Packed 2502 r2502Den 2496 32 263 := @join r2502Packed 2502 r2502Den 2496 16 16 113 150 r2502G156 r2502G157
private theorem r2502S2528N32 : Budget r2502Packed 2502 r2502Den 2528 32 349 := @join r2502Packed 2502 r2502Den 2528 16 16 118 231 r2502G158 r2502G159
private theorem r2502S2560N32 : Budget r2502Packed 2502 r2502Den 2560 32 463 := @join r2502Packed 2502 r2502Den 2560 16 16 248 215 r2502G160 r2502G161
private theorem r2502S2592N32 : Budget r2502Packed 2502 r2502Den 2592 32 758 := @join r2502Packed 2502 r2502Den 2592 16 16 379 379 r2502G162 r2502G163
private theorem r2502S2624N32 : Budget r2502Packed 2502 r2502Den 2624 32 1039 := @join r2502Packed 2502 r2502Den 2624 16 16 487 552 r2502G164 r2502G165
private theorem r2502S2656N32 : Budget r2502Packed 2502 r2502Den 2656 32 2136 := @join r2502Packed 2502 r2502Den 2656 16 16 887 1249 r2502G166 r2502G167
private theorem r2502S2688N20 : Budget r2502Packed 2502 r2502Den 2688 20 29 := @join r2502Packed 2502 r2502Den 2688 16 4 29 0 r2502G168 r2502G169
private theorem r2502S2304N64 : Budget r2502Packed 2502 r2502Den 2304 64 4 := @join r2502Packed 2502 r2502Den 2304 32 32 2 2 r2502S2304N32 r2502S2336N32
private theorem r2502S2368N64 : Budget r2502Packed 2502 r2502Den 2368 64 539 := @join r2502Packed 2502 r2502Den 2368 32 32 215 324 r2502S2368N32 r2502S2400N32
private theorem r2502S2432N64 : Budget r2502Packed 2502 r2502Den 2432 64 426 := @join r2502Packed 2502 r2502Den 2432 32 32 235 191 r2502S2432N32 r2502S2464N32
private theorem r2502S2496N64 : Budget r2502Packed 2502 r2502Den 2496 64 612 := @join r2502Packed 2502 r2502Den 2496 32 32 263 349 r2502S2496N32 r2502S2528N32
private theorem r2502S2560N64 : Budget r2502Packed 2502 r2502Den 2560 64 1221 := @join r2502Packed 2502 r2502Den 2560 32 32 463 758 r2502S2560N32 r2502S2592N32
private theorem r2502S2624N64 : Budget r2502Packed 2502 r2502Den 2624 64 3175 := @join r2502Packed 2502 r2502Den 2624 32 32 1039 2136 r2502S2624N32 r2502S2656N32
private theorem r2502S2304N128 : Budget r2502Packed 2502 r2502Den 2304 128 543 := @join r2502Packed 2502 r2502Den 2304 64 64 4 539 r2502S2304N64 r2502S2368N64
private theorem r2502S2432N128 : Budget r2502Packed 2502 r2502Den 2432 128 1038 := @join r2502Packed 2502 r2502Den 2432 64 64 426 612 r2502S2432N64 r2502S2496N64
private theorem r2502S2560N128 : Budget r2502Packed 2502 r2502Den 2560 128 4396 := @join r2502Packed 2502 r2502Den 2560 64 64 1221 3175 r2502S2560N64 r2502S2624N64
private theorem r2502S2304N256 : Budget r2502Packed 2502 r2502Den 2304 256 1581 := @join r2502Packed 2502 r2502Den 2304 128 128 543 1038 r2502S2304N128 r2502S2432N128
private theorem r2502S2560N148 : Budget r2502Packed 2502 r2502Den 2560 148 4425 := @join r2502Packed 2502 r2502Den 2560 128 20 4396 29 r2502S2560N128 r2502S2688N20
private theorem r2502S2304N404 : Budget r2502Packed 2502 r2502Den 2304 404 6006 := @join r2502Packed 2502 r2502Den 2304 256 148 1581 4425 r2502S2304N256 r2502S2560N148
theorem r2502Part3 : Budget r2502Packed 2502 r2502Den 2304 404 6006 := r2502S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
