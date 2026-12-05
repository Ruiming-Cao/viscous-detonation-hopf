import Round2uBatch2652Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2652G144 : Budget r2652Packed 2652 r2652Den 2304 16 1 := by decide +kernel
private theorem r2652G145 : Budget r2652Packed 2652 r2652Den 2320 16 1 := by decide +kernel
private theorem r2652G146 : Budget r2652Packed 2652 r2652Den 2336 16 1 := by decide +kernel
private theorem r2652G147 : Budget r2652Packed 2652 r2652Den 2352 16 1 := by decide +kernel
private theorem r2652G148 : Budget r2652Packed 2652 r2652Den 2368 16 1 := by decide +kernel
private theorem r2652G149 : Budget r2652Packed 2652 r2652Den 2384 16 8 := by decide +kernel
private theorem r2652G150 : Budget r2652Packed 2652 r2652Den 2400 16 12 := by decide +kernel
private theorem r2652G151 : Budget r2652Packed 2652 r2652Den 2416 16 7 := by decide +kernel
private theorem r2652G152 : Budget r2652Packed 2652 r2652Den 2432 16 5 := by decide +kernel
private theorem r2652G153 : Budget r2652Packed 2652 r2652Den 2448 16 7 := by decide +kernel
private theorem r2652G154 : Budget r2652Packed 2652 r2652Den 2464 16 6 := by decide +kernel
private theorem r2652G155 : Budget r2652Packed 2652 r2652Den 2480 16 4 := by decide +kernel
private theorem r2652G156 : Budget r2652Packed 2652 r2652Den 2496 16 6 := by decide +kernel
private theorem r2652G157 : Budget r2652Packed 2652 r2652Den 2512 16 8 := by decide +kernel
private theorem r2652G158 : Budget r2652Packed 2652 r2652Den 2528 16 8 := by decide +kernel
private theorem r2652G159 : Budget r2652Packed 2652 r2652Den 2544 16 14 := by decide +kernel
private theorem r2652G160 : Budget r2652Packed 2652 r2652Den 2560 16 11 := by decide +kernel
private theorem r2652G161 : Budget r2652Packed 2652 r2652Den 2576 16 30 := by decide +kernel
private theorem r2652G162 : Budget r2652Packed 2652 r2652Den 2592 16 27 := by decide +kernel
private theorem r2652G163 : Budget r2652Packed 2652 r2652Den 2608 16 37 := by decide +kernel
private theorem r2652G164 : Budget r2652Packed 2652 r2652Den 2624 16 30 := by decide +kernel
private theorem r2652G165 : Budget r2652Packed 2652 r2652Den 2640 16 36 := by decide +kernel
private theorem r2652G166 : Budget r2652Packed 2652 r2652Den 2656 16 56 := by decide +kernel
private theorem r2652G167 : Budget r2652Packed 2652 r2652Den 2672 16 19 := by decide +kernel
private theorem r2652G168 : Budget r2652Packed 2652 r2652Den 2688 16 1 := by decide +kernel
private theorem r2652G169 : Budget r2652Packed 2652 r2652Den 2704 4 0 := by decide +kernel
private theorem r2652S2304N32 : Budget r2652Packed 2652 r2652Den 2304 32 2 := @join r2652Packed 2652 r2652Den 2304 16 16 1 1 r2652G144 r2652G145
private theorem r2652S2336N32 : Budget r2652Packed 2652 r2652Den 2336 32 2 := @join r2652Packed 2652 r2652Den 2336 16 16 1 1 r2652G146 r2652G147
private theorem r2652S2368N32 : Budget r2652Packed 2652 r2652Den 2368 32 9 := @join r2652Packed 2652 r2652Den 2368 16 16 1 8 r2652G148 r2652G149
private theorem r2652S2400N32 : Budget r2652Packed 2652 r2652Den 2400 32 19 := @join r2652Packed 2652 r2652Den 2400 16 16 12 7 r2652G150 r2652G151
private theorem r2652S2432N32 : Budget r2652Packed 2652 r2652Den 2432 32 12 := @join r2652Packed 2652 r2652Den 2432 16 16 5 7 r2652G152 r2652G153
private theorem r2652S2464N32 : Budget r2652Packed 2652 r2652Den 2464 32 10 := @join r2652Packed 2652 r2652Den 2464 16 16 6 4 r2652G154 r2652G155
private theorem r2652S2496N32 : Budget r2652Packed 2652 r2652Den 2496 32 14 := @join r2652Packed 2652 r2652Den 2496 16 16 6 8 r2652G156 r2652G157
private theorem r2652S2528N32 : Budget r2652Packed 2652 r2652Den 2528 32 22 := @join r2652Packed 2652 r2652Den 2528 16 16 8 14 r2652G158 r2652G159
private theorem r2652S2560N32 : Budget r2652Packed 2652 r2652Den 2560 32 41 := @join r2652Packed 2652 r2652Den 2560 16 16 11 30 r2652G160 r2652G161
private theorem r2652S2592N32 : Budget r2652Packed 2652 r2652Den 2592 32 64 := @join r2652Packed 2652 r2652Den 2592 16 16 27 37 r2652G162 r2652G163
private theorem r2652S2624N32 : Budget r2652Packed 2652 r2652Den 2624 32 66 := @join r2652Packed 2652 r2652Den 2624 16 16 30 36 r2652G164 r2652G165
private theorem r2652S2656N32 : Budget r2652Packed 2652 r2652Den 2656 32 75 := @join r2652Packed 2652 r2652Den 2656 16 16 56 19 r2652G166 r2652G167
private theorem r2652S2688N20 : Budget r2652Packed 2652 r2652Den 2688 20 1 := @join r2652Packed 2652 r2652Den 2688 16 4 1 0 r2652G168 r2652G169
private theorem r2652S2304N64 : Budget r2652Packed 2652 r2652Den 2304 64 4 := @join r2652Packed 2652 r2652Den 2304 32 32 2 2 r2652S2304N32 r2652S2336N32
private theorem r2652S2368N64 : Budget r2652Packed 2652 r2652Den 2368 64 28 := @join r2652Packed 2652 r2652Den 2368 32 32 9 19 r2652S2368N32 r2652S2400N32
private theorem r2652S2432N64 : Budget r2652Packed 2652 r2652Den 2432 64 22 := @join r2652Packed 2652 r2652Den 2432 32 32 12 10 r2652S2432N32 r2652S2464N32
private theorem r2652S2496N64 : Budget r2652Packed 2652 r2652Den 2496 64 36 := @join r2652Packed 2652 r2652Den 2496 32 32 14 22 r2652S2496N32 r2652S2528N32
private theorem r2652S2560N64 : Budget r2652Packed 2652 r2652Den 2560 64 105 := @join r2652Packed 2652 r2652Den 2560 32 32 41 64 r2652S2560N32 r2652S2592N32
private theorem r2652S2624N64 : Budget r2652Packed 2652 r2652Den 2624 64 141 := @join r2652Packed 2652 r2652Den 2624 32 32 66 75 r2652S2624N32 r2652S2656N32
private theorem r2652S2304N128 : Budget r2652Packed 2652 r2652Den 2304 128 32 := @join r2652Packed 2652 r2652Den 2304 64 64 4 28 r2652S2304N64 r2652S2368N64
private theorem r2652S2432N128 : Budget r2652Packed 2652 r2652Den 2432 128 58 := @join r2652Packed 2652 r2652Den 2432 64 64 22 36 r2652S2432N64 r2652S2496N64
private theorem r2652S2560N128 : Budget r2652Packed 2652 r2652Den 2560 128 246 := @join r2652Packed 2652 r2652Den 2560 64 64 105 141 r2652S2560N64 r2652S2624N64
private theorem r2652S2304N256 : Budget r2652Packed 2652 r2652Den 2304 256 90 := @join r2652Packed 2652 r2652Den 2304 128 128 32 58 r2652S2304N128 r2652S2432N128
private theorem r2652S2560N148 : Budget r2652Packed 2652 r2652Den 2560 148 247 := @join r2652Packed 2652 r2652Den 2560 128 20 246 1 r2652S2560N128 r2652S2688N20
private theorem r2652S2304N404 : Budget r2652Packed 2652 r2652Den 2304 404 337 := @join r2652Packed 2652 r2652Den 2304 256 148 90 247 r2652S2304N256 r2652S2560N148
theorem r2652Part3 : Budget r2652Packed 2652 r2652Den 2304 404 337 := r2652S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
