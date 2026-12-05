import Round2uBatch2629Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2629G144 : Budget r2629Packed 2629 r2629Den 2304 16 1 := by decide +kernel
private theorem r2629G145 : Budget r2629Packed 2629 r2629Den 2320 16 1 := by decide +kernel
private theorem r2629G146 : Budget r2629Packed 2629 r2629Den 2336 16 1 := by decide +kernel
private theorem r2629G147 : Budget r2629Packed 2629 r2629Den 2352 16 1 := by decide +kernel
private theorem r2629G148 : Budget r2629Packed 2629 r2629Den 2368 16 1 := by decide +kernel
private theorem r2629G149 : Budget r2629Packed 2629 r2629Den 2384 16 92 := by decide +kernel
private theorem r2629G150 : Budget r2629Packed 2629 r2629Den 2400 16 52 := by decide +kernel
private theorem r2629G151 : Budget r2629Packed 2629 r2629Den 2416 16 25 := by decide +kernel
private theorem r2629G152 : Budget r2629Packed 2629 r2629Den 2432 16 29 := by decide +kernel
private theorem r2629G153 : Budget r2629Packed 2629 r2629Den 2448 16 23 := by decide +kernel
private theorem r2629G154 : Budget r2629Packed 2629 r2629Den 2464 16 20 := by decide +kernel
private theorem r2629G155 : Budget r2629Packed 2629 r2629Den 2480 16 21 := by decide +kernel
private theorem r2629G156 : Budget r2629Packed 2629 r2629Den 2496 16 29 := by decide +kernel
private theorem r2629G157 : Budget r2629Packed 2629 r2629Den 2512 16 40 := by decide +kernel
private theorem r2629G158 : Budget r2629Packed 2629 r2629Den 2528 16 32 := by decide +kernel
private theorem r2629G159 : Budget r2629Packed 2629 r2629Den 2544 16 68 := by decide +kernel
private theorem r2629G160 : Budget r2629Packed 2629 r2629Den 2560 16 41 := by decide +kernel
private theorem r2629G161 : Budget r2629Packed 2629 r2629Den 2576 16 80 := by decide +kernel
private theorem r2629G162 : Budget r2629Packed 2629 r2629Den 2592 16 95 := by decide +kernel
private theorem r2629G163 : Budget r2629Packed 2629 r2629Den 2608 16 112 := by decide +kernel
private theorem r2629G164 : Budget r2629Packed 2629 r2629Den 2624 16 137 := by decide +kernel
private theorem r2629G165 : Budget r2629Packed 2629 r2629Den 2640 16 298 := by decide +kernel
private theorem r2629G166 : Budget r2629Packed 2629 r2629Den 2656 16 245 := by decide +kernel
private theorem r2629G167 : Budget r2629Packed 2629 r2629Den 2672 16 253 := by decide +kernel
private theorem r2629G168 : Budget r2629Packed 2629 r2629Den 2688 16 5 := by decide +kernel
private theorem r2629G169 : Budget r2629Packed 2629 r2629Den 2704 4 0 := by decide +kernel
private theorem r2629S2304N32 : Budget r2629Packed 2629 r2629Den 2304 32 2 := @join r2629Packed 2629 r2629Den 2304 16 16 1 1 r2629G144 r2629G145
private theorem r2629S2336N32 : Budget r2629Packed 2629 r2629Den 2336 32 2 := @join r2629Packed 2629 r2629Den 2336 16 16 1 1 r2629G146 r2629G147
private theorem r2629S2368N32 : Budget r2629Packed 2629 r2629Den 2368 32 93 := @join r2629Packed 2629 r2629Den 2368 16 16 1 92 r2629G148 r2629G149
private theorem r2629S2400N32 : Budget r2629Packed 2629 r2629Den 2400 32 77 := @join r2629Packed 2629 r2629Den 2400 16 16 52 25 r2629G150 r2629G151
private theorem r2629S2432N32 : Budget r2629Packed 2629 r2629Den 2432 32 52 := @join r2629Packed 2629 r2629Den 2432 16 16 29 23 r2629G152 r2629G153
private theorem r2629S2464N32 : Budget r2629Packed 2629 r2629Den 2464 32 41 := @join r2629Packed 2629 r2629Den 2464 16 16 20 21 r2629G154 r2629G155
private theorem r2629S2496N32 : Budget r2629Packed 2629 r2629Den 2496 32 69 := @join r2629Packed 2629 r2629Den 2496 16 16 29 40 r2629G156 r2629G157
private theorem r2629S2528N32 : Budget r2629Packed 2629 r2629Den 2528 32 100 := @join r2629Packed 2629 r2629Den 2528 16 16 32 68 r2629G158 r2629G159
private theorem r2629S2560N32 : Budget r2629Packed 2629 r2629Den 2560 32 121 := @join r2629Packed 2629 r2629Den 2560 16 16 41 80 r2629G160 r2629G161
private theorem r2629S2592N32 : Budget r2629Packed 2629 r2629Den 2592 32 207 := @join r2629Packed 2629 r2629Den 2592 16 16 95 112 r2629G162 r2629G163
private theorem r2629S2624N32 : Budget r2629Packed 2629 r2629Den 2624 32 435 := @join r2629Packed 2629 r2629Den 2624 16 16 137 298 r2629G164 r2629G165
private theorem r2629S2656N32 : Budget r2629Packed 2629 r2629Den 2656 32 498 := @join r2629Packed 2629 r2629Den 2656 16 16 245 253 r2629G166 r2629G167
private theorem r2629S2688N20 : Budget r2629Packed 2629 r2629Den 2688 20 5 := @join r2629Packed 2629 r2629Den 2688 16 4 5 0 r2629G168 r2629G169
private theorem r2629S2304N64 : Budget r2629Packed 2629 r2629Den 2304 64 4 := @join r2629Packed 2629 r2629Den 2304 32 32 2 2 r2629S2304N32 r2629S2336N32
private theorem r2629S2368N64 : Budget r2629Packed 2629 r2629Den 2368 64 170 := @join r2629Packed 2629 r2629Den 2368 32 32 93 77 r2629S2368N32 r2629S2400N32
private theorem r2629S2432N64 : Budget r2629Packed 2629 r2629Den 2432 64 93 := @join r2629Packed 2629 r2629Den 2432 32 32 52 41 r2629S2432N32 r2629S2464N32
private theorem r2629S2496N64 : Budget r2629Packed 2629 r2629Den 2496 64 169 := @join r2629Packed 2629 r2629Den 2496 32 32 69 100 r2629S2496N32 r2629S2528N32
private theorem r2629S2560N64 : Budget r2629Packed 2629 r2629Den 2560 64 328 := @join r2629Packed 2629 r2629Den 2560 32 32 121 207 r2629S2560N32 r2629S2592N32
private theorem r2629S2624N64 : Budget r2629Packed 2629 r2629Den 2624 64 933 := @join r2629Packed 2629 r2629Den 2624 32 32 435 498 r2629S2624N32 r2629S2656N32
private theorem r2629S2304N128 : Budget r2629Packed 2629 r2629Den 2304 128 174 := @join r2629Packed 2629 r2629Den 2304 64 64 4 170 r2629S2304N64 r2629S2368N64
private theorem r2629S2432N128 : Budget r2629Packed 2629 r2629Den 2432 128 262 := @join r2629Packed 2629 r2629Den 2432 64 64 93 169 r2629S2432N64 r2629S2496N64
private theorem r2629S2560N128 : Budget r2629Packed 2629 r2629Den 2560 128 1261 := @join r2629Packed 2629 r2629Den 2560 64 64 328 933 r2629S2560N64 r2629S2624N64
private theorem r2629S2304N256 : Budget r2629Packed 2629 r2629Den 2304 256 436 := @join r2629Packed 2629 r2629Den 2304 128 128 174 262 r2629S2304N128 r2629S2432N128
private theorem r2629S2560N148 : Budget r2629Packed 2629 r2629Den 2560 148 1266 := @join r2629Packed 2629 r2629Den 2560 128 20 1261 5 r2629S2560N128 r2629S2688N20
private theorem r2629S2304N404 : Budget r2629Packed 2629 r2629Den 2304 404 1702 := @join r2629Packed 2629 r2629Den 2304 256 148 436 1266 r2629S2304N256 r2629S2560N148
theorem r2629Part3 : Budget r2629Packed 2629 r2629Den 2304 404 1702 := r2629S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
