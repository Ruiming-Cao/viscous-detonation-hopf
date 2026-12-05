import Round2uBatch2286Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2286G144 : Budget r2286Packed 2286 r2286Den 2304 16 33 := by decide +kernel
private theorem r2286G145 : Budget r2286Packed 2286 r2286Den 2320 16 21 := by decide +kernel
private theorem r2286G146 : Budget r2286Packed 2286 r2286Den 2336 16 13 := by decide +kernel
private theorem r2286G147 : Budget r2286Packed 2286 r2286Den 2352 16 7 := by decide +kernel
private theorem r2286G148 : Budget r2286Packed 2286 r2286Den 2368 16 7 := by decide +kernel
private theorem r2286G149 : Budget r2286Packed 2286 r2286Den 2384 16 4 := by decide +kernel
private theorem r2286G150 : Budget r2286Packed 2286 r2286Den 2400 16 3 := by decide +kernel
private theorem r2286G151 : Budget r2286Packed 2286 r2286Den 2416 16 4 := by decide +kernel
private theorem r2286G152 : Budget r2286Packed 2286 r2286Den 2432 16 2 := by decide +kernel
private theorem r2286G153 : Budget r2286Packed 2286 r2286Den 2448 16 2 := by decide +kernel
private theorem r2286G154 : Budget r2286Packed 2286 r2286Den 2464 16 2 := by decide +kernel
private theorem r2286G155 : Budget r2286Packed 2286 r2286Den 2480 16 2 := by decide +kernel
private theorem r2286G156 : Budget r2286Packed 2286 r2286Den 2496 16 3 := by decide +kernel
private theorem r2286G157 : Budget r2286Packed 2286 r2286Den 2512 16 3 := by decide +kernel
private theorem r2286G158 : Budget r2286Packed 2286 r2286Den 2528 16 2 := by decide +kernel
private theorem r2286G159 : Budget r2286Packed 2286 r2286Den 2544 16 3 := by decide +kernel
private theorem r2286G160 : Budget r2286Packed 2286 r2286Den 2560 16 5 := by decide +kernel
private theorem r2286G161 : Budget r2286Packed 2286 r2286Den 2576 16 4 := by decide +kernel
private theorem r2286G162 : Budget r2286Packed 2286 r2286Den 2592 16 10 := by decide +kernel
private theorem r2286G163 : Budget r2286Packed 2286 r2286Den 2608 16 11 := by decide +kernel
private theorem r2286G164 : Budget r2286Packed 2286 r2286Den 2624 16 12 := by decide +kernel
private theorem r2286G165 : Budget r2286Packed 2286 r2286Den 2640 16 17 := by decide +kernel
private theorem r2286G166 : Budget r2286Packed 2286 r2286Den 2656 16 12 := by decide +kernel
private theorem r2286G167 : Budget r2286Packed 2286 r2286Den 2672 16 13 := by decide +kernel
private theorem r2286G168 : Budget r2286Packed 2286 r2286Den 2688 16 1 := by decide +kernel
private theorem r2286G169 : Budget r2286Packed 2286 r2286Den 2704 4 0 := by decide +kernel
private theorem r2286S2304N32 : Budget r2286Packed 2286 r2286Den 2304 32 54 := @join r2286Packed 2286 r2286Den 2304 16 16 33 21 r2286G144 r2286G145
private theorem r2286S2336N32 : Budget r2286Packed 2286 r2286Den 2336 32 20 := @join r2286Packed 2286 r2286Den 2336 16 16 13 7 r2286G146 r2286G147
private theorem r2286S2368N32 : Budget r2286Packed 2286 r2286Den 2368 32 11 := @join r2286Packed 2286 r2286Den 2368 16 16 7 4 r2286G148 r2286G149
private theorem r2286S2400N32 : Budget r2286Packed 2286 r2286Den 2400 32 7 := @join r2286Packed 2286 r2286Den 2400 16 16 3 4 r2286G150 r2286G151
private theorem r2286S2432N32 : Budget r2286Packed 2286 r2286Den 2432 32 4 := @join r2286Packed 2286 r2286Den 2432 16 16 2 2 r2286G152 r2286G153
private theorem r2286S2464N32 : Budget r2286Packed 2286 r2286Den 2464 32 4 := @join r2286Packed 2286 r2286Den 2464 16 16 2 2 r2286G154 r2286G155
private theorem r2286S2496N32 : Budget r2286Packed 2286 r2286Den 2496 32 6 := @join r2286Packed 2286 r2286Den 2496 16 16 3 3 r2286G156 r2286G157
private theorem r2286S2528N32 : Budget r2286Packed 2286 r2286Den 2528 32 5 := @join r2286Packed 2286 r2286Den 2528 16 16 2 3 r2286G158 r2286G159
private theorem r2286S2560N32 : Budget r2286Packed 2286 r2286Den 2560 32 9 := @join r2286Packed 2286 r2286Den 2560 16 16 5 4 r2286G160 r2286G161
private theorem r2286S2592N32 : Budget r2286Packed 2286 r2286Den 2592 32 21 := @join r2286Packed 2286 r2286Den 2592 16 16 10 11 r2286G162 r2286G163
private theorem r2286S2624N32 : Budget r2286Packed 2286 r2286Den 2624 32 29 := @join r2286Packed 2286 r2286Den 2624 16 16 12 17 r2286G164 r2286G165
private theorem r2286S2656N32 : Budget r2286Packed 2286 r2286Den 2656 32 25 := @join r2286Packed 2286 r2286Den 2656 16 16 12 13 r2286G166 r2286G167
private theorem r2286S2688N20 : Budget r2286Packed 2286 r2286Den 2688 20 1 := @join r2286Packed 2286 r2286Den 2688 16 4 1 0 r2286G168 r2286G169
private theorem r2286S2304N64 : Budget r2286Packed 2286 r2286Den 2304 64 74 := @join r2286Packed 2286 r2286Den 2304 32 32 54 20 r2286S2304N32 r2286S2336N32
private theorem r2286S2368N64 : Budget r2286Packed 2286 r2286Den 2368 64 18 := @join r2286Packed 2286 r2286Den 2368 32 32 11 7 r2286S2368N32 r2286S2400N32
private theorem r2286S2432N64 : Budget r2286Packed 2286 r2286Den 2432 64 8 := @join r2286Packed 2286 r2286Den 2432 32 32 4 4 r2286S2432N32 r2286S2464N32
private theorem r2286S2496N64 : Budget r2286Packed 2286 r2286Den 2496 64 11 := @join r2286Packed 2286 r2286Den 2496 32 32 6 5 r2286S2496N32 r2286S2528N32
private theorem r2286S2560N64 : Budget r2286Packed 2286 r2286Den 2560 64 30 := @join r2286Packed 2286 r2286Den 2560 32 32 9 21 r2286S2560N32 r2286S2592N32
private theorem r2286S2624N64 : Budget r2286Packed 2286 r2286Den 2624 64 54 := @join r2286Packed 2286 r2286Den 2624 32 32 29 25 r2286S2624N32 r2286S2656N32
private theorem r2286S2304N128 : Budget r2286Packed 2286 r2286Den 2304 128 92 := @join r2286Packed 2286 r2286Den 2304 64 64 74 18 r2286S2304N64 r2286S2368N64
private theorem r2286S2432N128 : Budget r2286Packed 2286 r2286Den 2432 128 19 := @join r2286Packed 2286 r2286Den 2432 64 64 8 11 r2286S2432N64 r2286S2496N64
private theorem r2286S2560N128 : Budget r2286Packed 2286 r2286Den 2560 128 84 := @join r2286Packed 2286 r2286Den 2560 64 64 30 54 r2286S2560N64 r2286S2624N64
private theorem r2286S2304N256 : Budget r2286Packed 2286 r2286Den 2304 256 111 := @join r2286Packed 2286 r2286Den 2304 128 128 92 19 r2286S2304N128 r2286S2432N128
private theorem r2286S2560N148 : Budget r2286Packed 2286 r2286Den 2560 148 85 := @join r2286Packed 2286 r2286Den 2560 128 20 84 1 r2286S2560N128 r2286S2688N20
private theorem r2286S2304N404 : Budget r2286Packed 2286 r2286Den 2304 404 196 := @join r2286Packed 2286 r2286Den 2304 256 148 111 85 r2286S2304N256 r2286S2560N148
theorem r2286Part3 : Budget r2286Packed 2286 r2286Den 2304 404 196 := r2286S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
