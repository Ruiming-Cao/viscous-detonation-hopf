import Round2uBatch2498Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2498G144 : Budget r2498Packed 2498 r2498Den 2304 16 1 := by decide +kernel
private theorem r2498G145 : Budget r2498Packed 2498 r2498Den 2320 16 1 := by decide +kernel
private theorem r2498G146 : Budget r2498Packed 2498 r2498Den 2336 16 1 := by decide +kernel
private theorem r2498G147 : Budget r2498Packed 2498 r2498Den 2352 16 1 := by decide +kernel
private theorem r2498G148 : Budget r2498Packed 2498 r2498Den 2368 16 5 := by decide +kernel
private theorem r2498G149 : Budget r2498Packed 2498 r2498Den 2384 16 217 := by decide +kernel
private theorem r2498G150 : Budget r2498Packed 2498 r2498Den 2400 16 223 := by decide +kernel
private theorem r2498G151 : Budget r2498Packed 2498 r2498Den 2416 16 129 := by decide +kernel
private theorem r2498G152 : Budget r2498Packed 2498 r2498Den 2432 16 85 := by decide +kernel
private theorem r2498G153 : Budget r2498Packed 2498 r2498Den 2448 16 127 := by decide +kernel
private theorem r2498G154 : Budget r2498Packed 2498 r2498Den 2464 16 71 := by decide +kernel
private theorem r2498G155 : Budget r2498Packed 2498 r2498Den 2480 16 118 := by decide +kernel
private theorem r2498G156 : Budget r2498Packed 2498 r2498Den 2496 16 91 := by decide +kernel
private theorem r2498G157 : Budget r2498Packed 2498 r2498Den 2512 16 124 := by decide +kernel
private theorem r2498G158 : Budget r2498Packed 2498 r2498Den 2528 16 138 := by decide +kernel
private theorem r2498G159 : Budget r2498Packed 2498 r2498Den 2544 16 253 := by decide +kernel
private theorem r2498G160 : Budget r2498Packed 2498 r2498Den 2560 16 147 := by decide +kernel
private theorem r2498G161 : Budget r2498Packed 2498 r2498Den 2576 16 477 := by decide +kernel
private theorem r2498G162 : Budget r2498Packed 2498 r2498Den 2592 16 284 := by decide +kernel
private theorem r2498G163 : Budget r2498Packed 2498 r2498Den 2608 16 374 := by decide +kernel
private theorem r2498G164 : Budget r2498Packed 2498 r2498Den 2624 16 450 := by decide +kernel
private theorem r2498G165 : Budget r2498Packed 2498 r2498Den 2640 16 893 := by decide +kernel
private theorem r2498G166 : Budget r2498Packed 2498 r2498Den 2656 16 1013 := by decide +kernel
private theorem r2498G167 : Budget r2498Packed 2498 r2498Den 2672 16 1100 := by decide +kernel
private theorem r2498G168 : Budget r2498Packed 2498 r2498Den 2688 16 28 := by decide +kernel
private theorem r2498G169 : Budget r2498Packed 2498 r2498Den 2704 4 0 := by decide +kernel
private theorem r2498S2304N32 : Budget r2498Packed 2498 r2498Den 2304 32 2 := @join r2498Packed 2498 r2498Den 2304 16 16 1 1 r2498G144 r2498G145
private theorem r2498S2336N32 : Budget r2498Packed 2498 r2498Den 2336 32 2 := @join r2498Packed 2498 r2498Den 2336 16 16 1 1 r2498G146 r2498G147
private theorem r2498S2368N32 : Budget r2498Packed 2498 r2498Den 2368 32 222 := @join r2498Packed 2498 r2498Den 2368 16 16 5 217 r2498G148 r2498G149
private theorem r2498S2400N32 : Budget r2498Packed 2498 r2498Den 2400 32 352 := @join r2498Packed 2498 r2498Den 2400 16 16 223 129 r2498G150 r2498G151
private theorem r2498S2432N32 : Budget r2498Packed 2498 r2498Den 2432 32 212 := @join r2498Packed 2498 r2498Den 2432 16 16 85 127 r2498G152 r2498G153
private theorem r2498S2464N32 : Budget r2498Packed 2498 r2498Den 2464 32 189 := @join r2498Packed 2498 r2498Den 2464 16 16 71 118 r2498G154 r2498G155
private theorem r2498S2496N32 : Budget r2498Packed 2498 r2498Den 2496 32 215 := @join r2498Packed 2498 r2498Den 2496 16 16 91 124 r2498G156 r2498G157
private theorem r2498S2528N32 : Budget r2498Packed 2498 r2498Den 2528 32 391 := @join r2498Packed 2498 r2498Den 2528 16 16 138 253 r2498G158 r2498G159
private theorem r2498S2560N32 : Budget r2498Packed 2498 r2498Den 2560 32 624 := @join r2498Packed 2498 r2498Den 2560 16 16 147 477 r2498G160 r2498G161
private theorem r2498S2592N32 : Budget r2498Packed 2498 r2498Den 2592 32 658 := @join r2498Packed 2498 r2498Den 2592 16 16 284 374 r2498G162 r2498G163
private theorem r2498S2624N32 : Budget r2498Packed 2498 r2498Den 2624 32 1343 := @join r2498Packed 2498 r2498Den 2624 16 16 450 893 r2498G164 r2498G165
private theorem r2498S2656N32 : Budget r2498Packed 2498 r2498Den 2656 32 2113 := @join r2498Packed 2498 r2498Den 2656 16 16 1013 1100 r2498G166 r2498G167
private theorem r2498S2688N20 : Budget r2498Packed 2498 r2498Den 2688 20 28 := @join r2498Packed 2498 r2498Den 2688 16 4 28 0 r2498G168 r2498G169
private theorem r2498S2304N64 : Budget r2498Packed 2498 r2498Den 2304 64 4 := @join r2498Packed 2498 r2498Den 2304 32 32 2 2 r2498S2304N32 r2498S2336N32
private theorem r2498S2368N64 : Budget r2498Packed 2498 r2498Den 2368 64 574 := @join r2498Packed 2498 r2498Den 2368 32 32 222 352 r2498S2368N32 r2498S2400N32
private theorem r2498S2432N64 : Budget r2498Packed 2498 r2498Den 2432 64 401 := @join r2498Packed 2498 r2498Den 2432 32 32 212 189 r2498S2432N32 r2498S2464N32
private theorem r2498S2496N64 : Budget r2498Packed 2498 r2498Den 2496 64 606 := @join r2498Packed 2498 r2498Den 2496 32 32 215 391 r2498S2496N32 r2498S2528N32
private theorem r2498S2560N64 : Budget r2498Packed 2498 r2498Den 2560 64 1282 := @join r2498Packed 2498 r2498Den 2560 32 32 624 658 r2498S2560N32 r2498S2592N32
private theorem r2498S2624N64 : Budget r2498Packed 2498 r2498Den 2624 64 3456 := @join r2498Packed 2498 r2498Den 2624 32 32 1343 2113 r2498S2624N32 r2498S2656N32
private theorem r2498S2304N128 : Budget r2498Packed 2498 r2498Den 2304 128 578 := @join r2498Packed 2498 r2498Den 2304 64 64 4 574 r2498S2304N64 r2498S2368N64
private theorem r2498S2432N128 : Budget r2498Packed 2498 r2498Den 2432 128 1007 := @join r2498Packed 2498 r2498Den 2432 64 64 401 606 r2498S2432N64 r2498S2496N64
private theorem r2498S2560N128 : Budget r2498Packed 2498 r2498Den 2560 128 4738 := @join r2498Packed 2498 r2498Den 2560 64 64 1282 3456 r2498S2560N64 r2498S2624N64
private theorem r2498S2304N256 : Budget r2498Packed 2498 r2498Den 2304 256 1585 := @join r2498Packed 2498 r2498Den 2304 128 128 578 1007 r2498S2304N128 r2498S2432N128
private theorem r2498S2560N148 : Budget r2498Packed 2498 r2498Den 2560 148 4766 := @join r2498Packed 2498 r2498Den 2560 128 20 4738 28 r2498S2560N128 r2498S2688N20
private theorem r2498S2304N404 : Budget r2498Packed 2498 r2498Den 2304 404 6351 := @join r2498Packed 2498 r2498Den 2304 256 148 1585 4766 r2498S2304N256 r2498S2560N148
theorem r2498Part3 : Budget r2498Packed 2498 r2498Den 2304 404 6351 := r2498S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
