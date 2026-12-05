import Round2uBatch2572Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2572G144 : Budget r2572Packed 2572 r2572Den 2304 16 1 := by decide +kernel
private theorem r2572G145 : Budget r2572Packed 2572 r2572Den 2320 16 1 := by decide +kernel
private theorem r2572G146 : Budget r2572Packed 2572 r2572Den 2336 16 1 := by decide +kernel
private theorem r2572G147 : Budget r2572Packed 2572 r2572Den 2352 16 1 := by decide +kernel
private theorem r2572G148 : Budget r2572Packed 2572 r2572Den 2368 16 1 := by decide +kernel
private theorem r2572G149 : Budget r2572Packed 2572 r2572Den 2384 16 29 := by decide +kernel
private theorem r2572G150 : Budget r2572Packed 2572 r2572Den 2400 16 16 := by decide +kernel
private theorem r2572G151 : Budget r2572Packed 2572 r2572Den 2416 16 19 := by decide +kernel
private theorem r2572G152 : Budget r2572Packed 2572 r2572Den 2432 16 17 := by decide +kernel
private theorem r2572G153 : Budget r2572Packed 2572 r2572Den 2448 16 9 := by decide +kernel
private theorem r2572G154 : Budget r2572Packed 2572 r2572Den 2464 16 10 := by decide +kernel
private theorem r2572G155 : Budget r2572Packed 2572 r2572Den 2480 16 11 := by decide +kernel
private theorem r2572G156 : Budget r2572Packed 2572 r2572Den 2496 16 15 := by decide +kernel
private theorem r2572G157 : Budget r2572Packed 2572 r2572Den 2512 16 13 := by decide +kernel
private theorem r2572G158 : Budget r2572Packed 2572 r2572Den 2528 16 25 := by decide +kernel
private theorem r2572G159 : Budget r2572Packed 2572 r2572Den 2544 16 35 := by decide +kernel
private theorem r2572G160 : Budget r2572Packed 2572 r2572Den 2560 16 14 := by decide +kernel
private theorem r2572G161 : Budget r2572Packed 2572 r2572Den 2576 16 21 := by decide +kernel
private theorem r2572G162 : Budget r2572Packed 2572 r2572Den 2592 16 30 := by decide +kernel
private theorem r2572G163 : Budget r2572Packed 2572 r2572Den 2608 16 77 := by decide +kernel
private theorem r2572G164 : Budget r2572Packed 2572 r2572Den 2624 16 45 := by decide +kernel
private theorem r2572G165 : Budget r2572Packed 2572 r2572Den 2640 16 95 := by decide +kernel
private theorem r2572G166 : Budget r2572Packed 2572 r2572Den 2656 16 153 := by decide +kernel
private theorem r2572G167 : Budget r2572Packed 2572 r2572Den 2672 16 54 := by decide +kernel
private theorem r2572G168 : Budget r2572Packed 2572 r2572Den 2688 16 3 := by decide +kernel
private theorem r2572G169 : Budget r2572Packed 2572 r2572Den 2704 4 0 := by decide +kernel
private theorem r2572S2304N32 : Budget r2572Packed 2572 r2572Den 2304 32 2 := @join r2572Packed 2572 r2572Den 2304 16 16 1 1 r2572G144 r2572G145
private theorem r2572S2336N32 : Budget r2572Packed 2572 r2572Den 2336 32 2 := @join r2572Packed 2572 r2572Den 2336 16 16 1 1 r2572G146 r2572G147
private theorem r2572S2368N32 : Budget r2572Packed 2572 r2572Den 2368 32 30 := @join r2572Packed 2572 r2572Den 2368 16 16 1 29 r2572G148 r2572G149
private theorem r2572S2400N32 : Budget r2572Packed 2572 r2572Den 2400 32 35 := @join r2572Packed 2572 r2572Den 2400 16 16 16 19 r2572G150 r2572G151
private theorem r2572S2432N32 : Budget r2572Packed 2572 r2572Den 2432 32 26 := @join r2572Packed 2572 r2572Den 2432 16 16 17 9 r2572G152 r2572G153
private theorem r2572S2464N32 : Budget r2572Packed 2572 r2572Den 2464 32 21 := @join r2572Packed 2572 r2572Den 2464 16 16 10 11 r2572G154 r2572G155
private theorem r2572S2496N32 : Budget r2572Packed 2572 r2572Den 2496 32 28 := @join r2572Packed 2572 r2572Den 2496 16 16 15 13 r2572G156 r2572G157
private theorem r2572S2528N32 : Budget r2572Packed 2572 r2572Den 2528 32 60 := @join r2572Packed 2572 r2572Den 2528 16 16 25 35 r2572G158 r2572G159
private theorem r2572S2560N32 : Budget r2572Packed 2572 r2572Den 2560 32 35 := @join r2572Packed 2572 r2572Den 2560 16 16 14 21 r2572G160 r2572G161
private theorem r2572S2592N32 : Budget r2572Packed 2572 r2572Den 2592 32 107 := @join r2572Packed 2572 r2572Den 2592 16 16 30 77 r2572G162 r2572G163
private theorem r2572S2624N32 : Budget r2572Packed 2572 r2572Den 2624 32 140 := @join r2572Packed 2572 r2572Den 2624 16 16 45 95 r2572G164 r2572G165
private theorem r2572S2656N32 : Budget r2572Packed 2572 r2572Den 2656 32 207 := @join r2572Packed 2572 r2572Den 2656 16 16 153 54 r2572G166 r2572G167
private theorem r2572S2688N20 : Budget r2572Packed 2572 r2572Den 2688 20 3 := @join r2572Packed 2572 r2572Den 2688 16 4 3 0 r2572G168 r2572G169
private theorem r2572S2304N64 : Budget r2572Packed 2572 r2572Den 2304 64 4 := @join r2572Packed 2572 r2572Den 2304 32 32 2 2 r2572S2304N32 r2572S2336N32
private theorem r2572S2368N64 : Budget r2572Packed 2572 r2572Den 2368 64 65 := @join r2572Packed 2572 r2572Den 2368 32 32 30 35 r2572S2368N32 r2572S2400N32
private theorem r2572S2432N64 : Budget r2572Packed 2572 r2572Den 2432 64 47 := @join r2572Packed 2572 r2572Den 2432 32 32 26 21 r2572S2432N32 r2572S2464N32
private theorem r2572S2496N64 : Budget r2572Packed 2572 r2572Den 2496 64 88 := @join r2572Packed 2572 r2572Den 2496 32 32 28 60 r2572S2496N32 r2572S2528N32
private theorem r2572S2560N64 : Budget r2572Packed 2572 r2572Den 2560 64 142 := @join r2572Packed 2572 r2572Den 2560 32 32 35 107 r2572S2560N32 r2572S2592N32
private theorem r2572S2624N64 : Budget r2572Packed 2572 r2572Den 2624 64 347 := @join r2572Packed 2572 r2572Den 2624 32 32 140 207 r2572S2624N32 r2572S2656N32
private theorem r2572S2304N128 : Budget r2572Packed 2572 r2572Den 2304 128 69 := @join r2572Packed 2572 r2572Den 2304 64 64 4 65 r2572S2304N64 r2572S2368N64
private theorem r2572S2432N128 : Budget r2572Packed 2572 r2572Den 2432 128 135 := @join r2572Packed 2572 r2572Den 2432 64 64 47 88 r2572S2432N64 r2572S2496N64
private theorem r2572S2560N128 : Budget r2572Packed 2572 r2572Den 2560 128 489 := @join r2572Packed 2572 r2572Den 2560 64 64 142 347 r2572S2560N64 r2572S2624N64
private theorem r2572S2304N256 : Budget r2572Packed 2572 r2572Den 2304 256 204 := @join r2572Packed 2572 r2572Den 2304 128 128 69 135 r2572S2304N128 r2572S2432N128
private theorem r2572S2560N148 : Budget r2572Packed 2572 r2572Den 2560 148 492 := @join r2572Packed 2572 r2572Den 2560 128 20 489 3 r2572S2560N128 r2572S2688N20
private theorem r2572S2304N404 : Budget r2572Packed 2572 r2572Den 2304 404 696 := @join r2572Packed 2572 r2572Den 2304 256 148 204 492 r2572S2304N256 r2572S2560N148
theorem r2572Part3 : Budget r2572Packed 2572 r2572Den 2304 404 696 := r2572S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
