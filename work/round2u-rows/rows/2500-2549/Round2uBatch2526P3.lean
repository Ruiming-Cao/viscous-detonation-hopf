import Round2uBatch2526Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2526G144 : Budget r2526Packed 2526 r2526Den 2304 16 1 := by decide +kernel
private theorem r2526G145 : Budget r2526Packed 2526 r2526Den 2320 16 1 := by decide +kernel
private theorem r2526G146 : Budget r2526Packed 2526 r2526Den 2336 16 1 := by decide +kernel
private theorem r2526G147 : Budget r2526Packed 2526 r2526Den 2352 16 1 := by decide +kernel
private theorem r2526G148 : Budget r2526Packed 2526 r2526Den 2368 16 9 := by decide +kernel
private theorem r2526G149 : Budget r2526Packed 2526 r2526Den 2384 16 270 := by decide +kernel
private theorem r2526G150 : Budget r2526Packed 2526 r2526Den 2400 16 144 := by decide +kernel
private theorem r2526G151 : Budget r2526Packed 2526 r2526Den 2416 16 116 := by decide +kernel
private theorem r2526G152 : Budget r2526Packed 2526 r2526Den 2432 16 97 := by decide +kernel
private theorem r2526G153 : Budget r2526Packed 2526 r2526Den 2448 16 134 := by decide +kernel
private theorem r2526G154 : Budget r2526Packed 2526 r2526Den 2464 16 93 := by decide +kernel
private theorem r2526G155 : Budget r2526Packed 2526 r2526Den 2480 16 134 := by decide +kernel
private theorem r2526G156 : Budget r2526Packed 2526 r2526Den 2496 16 82 := by decide +kernel
private theorem r2526G157 : Budget r2526Packed 2526 r2526Den 2512 16 124 := by decide +kernel
private theorem r2526G158 : Budget r2526Packed 2526 r2526Den 2528 16 158 := by decide +kernel
private theorem r2526G159 : Budget r2526Packed 2526 r2526Den 2544 16 234 := by decide +kernel
private theorem r2526G160 : Budget r2526Packed 2526 r2526Den 2560 16 351 := by decide +kernel
private theorem r2526G161 : Budget r2526Packed 2526 r2526Den 2576 16 214 := by decide +kernel
private theorem r2526G162 : Budget r2526Packed 2526 r2526Den 2592 16 476 := by decide +kernel
private theorem r2526G163 : Budget r2526Packed 2526 r2526Den 2608 16 497 := by decide +kernel
private theorem r2526G164 : Budget r2526Packed 2526 r2526Den 2624 16 397 := by decide +kernel
private theorem r2526G165 : Budget r2526Packed 2526 r2526Den 2640 16 754 := by decide +kernel
private theorem r2526G166 : Budget r2526Packed 2526 r2526Den 2656 16 973 := by decide +kernel
private theorem r2526G167 : Budget r2526Packed 2526 r2526Den 2672 16 775 := by decide +kernel
private theorem r2526G168 : Budget r2526Packed 2526 r2526Den 2688 16 20 := by decide +kernel
private theorem r2526G169 : Budget r2526Packed 2526 r2526Den 2704 4 0 := by decide +kernel
private theorem r2526S2304N32 : Budget r2526Packed 2526 r2526Den 2304 32 2 := @join r2526Packed 2526 r2526Den 2304 16 16 1 1 r2526G144 r2526G145
private theorem r2526S2336N32 : Budget r2526Packed 2526 r2526Den 2336 32 2 := @join r2526Packed 2526 r2526Den 2336 16 16 1 1 r2526G146 r2526G147
private theorem r2526S2368N32 : Budget r2526Packed 2526 r2526Den 2368 32 279 := @join r2526Packed 2526 r2526Den 2368 16 16 9 270 r2526G148 r2526G149
private theorem r2526S2400N32 : Budget r2526Packed 2526 r2526Den 2400 32 260 := @join r2526Packed 2526 r2526Den 2400 16 16 144 116 r2526G150 r2526G151
private theorem r2526S2432N32 : Budget r2526Packed 2526 r2526Den 2432 32 231 := @join r2526Packed 2526 r2526Den 2432 16 16 97 134 r2526G152 r2526G153
private theorem r2526S2464N32 : Budget r2526Packed 2526 r2526Den 2464 32 227 := @join r2526Packed 2526 r2526Den 2464 16 16 93 134 r2526G154 r2526G155
private theorem r2526S2496N32 : Budget r2526Packed 2526 r2526Den 2496 32 206 := @join r2526Packed 2526 r2526Den 2496 16 16 82 124 r2526G156 r2526G157
private theorem r2526S2528N32 : Budget r2526Packed 2526 r2526Den 2528 32 392 := @join r2526Packed 2526 r2526Den 2528 16 16 158 234 r2526G158 r2526G159
private theorem r2526S2560N32 : Budget r2526Packed 2526 r2526Den 2560 32 565 := @join r2526Packed 2526 r2526Den 2560 16 16 351 214 r2526G160 r2526G161
private theorem r2526S2592N32 : Budget r2526Packed 2526 r2526Den 2592 32 973 := @join r2526Packed 2526 r2526Den 2592 16 16 476 497 r2526G162 r2526G163
private theorem r2526S2624N32 : Budget r2526Packed 2526 r2526Den 2624 32 1151 := @join r2526Packed 2526 r2526Den 2624 16 16 397 754 r2526G164 r2526G165
private theorem r2526S2656N32 : Budget r2526Packed 2526 r2526Den 2656 32 1748 := @join r2526Packed 2526 r2526Den 2656 16 16 973 775 r2526G166 r2526G167
private theorem r2526S2688N20 : Budget r2526Packed 2526 r2526Den 2688 20 20 := @join r2526Packed 2526 r2526Den 2688 16 4 20 0 r2526G168 r2526G169
private theorem r2526S2304N64 : Budget r2526Packed 2526 r2526Den 2304 64 4 := @join r2526Packed 2526 r2526Den 2304 32 32 2 2 r2526S2304N32 r2526S2336N32
private theorem r2526S2368N64 : Budget r2526Packed 2526 r2526Den 2368 64 539 := @join r2526Packed 2526 r2526Den 2368 32 32 279 260 r2526S2368N32 r2526S2400N32
private theorem r2526S2432N64 : Budget r2526Packed 2526 r2526Den 2432 64 458 := @join r2526Packed 2526 r2526Den 2432 32 32 231 227 r2526S2432N32 r2526S2464N32
private theorem r2526S2496N64 : Budget r2526Packed 2526 r2526Den 2496 64 598 := @join r2526Packed 2526 r2526Den 2496 32 32 206 392 r2526S2496N32 r2526S2528N32
private theorem r2526S2560N64 : Budget r2526Packed 2526 r2526Den 2560 64 1538 := @join r2526Packed 2526 r2526Den 2560 32 32 565 973 r2526S2560N32 r2526S2592N32
private theorem r2526S2624N64 : Budget r2526Packed 2526 r2526Den 2624 64 2899 := @join r2526Packed 2526 r2526Den 2624 32 32 1151 1748 r2526S2624N32 r2526S2656N32
private theorem r2526S2304N128 : Budget r2526Packed 2526 r2526Den 2304 128 543 := @join r2526Packed 2526 r2526Den 2304 64 64 4 539 r2526S2304N64 r2526S2368N64
private theorem r2526S2432N128 : Budget r2526Packed 2526 r2526Den 2432 128 1056 := @join r2526Packed 2526 r2526Den 2432 64 64 458 598 r2526S2432N64 r2526S2496N64
private theorem r2526S2560N128 : Budget r2526Packed 2526 r2526Den 2560 128 4437 := @join r2526Packed 2526 r2526Den 2560 64 64 1538 2899 r2526S2560N64 r2526S2624N64
private theorem r2526S2304N256 : Budget r2526Packed 2526 r2526Den 2304 256 1599 := @join r2526Packed 2526 r2526Den 2304 128 128 543 1056 r2526S2304N128 r2526S2432N128
private theorem r2526S2560N148 : Budget r2526Packed 2526 r2526Den 2560 148 4457 := @join r2526Packed 2526 r2526Den 2560 128 20 4437 20 r2526S2560N128 r2526S2688N20
private theorem r2526S2304N404 : Budget r2526Packed 2526 r2526Den 2304 404 6056 := @join r2526Packed 2526 r2526Den 2304 256 148 1599 4457 r2526S2304N256 r2526S2560N148
theorem r2526Part3 : Budget r2526Packed 2526 r2526Den 2304 404 6056 := r2526S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
