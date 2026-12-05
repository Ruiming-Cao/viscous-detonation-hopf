import Round2uBatch2598Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2598G144 : Budget r2598Packed 2598 r2598Den 2304 16 1 := by decide +kernel
private theorem r2598G145 : Budget r2598Packed 2598 r2598Den 2320 16 1 := by decide +kernel
private theorem r2598G146 : Budget r2598Packed 2598 r2598Den 2336 16 1 := by decide +kernel
private theorem r2598G147 : Budget r2598Packed 2598 r2598Den 2352 16 1 := by decide +kernel
private theorem r2598G148 : Budget r2598Packed 2598 r2598Den 2368 16 2 := by decide +kernel
private theorem r2598G149 : Budget r2598Packed 2598 r2598Den 2384 16 180 := by decide +kernel
private theorem r2598G150 : Budget r2598Packed 2598 r2598Den 2400 16 111 := by decide +kernel
private theorem r2598G151 : Budget r2598Packed 2598 r2598Den 2416 16 128 := by decide +kernel
private theorem r2598G152 : Budget r2598Packed 2598 r2598Den 2432 16 82 := by decide +kernel
private theorem r2598G153 : Budget r2598Packed 2598 r2598Den 2448 16 74 := by decide +kernel
private theorem r2598G154 : Budget r2598Packed 2598 r2598Den 2464 16 68 := by decide +kernel
private theorem r2598G155 : Budget r2598Packed 2598 r2598Den 2480 16 67 := by decide +kernel
private theorem r2598G156 : Budget r2598Packed 2598 r2598Den 2496 16 79 := by decide +kernel
private theorem r2598G157 : Budget r2598Packed 2598 r2598Den 2512 16 83 := by decide +kernel
private theorem r2598G158 : Budget r2598Packed 2598 r2598Den 2528 16 81 := by decide +kernel
private theorem r2598G159 : Budget r2598Packed 2598 r2598Den 2544 16 148 := by decide +kernel
private theorem r2598G160 : Budget r2598Packed 2598 r2598Den 2560 16 177 := by decide +kernel
private theorem r2598G161 : Budget r2598Packed 2598 r2598Den 2576 16 150 := by decide +kernel
private theorem r2598G162 : Budget r2598Packed 2598 r2598Den 2592 16 188 := by decide +kernel
private theorem r2598G163 : Budget r2598Packed 2598 r2598Den 2608 16 345 := by decide +kernel
private theorem r2598G164 : Budget r2598Packed 2598 r2598Den 2624 16 284 := by decide +kernel
private theorem r2598G165 : Budget r2598Packed 2598 r2598Den 2640 16 451 := by decide +kernel
private theorem r2598G166 : Budget r2598Packed 2598 r2598Den 2656 16 498 := by decide +kernel
private theorem r2598G167 : Budget r2598Packed 2598 r2598Den 2672 16 573 := by decide +kernel
private theorem r2598G168 : Budget r2598Packed 2598 r2598Den 2688 16 15 := by decide +kernel
private theorem r2598G169 : Budget r2598Packed 2598 r2598Den 2704 4 0 := by decide +kernel
private theorem r2598S2304N32 : Budget r2598Packed 2598 r2598Den 2304 32 2 := @join r2598Packed 2598 r2598Den 2304 16 16 1 1 r2598G144 r2598G145
private theorem r2598S2336N32 : Budget r2598Packed 2598 r2598Den 2336 32 2 := @join r2598Packed 2598 r2598Den 2336 16 16 1 1 r2598G146 r2598G147
private theorem r2598S2368N32 : Budget r2598Packed 2598 r2598Den 2368 32 182 := @join r2598Packed 2598 r2598Den 2368 16 16 2 180 r2598G148 r2598G149
private theorem r2598S2400N32 : Budget r2598Packed 2598 r2598Den 2400 32 239 := @join r2598Packed 2598 r2598Den 2400 16 16 111 128 r2598G150 r2598G151
private theorem r2598S2432N32 : Budget r2598Packed 2598 r2598Den 2432 32 156 := @join r2598Packed 2598 r2598Den 2432 16 16 82 74 r2598G152 r2598G153
private theorem r2598S2464N32 : Budget r2598Packed 2598 r2598Den 2464 32 135 := @join r2598Packed 2598 r2598Den 2464 16 16 68 67 r2598G154 r2598G155
private theorem r2598S2496N32 : Budget r2598Packed 2598 r2598Den 2496 32 162 := @join r2598Packed 2598 r2598Den 2496 16 16 79 83 r2598G156 r2598G157
private theorem r2598S2528N32 : Budget r2598Packed 2598 r2598Den 2528 32 229 := @join r2598Packed 2598 r2598Den 2528 16 16 81 148 r2598G158 r2598G159
private theorem r2598S2560N32 : Budget r2598Packed 2598 r2598Den 2560 32 327 := @join r2598Packed 2598 r2598Den 2560 16 16 177 150 r2598G160 r2598G161
private theorem r2598S2592N32 : Budget r2598Packed 2598 r2598Den 2592 32 533 := @join r2598Packed 2598 r2598Den 2592 16 16 188 345 r2598G162 r2598G163
private theorem r2598S2624N32 : Budget r2598Packed 2598 r2598Den 2624 32 735 := @join r2598Packed 2598 r2598Den 2624 16 16 284 451 r2598G164 r2598G165
private theorem r2598S2656N32 : Budget r2598Packed 2598 r2598Den 2656 32 1071 := @join r2598Packed 2598 r2598Den 2656 16 16 498 573 r2598G166 r2598G167
private theorem r2598S2688N20 : Budget r2598Packed 2598 r2598Den 2688 20 15 := @join r2598Packed 2598 r2598Den 2688 16 4 15 0 r2598G168 r2598G169
private theorem r2598S2304N64 : Budget r2598Packed 2598 r2598Den 2304 64 4 := @join r2598Packed 2598 r2598Den 2304 32 32 2 2 r2598S2304N32 r2598S2336N32
private theorem r2598S2368N64 : Budget r2598Packed 2598 r2598Den 2368 64 421 := @join r2598Packed 2598 r2598Den 2368 32 32 182 239 r2598S2368N32 r2598S2400N32
private theorem r2598S2432N64 : Budget r2598Packed 2598 r2598Den 2432 64 291 := @join r2598Packed 2598 r2598Den 2432 32 32 156 135 r2598S2432N32 r2598S2464N32
private theorem r2598S2496N64 : Budget r2598Packed 2598 r2598Den 2496 64 391 := @join r2598Packed 2598 r2598Den 2496 32 32 162 229 r2598S2496N32 r2598S2528N32
private theorem r2598S2560N64 : Budget r2598Packed 2598 r2598Den 2560 64 860 := @join r2598Packed 2598 r2598Den 2560 32 32 327 533 r2598S2560N32 r2598S2592N32
private theorem r2598S2624N64 : Budget r2598Packed 2598 r2598Den 2624 64 1806 := @join r2598Packed 2598 r2598Den 2624 32 32 735 1071 r2598S2624N32 r2598S2656N32
private theorem r2598S2304N128 : Budget r2598Packed 2598 r2598Den 2304 128 425 := @join r2598Packed 2598 r2598Den 2304 64 64 4 421 r2598S2304N64 r2598S2368N64
private theorem r2598S2432N128 : Budget r2598Packed 2598 r2598Den 2432 128 682 := @join r2598Packed 2598 r2598Den 2432 64 64 291 391 r2598S2432N64 r2598S2496N64
private theorem r2598S2560N128 : Budget r2598Packed 2598 r2598Den 2560 128 2666 := @join r2598Packed 2598 r2598Den 2560 64 64 860 1806 r2598S2560N64 r2598S2624N64
private theorem r2598S2304N256 : Budget r2598Packed 2598 r2598Den 2304 256 1107 := @join r2598Packed 2598 r2598Den 2304 128 128 425 682 r2598S2304N128 r2598S2432N128
private theorem r2598S2560N148 : Budget r2598Packed 2598 r2598Den 2560 148 2681 := @join r2598Packed 2598 r2598Den 2560 128 20 2666 15 r2598S2560N128 r2598S2688N20
private theorem r2598S2304N404 : Budget r2598Packed 2598 r2598Den 2304 404 3788 := @join r2598Packed 2598 r2598Den 2304 256 148 1107 2681 r2598S2304N256 r2598S2560N148
theorem r2598Part3 : Budget r2598Packed 2598 r2598Den 2304 404 3788 := r2598S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
