import Round2uBatch2332Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2332G144 : Budget r2332Packed 2332 r2332Den 2304 16 1 := by decide +kernel
private theorem r2332G145 : Budget r2332Packed 2332 r2332Den 2320 16 9 := by decide +kernel
private theorem r2332G146 : Budget r2332Packed 2332 r2332Den 2336 16 10 := by decide +kernel
private theorem r2332G147 : Budget r2332Packed 2332 r2332Den 2352 16 6 := by decide +kernel
private theorem r2332G148 : Budget r2332Packed 2332 r2332Den 2368 16 4 := by decide +kernel
private theorem r2332G149 : Budget r2332Packed 2332 r2332Den 2384 16 3 := by decide +kernel
private theorem r2332G150 : Budget r2332Packed 2332 r2332Den 2400 16 3 := by decide +kernel
private theorem r2332G151 : Budget r2332Packed 2332 r2332Den 2416 16 2 := by decide +kernel
private theorem r2332G152 : Budget r2332Packed 2332 r2332Den 2432 16 2 := by decide +kernel
private theorem r2332G153 : Budget r2332Packed 2332 r2332Den 2448 16 2 := by decide +kernel
private theorem r2332G154 : Budget r2332Packed 2332 r2332Den 2464 16 2 := by decide +kernel
private theorem r2332G155 : Budget r2332Packed 2332 r2332Den 2480 16 2 := by decide +kernel
private theorem r2332G156 : Budget r2332Packed 2332 r2332Den 2496 16 2 := by decide +kernel
private theorem r2332G157 : Budget r2332Packed 2332 r2332Den 2512 16 2 := by decide +kernel
private theorem r2332G158 : Budget r2332Packed 2332 r2332Den 2528 16 2 := by decide +kernel
private theorem r2332G159 : Budget r2332Packed 2332 r2332Den 2544 16 4 := by decide +kernel
private theorem r2332G160 : Budget r2332Packed 2332 r2332Den 2560 16 4 := by decide +kernel
private theorem r2332G161 : Budget r2332Packed 2332 r2332Den 2576 16 5 := by decide +kernel
private theorem r2332G162 : Budget r2332Packed 2332 r2332Den 2592 16 4 := by decide +kernel
private theorem r2332G163 : Budget r2332Packed 2332 r2332Den 2608 16 6 := by decide +kernel
private theorem r2332G164 : Budget r2332Packed 2332 r2332Den 2624 16 12 := by decide +kernel
private theorem r2332G165 : Budget r2332Packed 2332 r2332Den 2640 16 21 := by decide +kernel
private theorem r2332G166 : Budget r2332Packed 2332 r2332Den 2656 16 14 := by decide +kernel
private theorem r2332G167 : Budget r2332Packed 2332 r2332Den 2672 16 8 := by decide +kernel
private theorem r2332G168 : Budget r2332Packed 2332 r2332Den 2688 16 1 := by decide +kernel
private theorem r2332G169 : Budget r2332Packed 2332 r2332Den 2704 4 0 := by decide +kernel
private theorem r2332S2304N32 : Budget r2332Packed 2332 r2332Den 2304 32 10 := @join r2332Packed 2332 r2332Den 2304 16 16 1 9 r2332G144 r2332G145
private theorem r2332S2336N32 : Budget r2332Packed 2332 r2332Den 2336 32 16 := @join r2332Packed 2332 r2332Den 2336 16 16 10 6 r2332G146 r2332G147
private theorem r2332S2368N32 : Budget r2332Packed 2332 r2332Den 2368 32 7 := @join r2332Packed 2332 r2332Den 2368 16 16 4 3 r2332G148 r2332G149
private theorem r2332S2400N32 : Budget r2332Packed 2332 r2332Den 2400 32 5 := @join r2332Packed 2332 r2332Den 2400 16 16 3 2 r2332G150 r2332G151
private theorem r2332S2432N32 : Budget r2332Packed 2332 r2332Den 2432 32 4 := @join r2332Packed 2332 r2332Den 2432 16 16 2 2 r2332G152 r2332G153
private theorem r2332S2464N32 : Budget r2332Packed 2332 r2332Den 2464 32 4 := @join r2332Packed 2332 r2332Den 2464 16 16 2 2 r2332G154 r2332G155
private theorem r2332S2496N32 : Budget r2332Packed 2332 r2332Den 2496 32 4 := @join r2332Packed 2332 r2332Den 2496 16 16 2 2 r2332G156 r2332G157
private theorem r2332S2528N32 : Budget r2332Packed 2332 r2332Den 2528 32 6 := @join r2332Packed 2332 r2332Den 2528 16 16 2 4 r2332G158 r2332G159
private theorem r2332S2560N32 : Budget r2332Packed 2332 r2332Den 2560 32 9 := @join r2332Packed 2332 r2332Den 2560 16 16 4 5 r2332G160 r2332G161
private theorem r2332S2592N32 : Budget r2332Packed 2332 r2332Den 2592 32 10 := @join r2332Packed 2332 r2332Den 2592 16 16 4 6 r2332G162 r2332G163
private theorem r2332S2624N32 : Budget r2332Packed 2332 r2332Den 2624 32 33 := @join r2332Packed 2332 r2332Den 2624 16 16 12 21 r2332G164 r2332G165
private theorem r2332S2656N32 : Budget r2332Packed 2332 r2332Den 2656 32 22 := @join r2332Packed 2332 r2332Den 2656 16 16 14 8 r2332G166 r2332G167
private theorem r2332S2688N20 : Budget r2332Packed 2332 r2332Den 2688 20 1 := @join r2332Packed 2332 r2332Den 2688 16 4 1 0 r2332G168 r2332G169
private theorem r2332S2304N64 : Budget r2332Packed 2332 r2332Den 2304 64 26 := @join r2332Packed 2332 r2332Den 2304 32 32 10 16 r2332S2304N32 r2332S2336N32
private theorem r2332S2368N64 : Budget r2332Packed 2332 r2332Den 2368 64 12 := @join r2332Packed 2332 r2332Den 2368 32 32 7 5 r2332S2368N32 r2332S2400N32
private theorem r2332S2432N64 : Budget r2332Packed 2332 r2332Den 2432 64 8 := @join r2332Packed 2332 r2332Den 2432 32 32 4 4 r2332S2432N32 r2332S2464N32
private theorem r2332S2496N64 : Budget r2332Packed 2332 r2332Den 2496 64 10 := @join r2332Packed 2332 r2332Den 2496 32 32 4 6 r2332S2496N32 r2332S2528N32
private theorem r2332S2560N64 : Budget r2332Packed 2332 r2332Den 2560 64 19 := @join r2332Packed 2332 r2332Den 2560 32 32 9 10 r2332S2560N32 r2332S2592N32
private theorem r2332S2624N64 : Budget r2332Packed 2332 r2332Den 2624 64 55 := @join r2332Packed 2332 r2332Den 2624 32 32 33 22 r2332S2624N32 r2332S2656N32
private theorem r2332S2304N128 : Budget r2332Packed 2332 r2332Den 2304 128 38 := @join r2332Packed 2332 r2332Den 2304 64 64 26 12 r2332S2304N64 r2332S2368N64
private theorem r2332S2432N128 : Budget r2332Packed 2332 r2332Den 2432 128 18 := @join r2332Packed 2332 r2332Den 2432 64 64 8 10 r2332S2432N64 r2332S2496N64
private theorem r2332S2560N128 : Budget r2332Packed 2332 r2332Den 2560 128 74 := @join r2332Packed 2332 r2332Den 2560 64 64 19 55 r2332S2560N64 r2332S2624N64
private theorem r2332S2304N256 : Budget r2332Packed 2332 r2332Den 2304 256 56 := @join r2332Packed 2332 r2332Den 2304 128 128 38 18 r2332S2304N128 r2332S2432N128
private theorem r2332S2560N148 : Budget r2332Packed 2332 r2332Den 2560 148 75 := @join r2332Packed 2332 r2332Den 2560 128 20 74 1 r2332S2560N128 r2332S2688N20
private theorem r2332S2304N404 : Budget r2332Packed 2332 r2332Den 2304 404 131 := @join r2332Packed 2332 r2332Den 2304 256 148 56 75 r2332S2304N256 r2332S2560N148
theorem r2332Part3 : Budget r2332Packed 2332 r2332Den 2304 404 131 := r2332S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
