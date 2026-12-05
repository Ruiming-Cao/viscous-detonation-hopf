import Round2uBatch2599Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2599G144 : Budget r2599Packed 2599 r2599Den 2304 16 1 := by decide +kernel
private theorem r2599G145 : Budget r2599Packed 2599 r2599Den 2320 16 1 := by decide +kernel
private theorem r2599G146 : Budget r2599Packed 2599 r2599Den 2336 16 1 := by decide +kernel
private theorem r2599G147 : Budget r2599Packed 2599 r2599Den 2352 16 1 := by decide +kernel
private theorem r2599G148 : Budget r2599Packed 2599 r2599Den 2368 16 1 := by decide +kernel
private theorem r2599G149 : Budget r2599Packed 2599 r2599Den 2384 16 7 := by decide +kernel
private theorem r2599G150 : Budget r2599Packed 2599 r2599Den 2400 16 9 := by decide +kernel
private theorem r2599G151 : Budget r2599Packed 2599 r2599Den 2416 16 7 := by decide +kernel
private theorem r2599G152 : Budget r2599Packed 2599 r2599Den 2432 16 6 := by decide +kernel
private theorem r2599G153 : Budget r2599Packed 2599 r2599Den 2448 16 3 := by decide +kernel
private theorem r2599G154 : Budget r2599Packed 2599 r2599Den 2464 16 5 := by decide +kernel
private theorem r2599G155 : Budget r2599Packed 2599 r2599Den 2480 16 2 := by decide +kernel
private theorem r2599G156 : Budget r2599Packed 2599 r2599Den 2496 16 6 := by decide +kernel
private theorem r2599G157 : Budget r2599Packed 2599 r2599Den 2512 16 12 := by decide +kernel
private theorem r2599G158 : Budget r2599Packed 2599 r2599Den 2528 16 21 := by decide +kernel
private theorem r2599G159 : Budget r2599Packed 2599 r2599Den 2544 16 40 := by decide +kernel
private theorem r2599G160 : Budget r2599Packed 2599 r2599Den 2560 16 151 := by decide +kernel
private theorem r2599G161 : Budget r2599Packed 2599 r2599Den 2576 16 73 := by decide +kernel
private theorem r2599G162 : Budget r2599Packed 2599 r2599Den 2592 16 105 := by decide +kernel
private theorem r2599G163 : Budget r2599Packed 2599 r2599Den 2608 16 14 := by decide +kernel
private theorem r2599G164 : Budget r2599Packed 2599 r2599Den 2624 16 37 := by decide +kernel
private theorem r2599G165 : Budget r2599Packed 2599 r2599Den 2640 16 47 := by decide +kernel
private theorem r2599G166 : Budget r2599Packed 2599 r2599Den 2656 16 38 := by decide +kernel
private theorem r2599G167 : Budget r2599Packed 2599 r2599Den 2672 16 23 := by decide +kernel
private theorem r2599G168 : Budget r2599Packed 2599 r2599Den 2688 16 1 := by decide +kernel
private theorem r2599G169 : Budget r2599Packed 2599 r2599Den 2704 4 0 := by decide +kernel
private theorem r2599S2304N32 : Budget r2599Packed 2599 r2599Den 2304 32 2 := @join r2599Packed 2599 r2599Den 2304 16 16 1 1 r2599G144 r2599G145
private theorem r2599S2336N32 : Budget r2599Packed 2599 r2599Den 2336 32 2 := @join r2599Packed 2599 r2599Den 2336 16 16 1 1 r2599G146 r2599G147
private theorem r2599S2368N32 : Budget r2599Packed 2599 r2599Den 2368 32 8 := @join r2599Packed 2599 r2599Den 2368 16 16 1 7 r2599G148 r2599G149
private theorem r2599S2400N32 : Budget r2599Packed 2599 r2599Den 2400 32 16 := @join r2599Packed 2599 r2599Den 2400 16 16 9 7 r2599G150 r2599G151
private theorem r2599S2432N32 : Budget r2599Packed 2599 r2599Den 2432 32 9 := @join r2599Packed 2599 r2599Den 2432 16 16 6 3 r2599G152 r2599G153
private theorem r2599S2464N32 : Budget r2599Packed 2599 r2599Den 2464 32 7 := @join r2599Packed 2599 r2599Den 2464 16 16 5 2 r2599G154 r2599G155
private theorem r2599S2496N32 : Budget r2599Packed 2599 r2599Den 2496 32 18 := @join r2599Packed 2599 r2599Den 2496 16 16 6 12 r2599G156 r2599G157
private theorem r2599S2528N32 : Budget r2599Packed 2599 r2599Den 2528 32 61 := @join r2599Packed 2599 r2599Den 2528 16 16 21 40 r2599G158 r2599G159
private theorem r2599S2560N32 : Budget r2599Packed 2599 r2599Den 2560 32 224 := @join r2599Packed 2599 r2599Den 2560 16 16 151 73 r2599G160 r2599G161
private theorem r2599S2592N32 : Budget r2599Packed 2599 r2599Den 2592 32 119 := @join r2599Packed 2599 r2599Den 2592 16 16 105 14 r2599G162 r2599G163
private theorem r2599S2624N32 : Budget r2599Packed 2599 r2599Den 2624 32 84 := @join r2599Packed 2599 r2599Den 2624 16 16 37 47 r2599G164 r2599G165
private theorem r2599S2656N32 : Budget r2599Packed 2599 r2599Den 2656 32 61 := @join r2599Packed 2599 r2599Den 2656 16 16 38 23 r2599G166 r2599G167
private theorem r2599S2688N20 : Budget r2599Packed 2599 r2599Den 2688 20 1 := @join r2599Packed 2599 r2599Den 2688 16 4 1 0 r2599G168 r2599G169
private theorem r2599S2304N64 : Budget r2599Packed 2599 r2599Den 2304 64 4 := @join r2599Packed 2599 r2599Den 2304 32 32 2 2 r2599S2304N32 r2599S2336N32
private theorem r2599S2368N64 : Budget r2599Packed 2599 r2599Den 2368 64 24 := @join r2599Packed 2599 r2599Den 2368 32 32 8 16 r2599S2368N32 r2599S2400N32
private theorem r2599S2432N64 : Budget r2599Packed 2599 r2599Den 2432 64 16 := @join r2599Packed 2599 r2599Den 2432 32 32 9 7 r2599S2432N32 r2599S2464N32
private theorem r2599S2496N64 : Budget r2599Packed 2599 r2599Den 2496 64 79 := @join r2599Packed 2599 r2599Den 2496 32 32 18 61 r2599S2496N32 r2599S2528N32
private theorem r2599S2560N64 : Budget r2599Packed 2599 r2599Den 2560 64 343 := @join r2599Packed 2599 r2599Den 2560 32 32 224 119 r2599S2560N32 r2599S2592N32
private theorem r2599S2624N64 : Budget r2599Packed 2599 r2599Den 2624 64 145 := @join r2599Packed 2599 r2599Den 2624 32 32 84 61 r2599S2624N32 r2599S2656N32
private theorem r2599S2304N128 : Budget r2599Packed 2599 r2599Den 2304 128 28 := @join r2599Packed 2599 r2599Den 2304 64 64 4 24 r2599S2304N64 r2599S2368N64
private theorem r2599S2432N128 : Budget r2599Packed 2599 r2599Den 2432 128 95 := @join r2599Packed 2599 r2599Den 2432 64 64 16 79 r2599S2432N64 r2599S2496N64
private theorem r2599S2560N128 : Budget r2599Packed 2599 r2599Den 2560 128 488 := @join r2599Packed 2599 r2599Den 2560 64 64 343 145 r2599S2560N64 r2599S2624N64
private theorem r2599S2304N256 : Budget r2599Packed 2599 r2599Den 2304 256 123 := @join r2599Packed 2599 r2599Den 2304 128 128 28 95 r2599S2304N128 r2599S2432N128
private theorem r2599S2560N148 : Budget r2599Packed 2599 r2599Den 2560 148 489 := @join r2599Packed 2599 r2599Den 2560 128 20 488 1 r2599S2560N128 r2599S2688N20
private theorem r2599S2304N404 : Budget r2599Packed 2599 r2599Den 2304 404 612 := @join r2599Packed 2599 r2599Den 2304 256 148 123 489 r2599S2304N256 r2599S2560N148
theorem r2599Part3 : Budget r2599Packed 2599 r2599Den 2304 404 612 := r2599S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
