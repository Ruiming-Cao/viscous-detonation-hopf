import Round2uBatch2367Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2367G144 : Budget r2367Packed 2367 r2367Den 2304 16 1 := by decide +kernel
private theorem r2367G145 : Budget r2367Packed 2367 r2367Den 2320 16 1 := by decide +kernel
private theorem r2367G146 : Budget r2367Packed 2367 r2367Den 2336 16 8 := by decide +kernel
private theorem r2367G147 : Budget r2367Packed 2367 r2367Den 2352 16 28 := by decide +kernel
private theorem r2367G148 : Budget r2367Packed 2367 r2367Den 2368 16 14 := by decide +kernel
private theorem r2367G149 : Budget r2367Packed 2367 r2367Den 2384 16 7 := by decide +kernel
private theorem r2367G150 : Budget r2367Packed 2367 r2367Den 2400 16 8 := by decide +kernel
private theorem r2367G151 : Budget r2367Packed 2367 r2367Den 2416 16 5 := by decide +kernel
private theorem r2367G152 : Budget r2367Packed 2367 r2367Den 2432 16 5 := by decide +kernel
private theorem r2367G153 : Budget r2367Packed 2367 r2367Den 2448 16 4 := by decide +kernel
private theorem r2367G154 : Budget r2367Packed 2367 r2367Den 2464 16 3 := by decide +kernel
private theorem r2367G155 : Budget r2367Packed 2367 r2367Den 2480 16 3 := by decide +kernel
private theorem r2367G156 : Budget r2367Packed 2367 r2367Den 2496 16 6 := by decide +kernel
private theorem r2367G157 : Budget r2367Packed 2367 r2367Den 2512 16 3 := by decide +kernel
private theorem r2367G158 : Budget r2367Packed 2367 r2367Den 2528 16 5 := by decide +kernel
private theorem r2367G159 : Budget r2367Packed 2367 r2367Den 2544 16 11 := by decide +kernel
private theorem r2367G160 : Budget r2367Packed 2367 r2367Den 2560 16 10 := by decide +kernel
private theorem r2367G161 : Budget r2367Packed 2367 r2367Den 2576 16 12 := by decide +kernel
private theorem r2367G162 : Budget r2367Packed 2367 r2367Den 2592 16 27 := by decide +kernel
private theorem r2367G163 : Budget r2367Packed 2367 r2367Den 2608 16 21 := by decide +kernel
private theorem r2367G164 : Budget r2367Packed 2367 r2367Den 2624 16 13 := by decide +kernel
private theorem r2367G165 : Budget r2367Packed 2367 r2367Den 2640 16 28 := by decide +kernel
private theorem r2367G166 : Budget r2367Packed 2367 r2367Den 2656 16 39 := by decide +kernel
private theorem r2367G167 : Budget r2367Packed 2367 r2367Den 2672 16 59 := by decide +kernel
private theorem r2367G168 : Budget r2367Packed 2367 r2367Den 2688 16 1 := by decide +kernel
private theorem r2367G169 : Budget r2367Packed 2367 r2367Den 2704 4 0 := by decide +kernel
private theorem r2367S2304N32 : Budget r2367Packed 2367 r2367Den 2304 32 2 := @join r2367Packed 2367 r2367Den 2304 16 16 1 1 r2367G144 r2367G145
private theorem r2367S2336N32 : Budget r2367Packed 2367 r2367Den 2336 32 36 := @join r2367Packed 2367 r2367Den 2336 16 16 8 28 r2367G146 r2367G147
private theorem r2367S2368N32 : Budget r2367Packed 2367 r2367Den 2368 32 21 := @join r2367Packed 2367 r2367Den 2368 16 16 14 7 r2367G148 r2367G149
private theorem r2367S2400N32 : Budget r2367Packed 2367 r2367Den 2400 32 13 := @join r2367Packed 2367 r2367Den 2400 16 16 8 5 r2367G150 r2367G151
private theorem r2367S2432N32 : Budget r2367Packed 2367 r2367Den 2432 32 9 := @join r2367Packed 2367 r2367Den 2432 16 16 5 4 r2367G152 r2367G153
private theorem r2367S2464N32 : Budget r2367Packed 2367 r2367Den 2464 32 6 := @join r2367Packed 2367 r2367Den 2464 16 16 3 3 r2367G154 r2367G155
private theorem r2367S2496N32 : Budget r2367Packed 2367 r2367Den 2496 32 9 := @join r2367Packed 2367 r2367Den 2496 16 16 6 3 r2367G156 r2367G157
private theorem r2367S2528N32 : Budget r2367Packed 2367 r2367Den 2528 32 16 := @join r2367Packed 2367 r2367Den 2528 16 16 5 11 r2367G158 r2367G159
private theorem r2367S2560N32 : Budget r2367Packed 2367 r2367Den 2560 32 22 := @join r2367Packed 2367 r2367Den 2560 16 16 10 12 r2367G160 r2367G161
private theorem r2367S2592N32 : Budget r2367Packed 2367 r2367Den 2592 32 48 := @join r2367Packed 2367 r2367Den 2592 16 16 27 21 r2367G162 r2367G163
private theorem r2367S2624N32 : Budget r2367Packed 2367 r2367Den 2624 32 41 := @join r2367Packed 2367 r2367Den 2624 16 16 13 28 r2367G164 r2367G165
private theorem r2367S2656N32 : Budget r2367Packed 2367 r2367Den 2656 32 98 := @join r2367Packed 2367 r2367Den 2656 16 16 39 59 r2367G166 r2367G167
private theorem r2367S2688N20 : Budget r2367Packed 2367 r2367Den 2688 20 1 := @join r2367Packed 2367 r2367Den 2688 16 4 1 0 r2367G168 r2367G169
private theorem r2367S2304N64 : Budget r2367Packed 2367 r2367Den 2304 64 38 := @join r2367Packed 2367 r2367Den 2304 32 32 2 36 r2367S2304N32 r2367S2336N32
private theorem r2367S2368N64 : Budget r2367Packed 2367 r2367Den 2368 64 34 := @join r2367Packed 2367 r2367Den 2368 32 32 21 13 r2367S2368N32 r2367S2400N32
private theorem r2367S2432N64 : Budget r2367Packed 2367 r2367Den 2432 64 15 := @join r2367Packed 2367 r2367Den 2432 32 32 9 6 r2367S2432N32 r2367S2464N32
private theorem r2367S2496N64 : Budget r2367Packed 2367 r2367Den 2496 64 25 := @join r2367Packed 2367 r2367Den 2496 32 32 9 16 r2367S2496N32 r2367S2528N32
private theorem r2367S2560N64 : Budget r2367Packed 2367 r2367Den 2560 64 70 := @join r2367Packed 2367 r2367Den 2560 32 32 22 48 r2367S2560N32 r2367S2592N32
private theorem r2367S2624N64 : Budget r2367Packed 2367 r2367Den 2624 64 139 := @join r2367Packed 2367 r2367Den 2624 32 32 41 98 r2367S2624N32 r2367S2656N32
private theorem r2367S2304N128 : Budget r2367Packed 2367 r2367Den 2304 128 72 := @join r2367Packed 2367 r2367Den 2304 64 64 38 34 r2367S2304N64 r2367S2368N64
private theorem r2367S2432N128 : Budget r2367Packed 2367 r2367Den 2432 128 40 := @join r2367Packed 2367 r2367Den 2432 64 64 15 25 r2367S2432N64 r2367S2496N64
private theorem r2367S2560N128 : Budget r2367Packed 2367 r2367Den 2560 128 209 := @join r2367Packed 2367 r2367Den 2560 64 64 70 139 r2367S2560N64 r2367S2624N64
private theorem r2367S2304N256 : Budget r2367Packed 2367 r2367Den 2304 256 112 := @join r2367Packed 2367 r2367Den 2304 128 128 72 40 r2367S2304N128 r2367S2432N128
private theorem r2367S2560N148 : Budget r2367Packed 2367 r2367Den 2560 148 210 := @join r2367Packed 2367 r2367Den 2560 128 20 209 1 r2367S2560N128 r2367S2688N20
private theorem r2367S2304N404 : Budget r2367Packed 2367 r2367Den 2304 404 322 := @join r2367Packed 2367 r2367Den 2304 256 148 112 210 r2367S2304N256 r2367S2560N148
theorem r2367Part3 : Budget r2367Packed 2367 r2367Den 2304 404 322 := r2367S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
