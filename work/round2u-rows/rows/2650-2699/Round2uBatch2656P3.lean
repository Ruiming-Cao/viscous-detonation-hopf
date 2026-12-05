import Round2uBatch2656Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2656G144 : Budget r2656Packed 2656 r2656Den 2304 16 1 := by decide +kernel
private theorem r2656G145 : Budget r2656Packed 2656 r2656Den 2320 16 1 := by decide +kernel
private theorem r2656G146 : Budget r2656Packed 2656 r2656Den 2336 16 1 := by decide +kernel
private theorem r2656G147 : Budget r2656Packed 2656 r2656Den 2352 16 1 := by decide +kernel
private theorem r2656G148 : Budget r2656Packed 2656 r2656Den 2368 16 1 := by decide +kernel
private theorem r2656G149 : Budget r2656Packed 2656 r2656Den 2384 16 10 := by decide +kernel
private theorem r2656G150 : Budget r2656Packed 2656 r2656Den 2400 16 9 := by decide +kernel
private theorem r2656G151 : Budget r2656Packed 2656 r2656Den 2416 16 8 := by decide +kernel
private theorem r2656G152 : Budget r2656Packed 2656 r2656Den 2432 16 7 := by decide +kernel
private theorem r2656G153 : Budget r2656Packed 2656 r2656Den 2448 16 10 := by decide +kernel
private theorem r2656G154 : Budget r2656Packed 2656 r2656Den 2464 16 4 := by decide +kernel
private theorem r2656G155 : Budget r2656Packed 2656 r2656Den 2480 16 3 := by decide +kernel
private theorem r2656G156 : Budget r2656Packed 2656 r2656Den 2496 16 4 := by decide +kernel
private theorem r2656G157 : Budget r2656Packed 2656 r2656Den 2512 16 7 := by decide +kernel
private theorem r2656G158 : Budget r2656Packed 2656 r2656Den 2528 16 8 := by decide +kernel
private theorem r2656G159 : Budget r2656Packed 2656 r2656Den 2544 16 16 := by decide +kernel
private theorem r2656G160 : Budget r2656Packed 2656 r2656Den 2560 16 14 := by decide +kernel
private theorem r2656G161 : Budget r2656Packed 2656 r2656Den 2576 16 20 := by decide +kernel
private theorem r2656G162 : Budget r2656Packed 2656 r2656Den 2592 16 20 := by decide +kernel
private theorem r2656G163 : Budget r2656Packed 2656 r2656Den 2608 16 24 := by decide +kernel
private theorem r2656G164 : Budget r2656Packed 2656 r2656Den 2624 16 33 := by decide +kernel
private theorem r2656G165 : Budget r2656Packed 2656 r2656Den 2640 16 42 := by decide +kernel
private theorem r2656G166 : Budget r2656Packed 2656 r2656Den 2656 16 62 := by decide +kernel
private theorem r2656G167 : Budget r2656Packed 2656 r2656Den 2672 16 30 := by decide +kernel
private theorem r2656G168 : Budget r2656Packed 2656 r2656Den 2688 16 1 := by decide +kernel
private theorem r2656G169 : Budget r2656Packed 2656 r2656Den 2704 4 0 := by decide +kernel
private theorem r2656S2304N32 : Budget r2656Packed 2656 r2656Den 2304 32 2 := @join r2656Packed 2656 r2656Den 2304 16 16 1 1 r2656G144 r2656G145
private theorem r2656S2336N32 : Budget r2656Packed 2656 r2656Den 2336 32 2 := @join r2656Packed 2656 r2656Den 2336 16 16 1 1 r2656G146 r2656G147
private theorem r2656S2368N32 : Budget r2656Packed 2656 r2656Den 2368 32 11 := @join r2656Packed 2656 r2656Den 2368 16 16 1 10 r2656G148 r2656G149
private theorem r2656S2400N32 : Budget r2656Packed 2656 r2656Den 2400 32 17 := @join r2656Packed 2656 r2656Den 2400 16 16 9 8 r2656G150 r2656G151
private theorem r2656S2432N32 : Budget r2656Packed 2656 r2656Den 2432 32 17 := @join r2656Packed 2656 r2656Den 2432 16 16 7 10 r2656G152 r2656G153
private theorem r2656S2464N32 : Budget r2656Packed 2656 r2656Den 2464 32 7 := @join r2656Packed 2656 r2656Den 2464 16 16 4 3 r2656G154 r2656G155
private theorem r2656S2496N32 : Budget r2656Packed 2656 r2656Den 2496 32 11 := @join r2656Packed 2656 r2656Den 2496 16 16 4 7 r2656G156 r2656G157
private theorem r2656S2528N32 : Budget r2656Packed 2656 r2656Den 2528 32 24 := @join r2656Packed 2656 r2656Den 2528 16 16 8 16 r2656G158 r2656G159
private theorem r2656S2560N32 : Budget r2656Packed 2656 r2656Den 2560 32 34 := @join r2656Packed 2656 r2656Den 2560 16 16 14 20 r2656G160 r2656G161
private theorem r2656S2592N32 : Budget r2656Packed 2656 r2656Den 2592 32 44 := @join r2656Packed 2656 r2656Den 2592 16 16 20 24 r2656G162 r2656G163
private theorem r2656S2624N32 : Budget r2656Packed 2656 r2656Den 2624 32 75 := @join r2656Packed 2656 r2656Den 2624 16 16 33 42 r2656G164 r2656G165
private theorem r2656S2656N32 : Budget r2656Packed 2656 r2656Den 2656 32 92 := @join r2656Packed 2656 r2656Den 2656 16 16 62 30 r2656G166 r2656G167
private theorem r2656S2688N20 : Budget r2656Packed 2656 r2656Den 2688 20 1 := @join r2656Packed 2656 r2656Den 2688 16 4 1 0 r2656G168 r2656G169
private theorem r2656S2304N64 : Budget r2656Packed 2656 r2656Den 2304 64 4 := @join r2656Packed 2656 r2656Den 2304 32 32 2 2 r2656S2304N32 r2656S2336N32
private theorem r2656S2368N64 : Budget r2656Packed 2656 r2656Den 2368 64 28 := @join r2656Packed 2656 r2656Den 2368 32 32 11 17 r2656S2368N32 r2656S2400N32
private theorem r2656S2432N64 : Budget r2656Packed 2656 r2656Den 2432 64 24 := @join r2656Packed 2656 r2656Den 2432 32 32 17 7 r2656S2432N32 r2656S2464N32
private theorem r2656S2496N64 : Budget r2656Packed 2656 r2656Den 2496 64 35 := @join r2656Packed 2656 r2656Den 2496 32 32 11 24 r2656S2496N32 r2656S2528N32
private theorem r2656S2560N64 : Budget r2656Packed 2656 r2656Den 2560 64 78 := @join r2656Packed 2656 r2656Den 2560 32 32 34 44 r2656S2560N32 r2656S2592N32
private theorem r2656S2624N64 : Budget r2656Packed 2656 r2656Den 2624 64 167 := @join r2656Packed 2656 r2656Den 2624 32 32 75 92 r2656S2624N32 r2656S2656N32
private theorem r2656S2304N128 : Budget r2656Packed 2656 r2656Den 2304 128 32 := @join r2656Packed 2656 r2656Den 2304 64 64 4 28 r2656S2304N64 r2656S2368N64
private theorem r2656S2432N128 : Budget r2656Packed 2656 r2656Den 2432 128 59 := @join r2656Packed 2656 r2656Den 2432 64 64 24 35 r2656S2432N64 r2656S2496N64
private theorem r2656S2560N128 : Budget r2656Packed 2656 r2656Den 2560 128 245 := @join r2656Packed 2656 r2656Den 2560 64 64 78 167 r2656S2560N64 r2656S2624N64
private theorem r2656S2304N256 : Budget r2656Packed 2656 r2656Den 2304 256 91 := @join r2656Packed 2656 r2656Den 2304 128 128 32 59 r2656S2304N128 r2656S2432N128
private theorem r2656S2560N148 : Budget r2656Packed 2656 r2656Den 2560 148 246 := @join r2656Packed 2656 r2656Den 2560 128 20 245 1 r2656S2560N128 r2656S2688N20
private theorem r2656S2304N404 : Budget r2656Packed 2656 r2656Den 2304 404 337 := @join r2656Packed 2656 r2656Den 2304 256 148 91 246 r2656S2304N256 r2656S2560N148
theorem r2656Part3 : Budget r2656Packed 2656 r2656Den 2304 404 337 := r2656S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
