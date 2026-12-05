import Round2uBatch2495Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2495G144 : Budget r2495Packed 2495 r2495Den 2304 16 1 := by decide +kernel
private theorem r2495G145 : Budget r2495Packed 2495 r2495Den 2320 16 1 := by decide +kernel
private theorem r2495G146 : Budget r2495Packed 2495 r2495Den 2336 16 1 := by decide +kernel
private theorem r2495G147 : Budget r2495Packed 2495 r2495Den 2352 16 1 := by decide +kernel
private theorem r2495G148 : Budget r2495Packed 2495 r2495Den 2368 16 3 := by decide +kernel
private theorem r2495G149 : Budget r2495Packed 2495 r2495Den 2384 16 116 := by decide +kernel
private theorem r2495G150 : Budget r2495Packed 2495 r2495Den 2400 16 46 := by decide +kernel
private theorem r2495G151 : Budget r2495Packed 2495 r2495Den 2416 16 29 := by decide +kernel
private theorem r2495G152 : Budget r2495Packed 2495 r2495Den 2432 16 59 := by decide +kernel
private theorem r2495G153 : Budget r2495Packed 2495 r2495Den 2448 16 39 := by decide +kernel
private theorem r2495G154 : Budget r2495Packed 2495 r2495Den 2464 16 51 := by decide +kernel
private theorem r2495G155 : Budget r2495Packed 2495 r2495Den 2480 16 63 := by decide +kernel
private theorem r2495G156 : Budget r2495Packed 2495 r2495Den 2496 16 39 := by decide +kernel
private theorem r2495G157 : Budget r2495Packed 2495 r2495Den 2512 16 34 := by decide +kernel
private theorem r2495G158 : Budget r2495Packed 2495 r2495Den 2528 16 42 := by decide +kernel
private theorem r2495G159 : Budget r2495Packed 2495 r2495Den 2544 16 56 := by decide +kernel
private theorem r2495G160 : Budget r2495Packed 2495 r2495Den 2560 16 131 := by decide +kernel
private theorem r2495G161 : Budget r2495Packed 2495 r2495Den 2576 16 69 := by decide +kernel
private theorem r2495G162 : Budget r2495Packed 2495 r2495Den 2592 16 95 := by decide +kernel
private theorem r2495G163 : Budget r2495Packed 2495 r2495Den 2608 16 230 := by decide +kernel
private theorem r2495G164 : Budget r2495Packed 2495 r2495Den 2624 16 120 := by decide +kernel
private theorem r2495G165 : Budget r2495Packed 2495 r2495Den 2640 16 323 := by decide +kernel
private theorem r2495G166 : Budget r2495Packed 2495 r2495Den 2656 16 282 := by decide +kernel
private theorem r2495G167 : Budget r2495Packed 2495 r2495Den 2672 16 156 := by decide +kernel
private theorem r2495G168 : Budget r2495Packed 2495 r2495Den 2688 16 6 := by decide +kernel
private theorem r2495G169 : Budget r2495Packed 2495 r2495Den 2704 4 0 := by decide +kernel
private theorem r2495S2304N32 : Budget r2495Packed 2495 r2495Den 2304 32 2 := @join r2495Packed 2495 r2495Den 2304 16 16 1 1 r2495G144 r2495G145
private theorem r2495S2336N32 : Budget r2495Packed 2495 r2495Den 2336 32 2 := @join r2495Packed 2495 r2495Den 2336 16 16 1 1 r2495G146 r2495G147
private theorem r2495S2368N32 : Budget r2495Packed 2495 r2495Den 2368 32 119 := @join r2495Packed 2495 r2495Den 2368 16 16 3 116 r2495G148 r2495G149
private theorem r2495S2400N32 : Budget r2495Packed 2495 r2495Den 2400 32 75 := @join r2495Packed 2495 r2495Den 2400 16 16 46 29 r2495G150 r2495G151
private theorem r2495S2432N32 : Budget r2495Packed 2495 r2495Den 2432 32 98 := @join r2495Packed 2495 r2495Den 2432 16 16 59 39 r2495G152 r2495G153
private theorem r2495S2464N32 : Budget r2495Packed 2495 r2495Den 2464 32 114 := @join r2495Packed 2495 r2495Den 2464 16 16 51 63 r2495G154 r2495G155
private theorem r2495S2496N32 : Budget r2495Packed 2495 r2495Den 2496 32 73 := @join r2495Packed 2495 r2495Den 2496 16 16 39 34 r2495G156 r2495G157
private theorem r2495S2528N32 : Budget r2495Packed 2495 r2495Den 2528 32 98 := @join r2495Packed 2495 r2495Den 2528 16 16 42 56 r2495G158 r2495G159
private theorem r2495S2560N32 : Budget r2495Packed 2495 r2495Den 2560 32 200 := @join r2495Packed 2495 r2495Den 2560 16 16 131 69 r2495G160 r2495G161
private theorem r2495S2592N32 : Budget r2495Packed 2495 r2495Den 2592 32 325 := @join r2495Packed 2495 r2495Den 2592 16 16 95 230 r2495G162 r2495G163
private theorem r2495S2624N32 : Budget r2495Packed 2495 r2495Den 2624 32 443 := @join r2495Packed 2495 r2495Den 2624 16 16 120 323 r2495G164 r2495G165
private theorem r2495S2656N32 : Budget r2495Packed 2495 r2495Den 2656 32 438 := @join r2495Packed 2495 r2495Den 2656 16 16 282 156 r2495G166 r2495G167
private theorem r2495S2688N20 : Budget r2495Packed 2495 r2495Den 2688 20 6 := @join r2495Packed 2495 r2495Den 2688 16 4 6 0 r2495G168 r2495G169
private theorem r2495S2304N64 : Budget r2495Packed 2495 r2495Den 2304 64 4 := @join r2495Packed 2495 r2495Den 2304 32 32 2 2 r2495S2304N32 r2495S2336N32
private theorem r2495S2368N64 : Budget r2495Packed 2495 r2495Den 2368 64 194 := @join r2495Packed 2495 r2495Den 2368 32 32 119 75 r2495S2368N32 r2495S2400N32
private theorem r2495S2432N64 : Budget r2495Packed 2495 r2495Den 2432 64 212 := @join r2495Packed 2495 r2495Den 2432 32 32 98 114 r2495S2432N32 r2495S2464N32
private theorem r2495S2496N64 : Budget r2495Packed 2495 r2495Den 2496 64 171 := @join r2495Packed 2495 r2495Den 2496 32 32 73 98 r2495S2496N32 r2495S2528N32
private theorem r2495S2560N64 : Budget r2495Packed 2495 r2495Den 2560 64 525 := @join r2495Packed 2495 r2495Den 2560 32 32 200 325 r2495S2560N32 r2495S2592N32
private theorem r2495S2624N64 : Budget r2495Packed 2495 r2495Den 2624 64 881 := @join r2495Packed 2495 r2495Den 2624 32 32 443 438 r2495S2624N32 r2495S2656N32
private theorem r2495S2304N128 : Budget r2495Packed 2495 r2495Den 2304 128 198 := @join r2495Packed 2495 r2495Den 2304 64 64 4 194 r2495S2304N64 r2495S2368N64
private theorem r2495S2432N128 : Budget r2495Packed 2495 r2495Den 2432 128 383 := @join r2495Packed 2495 r2495Den 2432 64 64 212 171 r2495S2432N64 r2495S2496N64
private theorem r2495S2560N128 : Budget r2495Packed 2495 r2495Den 2560 128 1406 := @join r2495Packed 2495 r2495Den 2560 64 64 525 881 r2495S2560N64 r2495S2624N64
private theorem r2495S2304N256 : Budget r2495Packed 2495 r2495Den 2304 256 581 := @join r2495Packed 2495 r2495Den 2304 128 128 198 383 r2495S2304N128 r2495S2432N128
private theorem r2495S2560N148 : Budget r2495Packed 2495 r2495Den 2560 148 1412 := @join r2495Packed 2495 r2495Den 2560 128 20 1406 6 r2495S2560N128 r2495S2688N20
private theorem r2495S2304N404 : Budget r2495Packed 2495 r2495Den 2304 404 1993 := @join r2495Packed 2495 r2495Den 2304 256 148 581 1412 r2495S2304N256 r2495S2560N148
theorem r2495Part3 : Budget r2495Packed 2495 r2495Den 2304 404 1993 := r2495S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
