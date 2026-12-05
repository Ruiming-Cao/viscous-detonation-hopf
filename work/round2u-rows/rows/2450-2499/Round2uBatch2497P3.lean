import Round2uBatch2497Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2497G144 : Budget r2497Packed 2497 r2497Den 2304 16 1 := by decide +kernel
private theorem r2497G145 : Budget r2497Packed 2497 r2497Den 2320 16 1 := by decide +kernel
private theorem r2497G146 : Budget r2497Packed 2497 r2497Den 2336 16 1 := by decide +kernel
private theorem r2497G147 : Budget r2497Packed 2497 r2497Den 2352 16 1 := by decide +kernel
private theorem r2497G148 : Budget r2497Packed 2497 r2497Den 2368 16 2 := by decide +kernel
private theorem r2497G149 : Budget r2497Packed 2497 r2497Den 2384 16 143 := by decide +kernel
private theorem r2497G150 : Budget r2497Packed 2497 r2497Den 2400 16 232 := by decide +kernel
private theorem r2497G151 : Budget r2497Packed 2497 r2497Den 2416 16 79 := by decide +kernel
private theorem r2497G152 : Budget r2497Packed 2497 r2497Den 2432 16 78 := by decide +kernel
private theorem r2497G153 : Budget r2497Packed 2497 r2497Den 2448 16 80 := by decide +kernel
private theorem r2497G154 : Budget r2497Packed 2497 r2497Den 2464 16 52 := by decide +kernel
private theorem r2497G155 : Budget r2497Packed 2497 r2497Den 2480 16 68 := by decide +kernel
private theorem r2497G156 : Budget r2497Packed 2497 r2497Den 2496 16 74 := by decide +kernel
private theorem r2497G157 : Budget r2497Packed 2497 r2497Den 2512 16 90 := by decide +kernel
private theorem r2497G158 : Budget r2497Packed 2497 r2497Den 2528 16 54 := by decide +kernel
private theorem r2497G159 : Budget r2497Packed 2497 r2497Den 2544 16 137 := by decide +kernel
private theorem r2497G160 : Budget r2497Packed 2497 r2497Den 2560 16 172 := by decide +kernel
private theorem r2497G161 : Budget r2497Packed 2497 r2497Den 2576 16 95 := by decide +kernel
private theorem r2497G162 : Budget r2497Packed 2497 r2497Den 2592 16 218 := by decide +kernel
private theorem r2497G163 : Budget r2497Packed 2497 r2497Den 2608 16 491 := by decide +kernel
private theorem r2497G164 : Budget r2497Packed 2497 r2497Den 2624 16 234 := by decide +kernel
private theorem r2497G165 : Budget r2497Packed 2497 r2497Den 2640 16 650 := by decide +kernel
private theorem r2497G166 : Budget r2497Packed 2497 r2497Den 2656 16 717 := by decide +kernel
private theorem r2497G167 : Budget r2497Packed 2497 r2497Den 2672 16 461 := by decide +kernel
private theorem r2497G168 : Budget r2497Packed 2497 r2497Den 2688 16 14 := by decide +kernel
private theorem r2497G169 : Budget r2497Packed 2497 r2497Den 2704 4 0 := by decide +kernel
private theorem r2497S2304N32 : Budget r2497Packed 2497 r2497Den 2304 32 2 := @join r2497Packed 2497 r2497Den 2304 16 16 1 1 r2497G144 r2497G145
private theorem r2497S2336N32 : Budget r2497Packed 2497 r2497Den 2336 32 2 := @join r2497Packed 2497 r2497Den 2336 16 16 1 1 r2497G146 r2497G147
private theorem r2497S2368N32 : Budget r2497Packed 2497 r2497Den 2368 32 145 := @join r2497Packed 2497 r2497Den 2368 16 16 2 143 r2497G148 r2497G149
private theorem r2497S2400N32 : Budget r2497Packed 2497 r2497Den 2400 32 311 := @join r2497Packed 2497 r2497Den 2400 16 16 232 79 r2497G150 r2497G151
private theorem r2497S2432N32 : Budget r2497Packed 2497 r2497Den 2432 32 158 := @join r2497Packed 2497 r2497Den 2432 16 16 78 80 r2497G152 r2497G153
private theorem r2497S2464N32 : Budget r2497Packed 2497 r2497Den 2464 32 120 := @join r2497Packed 2497 r2497Den 2464 16 16 52 68 r2497G154 r2497G155
private theorem r2497S2496N32 : Budget r2497Packed 2497 r2497Den 2496 32 164 := @join r2497Packed 2497 r2497Den 2496 16 16 74 90 r2497G156 r2497G157
private theorem r2497S2528N32 : Budget r2497Packed 2497 r2497Den 2528 32 191 := @join r2497Packed 2497 r2497Den 2528 16 16 54 137 r2497G158 r2497G159
private theorem r2497S2560N32 : Budget r2497Packed 2497 r2497Den 2560 32 267 := @join r2497Packed 2497 r2497Den 2560 16 16 172 95 r2497G160 r2497G161
private theorem r2497S2592N32 : Budget r2497Packed 2497 r2497Den 2592 32 709 := @join r2497Packed 2497 r2497Den 2592 16 16 218 491 r2497G162 r2497G163
private theorem r2497S2624N32 : Budget r2497Packed 2497 r2497Den 2624 32 884 := @join r2497Packed 2497 r2497Den 2624 16 16 234 650 r2497G164 r2497G165
private theorem r2497S2656N32 : Budget r2497Packed 2497 r2497Den 2656 32 1178 := @join r2497Packed 2497 r2497Den 2656 16 16 717 461 r2497G166 r2497G167
private theorem r2497S2688N20 : Budget r2497Packed 2497 r2497Den 2688 20 14 := @join r2497Packed 2497 r2497Den 2688 16 4 14 0 r2497G168 r2497G169
private theorem r2497S2304N64 : Budget r2497Packed 2497 r2497Den 2304 64 4 := @join r2497Packed 2497 r2497Den 2304 32 32 2 2 r2497S2304N32 r2497S2336N32
private theorem r2497S2368N64 : Budget r2497Packed 2497 r2497Den 2368 64 456 := @join r2497Packed 2497 r2497Den 2368 32 32 145 311 r2497S2368N32 r2497S2400N32
private theorem r2497S2432N64 : Budget r2497Packed 2497 r2497Den 2432 64 278 := @join r2497Packed 2497 r2497Den 2432 32 32 158 120 r2497S2432N32 r2497S2464N32
private theorem r2497S2496N64 : Budget r2497Packed 2497 r2497Den 2496 64 355 := @join r2497Packed 2497 r2497Den 2496 32 32 164 191 r2497S2496N32 r2497S2528N32
private theorem r2497S2560N64 : Budget r2497Packed 2497 r2497Den 2560 64 976 := @join r2497Packed 2497 r2497Den 2560 32 32 267 709 r2497S2560N32 r2497S2592N32
private theorem r2497S2624N64 : Budget r2497Packed 2497 r2497Den 2624 64 2062 := @join r2497Packed 2497 r2497Den 2624 32 32 884 1178 r2497S2624N32 r2497S2656N32
private theorem r2497S2304N128 : Budget r2497Packed 2497 r2497Den 2304 128 460 := @join r2497Packed 2497 r2497Den 2304 64 64 4 456 r2497S2304N64 r2497S2368N64
private theorem r2497S2432N128 : Budget r2497Packed 2497 r2497Den 2432 128 633 := @join r2497Packed 2497 r2497Den 2432 64 64 278 355 r2497S2432N64 r2497S2496N64
private theorem r2497S2560N128 : Budget r2497Packed 2497 r2497Den 2560 128 3038 := @join r2497Packed 2497 r2497Den 2560 64 64 976 2062 r2497S2560N64 r2497S2624N64
private theorem r2497S2304N256 : Budget r2497Packed 2497 r2497Den 2304 256 1093 := @join r2497Packed 2497 r2497Den 2304 128 128 460 633 r2497S2304N128 r2497S2432N128
private theorem r2497S2560N148 : Budget r2497Packed 2497 r2497Den 2560 148 3052 := @join r2497Packed 2497 r2497Den 2560 128 20 3038 14 r2497S2560N128 r2497S2688N20
private theorem r2497S2304N404 : Budget r2497Packed 2497 r2497Den 2304 404 4145 := @join r2497Packed 2497 r2497Den 2304 256 148 1093 3052 r2497S2304N256 r2497S2560N148
theorem r2497Part3 : Budget r2497Packed 2497 r2497Den 2304 404 4145 := r2497S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
