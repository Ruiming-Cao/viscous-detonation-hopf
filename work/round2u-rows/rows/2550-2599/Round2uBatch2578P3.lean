import Round2uBatch2578Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2578G144 : Budget r2578Packed 2578 r2578Den 2304 16 1 := by decide +kernel
private theorem r2578G145 : Budget r2578Packed 2578 r2578Den 2320 16 1 := by decide +kernel
private theorem r2578G146 : Budget r2578Packed 2578 r2578Den 2336 16 1 := by decide +kernel
private theorem r2578G147 : Budget r2578Packed 2578 r2578Den 2352 16 1 := by decide +kernel
private theorem r2578G148 : Budget r2578Packed 2578 r2578Den 2368 16 2 := by decide +kernel
private theorem r2578G149 : Budget r2578Packed 2578 r2578Den 2384 16 186 := by decide +kernel
private theorem r2578G150 : Budget r2578Packed 2578 r2578Den 2400 16 198 := by decide +kernel
private theorem r2578G151 : Budget r2578Packed 2578 r2578Den 2416 16 124 := by decide +kernel
private theorem r2578G152 : Budget r2578Packed 2578 r2578Den 2432 16 141 := by decide +kernel
private theorem r2578G153 : Budget r2578Packed 2578 r2578Den 2448 16 98 := by decide +kernel
private theorem r2578G154 : Budget r2578Packed 2578 r2578Den 2464 16 56 := by decide +kernel
private theorem r2578G155 : Budget r2578Packed 2578 r2578Den 2480 16 55 := by decide +kernel
private theorem r2578G156 : Budget r2578Packed 2578 r2578Den 2496 16 93 := by decide +kernel
private theorem r2578G157 : Budget r2578Packed 2578 r2578Den 2512 16 110 := by decide +kernel
private theorem r2578G158 : Budget r2578Packed 2578 r2578Den 2528 16 54 := by decide +kernel
private theorem r2578G159 : Budget r2578Packed 2578 r2578Den 2544 16 280 := by decide +kernel
private theorem r2578G160 : Budget r2578Packed 2578 r2578Den 2560 16 194 := by decide +kernel
private theorem r2578G161 : Budget r2578Packed 2578 r2578Den 2576 16 134 := by decide +kernel
private theorem r2578G162 : Budget r2578Packed 2578 r2578Den 2592 16 374 := by decide +kernel
private theorem r2578G163 : Budget r2578Packed 2578 r2578Den 2608 16 503 := by decide +kernel
private theorem r2578G164 : Budget r2578Packed 2578 r2578Den 2624 16 295 := by decide +kernel
private theorem r2578G165 : Budget r2578Packed 2578 r2578Den 2640 16 520 := by decide +kernel
private theorem r2578G166 : Budget r2578Packed 2578 r2578Den 2656 16 1091 := by decide +kernel
private theorem r2578G167 : Budget r2578Packed 2578 r2578Den 2672 16 454 := by decide +kernel
private theorem r2578G168 : Budget r2578Packed 2578 r2578Den 2688 16 15 := by decide +kernel
private theorem r2578G169 : Budget r2578Packed 2578 r2578Den 2704 4 0 := by decide +kernel
private theorem r2578S2304N32 : Budget r2578Packed 2578 r2578Den 2304 32 2 := @join r2578Packed 2578 r2578Den 2304 16 16 1 1 r2578G144 r2578G145
private theorem r2578S2336N32 : Budget r2578Packed 2578 r2578Den 2336 32 2 := @join r2578Packed 2578 r2578Den 2336 16 16 1 1 r2578G146 r2578G147
private theorem r2578S2368N32 : Budget r2578Packed 2578 r2578Den 2368 32 188 := @join r2578Packed 2578 r2578Den 2368 16 16 2 186 r2578G148 r2578G149
private theorem r2578S2400N32 : Budget r2578Packed 2578 r2578Den 2400 32 322 := @join r2578Packed 2578 r2578Den 2400 16 16 198 124 r2578G150 r2578G151
private theorem r2578S2432N32 : Budget r2578Packed 2578 r2578Den 2432 32 239 := @join r2578Packed 2578 r2578Den 2432 16 16 141 98 r2578G152 r2578G153
private theorem r2578S2464N32 : Budget r2578Packed 2578 r2578Den 2464 32 111 := @join r2578Packed 2578 r2578Den 2464 16 16 56 55 r2578G154 r2578G155
private theorem r2578S2496N32 : Budget r2578Packed 2578 r2578Den 2496 32 203 := @join r2578Packed 2578 r2578Den 2496 16 16 93 110 r2578G156 r2578G157
private theorem r2578S2528N32 : Budget r2578Packed 2578 r2578Den 2528 32 334 := @join r2578Packed 2578 r2578Den 2528 16 16 54 280 r2578G158 r2578G159
private theorem r2578S2560N32 : Budget r2578Packed 2578 r2578Den 2560 32 328 := @join r2578Packed 2578 r2578Den 2560 16 16 194 134 r2578G160 r2578G161
private theorem r2578S2592N32 : Budget r2578Packed 2578 r2578Den 2592 32 877 := @join r2578Packed 2578 r2578Den 2592 16 16 374 503 r2578G162 r2578G163
private theorem r2578S2624N32 : Budget r2578Packed 2578 r2578Den 2624 32 815 := @join r2578Packed 2578 r2578Den 2624 16 16 295 520 r2578G164 r2578G165
private theorem r2578S2656N32 : Budget r2578Packed 2578 r2578Den 2656 32 1545 := @join r2578Packed 2578 r2578Den 2656 16 16 1091 454 r2578G166 r2578G167
private theorem r2578S2688N20 : Budget r2578Packed 2578 r2578Den 2688 20 15 := @join r2578Packed 2578 r2578Den 2688 16 4 15 0 r2578G168 r2578G169
private theorem r2578S2304N64 : Budget r2578Packed 2578 r2578Den 2304 64 4 := @join r2578Packed 2578 r2578Den 2304 32 32 2 2 r2578S2304N32 r2578S2336N32
private theorem r2578S2368N64 : Budget r2578Packed 2578 r2578Den 2368 64 510 := @join r2578Packed 2578 r2578Den 2368 32 32 188 322 r2578S2368N32 r2578S2400N32
private theorem r2578S2432N64 : Budget r2578Packed 2578 r2578Den 2432 64 350 := @join r2578Packed 2578 r2578Den 2432 32 32 239 111 r2578S2432N32 r2578S2464N32
private theorem r2578S2496N64 : Budget r2578Packed 2578 r2578Den 2496 64 537 := @join r2578Packed 2578 r2578Den 2496 32 32 203 334 r2578S2496N32 r2578S2528N32
private theorem r2578S2560N64 : Budget r2578Packed 2578 r2578Den 2560 64 1205 := @join r2578Packed 2578 r2578Den 2560 32 32 328 877 r2578S2560N32 r2578S2592N32
private theorem r2578S2624N64 : Budget r2578Packed 2578 r2578Den 2624 64 2360 := @join r2578Packed 2578 r2578Den 2624 32 32 815 1545 r2578S2624N32 r2578S2656N32
private theorem r2578S2304N128 : Budget r2578Packed 2578 r2578Den 2304 128 514 := @join r2578Packed 2578 r2578Den 2304 64 64 4 510 r2578S2304N64 r2578S2368N64
private theorem r2578S2432N128 : Budget r2578Packed 2578 r2578Den 2432 128 887 := @join r2578Packed 2578 r2578Den 2432 64 64 350 537 r2578S2432N64 r2578S2496N64
private theorem r2578S2560N128 : Budget r2578Packed 2578 r2578Den 2560 128 3565 := @join r2578Packed 2578 r2578Den 2560 64 64 1205 2360 r2578S2560N64 r2578S2624N64
private theorem r2578S2304N256 : Budget r2578Packed 2578 r2578Den 2304 256 1401 := @join r2578Packed 2578 r2578Den 2304 128 128 514 887 r2578S2304N128 r2578S2432N128
private theorem r2578S2560N148 : Budget r2578Packed 2578 r2578Den 2560 148 3580 := @join r2578Packed 2578 r2578Den 2560 128 20 3565 15 r2578S2560N128 r2578S2688N20
private theorem r2578S2304N404 : Budget r2578Packed 2578 r2578Den 2304 404 4981 := @join r2578Packed 2578 r2578Den 2304 256 148 1401 3580 r2578S2304N256 r2578S2560N148
theorem r2578Part3 : Budget r2578Packed 2578 r2578Den 2304 404 4981 := r2578S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
