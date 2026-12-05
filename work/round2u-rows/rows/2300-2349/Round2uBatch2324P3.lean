import Round2uBatch2324Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2324G144 : Budget r2324Packed 2324 r2324Den 2304 16 1 := by decide +kernel
private theorem r2324G145 : Budget r2324Packed 2324 r2324Den 2320 16 17 := by decide +kernel
private theorem r2324G146 : Budget r2324Packed 2324 r2324Den 2336 16 7 := by decide +kernel
private theorem r2324G147 : Budget r2324Packed 2324 r2324Den 2352 16 7 := by decide +kernel
private theorem r2324G148 : Budget r2324Packed 2324 r2324Den 2368 16 4 := by decide +kernel
private theorem r2324G149 : Budget r2324Packed 2324 r2324Den 2384 16 2 := by decide +kernel
private theorem r2324G150 : Budget r2324Packed 2324 r2324Den 2400 16 2 := by decide +kernel
private theorem r2324G151 : Budget r2324Packed 2324 r2324Den 2416 16 2 := by decide +kernel
private theorem r2324G152 : Budget r2324Packed 2324 r2324Den 2432 16 2 := by decide +kernel
private theorem r2324G153 : Budget r2324Packed 2324 r2324Den 2448 16 1 := by decide +kernel
private theorem r2324G154 : Budget r2324Packed 2324 r2324Den 2464 16 2 := by decide +kernel
private theorem r2324G155 : Budget r2324Packed 2324 r2324Den 2480 16 1 := by decide +kernel
private theorem r2324G156 : Budget r2324Packed 2324 r2324Den 2496 16 2 := by decide +kernel
private theorem r2324G157 : Budget r2324Packed 2324 r2324Den 2512 16 2 := by decide +kernel
private theorem r2324G158 : Budget r2324Packed 2324 r2324Den 2528 16 2 := by decide +kernel
private theorem r2324G159 : Budget r2324Packed 2324 r2324Den 2544 16 4 := by decide +kernel
private theorem r2324G160 : Budget r2324Packed 2324 r2324Den 2560 16 4 := by decide +kernel
private theorem r2324G161 : Budget r2324Packed 2324 r2324Den 2576 16 5 := by decide +kernel
private theorem r2324G162 : Budget r2324Packed 2324 r2324Den 2592 16 4 := by decide +kernel
private theorem r2324G163 : Budget r2324Packed 2324 r2324Den 2608 16 7 := by decide +kernel
private theorem r2324G164 : Budget r2324Packed 2324 r2324Den 2624 16 5 := by decide +kernel
private theorem r2324G165 : Budget r2324Packed 2324 r2324Den 2640 16 8 := by decide +kernel
private theorem r2324G166 : Budget r2324Packed 2324 r2324Den 2656 16 16 := by decide +kernel
private theorem r2324G167 : Budget r2324Packed 2324 r2324Den 2672 16 9 := by decide +kernel
private theorem r2324G168 : Budget r2324Packed 2324 r2324Den 2688 16 1 := by decide +kernel
private theorem r2324G169 : Budget r2324Packed 2324 r2324Den 2704 4 0 := by decide +kernel
private theorem r2324S2304N32 : Budget r2324Packed 2324 r2324Den 2304 32 18 := @join r2324Packed 2324 r2324Den 2304 16 16 1 17 r2324G144 r2324G145
private theorem r2324S2336N32 : Budget r2324Packed 2324 r2324Den 2336 32 14 := @join r2324Packed 2324 r2324Den 2336 16 16 7 7 r2324G146 r2324G147
private theorem r2324S2368N32 : Budget r2324Packed 2324 r2324Den 2368 32 6 := @join r2324Packed 2324 r2324Den 2368 16 16 4 2 r2324G148 r2324G149
private theorem r2324S2400N32 : Budget r2324Packed 2324 r2324Den 2400 32 4 := @join r2324Packed 2324 r2324Den 2400 16 16 2 2 r2324G150 r2324G151
private theorem r2324S2432N32 : Budget r2324Packed 2324 r2324Den 2432 32 3 := @join r2324Packed 2324 r2324Den 2432 16 16 2 1 r2324G152 r2324G153
private theorem r2324S2464N32 : Budget r2324Packed 2324 r2324Den 2464 32 3 := @join r2324Packed 2324 r2324Den 2464 16 16 2 1 r2324G154 r2324G155
private theorem r2324S2496N32 : Budget r2324Packed 2324 r2324Den 2496 32 4 := @join r2324Packed 2324 r2324Den 2496 16 16 2 2 r2324G156 r2324G157
private theorem r2324S2528N32 : Budget r2324Packed 2324 r2324Den 2528 32 6 := @join r2324Packed 2324 r2324Den 2528 16 16 2 4 r2324G158 r2324G159
private theorem r2324S2560N32 : Budget r2324Packed 2324 r2324Den 2560 32 9 := @join r2324Packed 2324 r2324Den 2560 16 16 4 5 r2324G160 r2324G161
private theorem r2324S2592N32 : Budget r2324Packed 2324 r2324Den 2592 32 11 := @join r2324Packed 2324 r2324Den 2592 16 16 4 7 r2324G162 r2324G163
private theorem r2324S2624N32 : Budget r2324Packed 2324 r2324Den 2624 32 13 := @join r2324Packed 2324 r2324Den 2624 16 16 5 8 r2324G164 r2324G165
private theorem r2324S2656N32 : Budget r2324Packed 2324 r2324Den 2656 32 25 := @join r2324Packed 2324 r2324Den 2656 16 16 16 9 r2324G166 r2324G167
private theorem r2324S2688N20 : Budget r2324Packed 2324 r2324Den 2688 20 1 := @join r2324Packed 2324 r2324Den 2688 16 4 1 0 r2324G168 r2324G169
private theorem r2324S2304N64 : Budget r2324Packed 2324 r2324Den 2304 64 32 := @join r2324Packed 2324 r2324Den 2304 32 32 18 14 r2324S2304N32 r2324S2336N32
private theorem r2324S2368N64 : Budget r2324Packed 2324 r2324Den 2368 64 10 := @join r2324Packed 2324 r2324Den 2368 32 32 6 4 r2324S2368N32 r2324S2400N32
private theorem r2324S2432N64 : Budget r2324Packed 2324 r2324Den 2432 64 6 := @join r2324Packed 2324 r2324Den 2432 32 32 3 3 r2324S2432N32 r2324S2464N32
private theorem r2324S2496N64 : Budget r2324Packed 2324 r2324Den 2496 64 10 := @join r2324Packed 2324 r2324Den 2496 32 32 4 6 r2324S2496N32 r2324S2528N32
private theorem r2324S2560N64 : Budget r2324Packed 2324 r2324Den 2560 64 20 := @join r2324Packed 2324 r2324Den 2560 32 32 9 11 r2324S2560N32 r2324S2592N32
private theorem r2324S2624N64 : Budget r2324Packed 2324 r2324Den 2624 64 38 := @join r2324Packed 2324 r2324Den 2624 32 32 13 25 r2324S2624N32 r2324S2656N32
private theorem r2324S2304N128 : Budget r2324Packed 2324 r2324Den 2304 128 42 := @join r2324Packed 2324 r2324Den 2304 64 64 32 10 r2324S2304N64 r2324S2368N64
private theorem r2324S2432N128 : Budget r2324Packed 2324 r2324Den 2432 128 16 := @join r2324Packed 2324 r2324Den 2432 64 64 6 10 r2324S2432N64 r2324S2496N64
private theorem r2324S2560N128 : Budget r2324Packed 2324 r2324Den 2560 128 58 := @join r2324Packed 2324 r2324Den 2560 64 64 20 38 r2324S2560N64 r2324S2624N64
private theorem r2324S2304N256 : Budget r2324Packed 2324 r2324Den 2304 256 58 := @join r2324Packed 2324 r2324Den 2304 128 128 42 16 r2324S2304N128 r2324S2432N128
private theorem r2324S2560N148 : Budget r2324Packed 2324 r2324Den 2560 148 59 := @join r2324Packed 2324 r2324Den 2560 128 20 58 1 r2324S2560N128 r2324S2688N20
private theorem r2324S2304N404 : Budget r2324Packed 2324 r2324Den 2304 404 117 := @join r2324Packed 2324 r2324Den 2304 256 148 58 59 r2324S2304N256 r2324S2560N148
theorem r2324Part3 : Budget r2324Packed 2324 r2324Den 2304 404 117 := r2324S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
