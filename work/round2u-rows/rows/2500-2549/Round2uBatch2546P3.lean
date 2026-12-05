import Round2uBatch2546Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2546G144 : Budget r2546Packed 2546 r2546Den 2304 16 1 := by decide +kernel
private theorem r2546G145 : Budget r2546Packed 2546 r2546Den 2320 16 1 := by decide +kernel
private theorem r2546G146 : Budget r2546Packed 2546 r2546Den 2336 16 1 := by decide +kernel
private theorem r2546G147 : Budget r2546Packed 2546 r2546Den 2352 16 1 := by decide +kernel
private theorem r2546G148 : Budget r2546Packed 2546 r2546Den 2368 16 7 := by decide +kernel
private theorem r2546G149 : Budget r2546Packed 2546 r2546Den 2384 16 226 := by decide +kernel
private theorem r2546G150 : Budget r2546Packed 2546 r2546Den 2400 16 123 := by decide +kernel
private theorem r2546G151 : Budget r2546Packed 2546 r2546Den 2416 16 154 := by decide +kernel
private theorem r2546G152 : Budget r2546Packed 2546 r2546Den 2432 16 67 := by decide +kernel
private theorem r2546G153 : Budget r2546Packed 2546 r2546Den 2448 16 58 := by decide +kernel
private theorem r2546G154 : Budget r2546Packed 2546 r2546Den 2464 16 107 := by decide +kernel
private theorem r2546G155 : Budget r2546Packed 2546 r2546Den 2480 16 67 := by decide +kernel
private theorem r2546G156 : Budget r2546Packed 2546 r2546Den 2496 16 126 := by decide +kernel
private theorem r2546G157 : Budget r2546Packed 2546 r2546Den 2512 16 66 := by decide +kernel
private theorem r2546G158 : Budget r2546Packed 2546 r2546Den 2528 16 124 := by decide +kernel
private theorem r2546G159 : Budget r2546Packed 2546 r2546Den 2544 16 234 := by decide +kernel
private theorem r2546G160 : Budget r2546Packed 2546 r2546Den 2560 16 232 := by decide +kernel
private theorem r2546G161 : Budget r2546Packed 2546 r2546Den 2576 16 165 := by decide +kernel
private theorem r2546G162 : Budget r2546Packed 2546 r2546Den 2592 16 388 := by decide +kernel
private theorem r2546G163 : Budget r2546Packed 2546 r2546Den 2608 16 429 := by decide +kernel
private theorem r2546G164 : Budget r2546Packed 2546 r2546Den 2624 16 463 := by decide +kernel
private theorem r2546G165 : Budget r2546Packed 2546 r2546Den 2640 16 565 := by decide +kernel
private theorem r2546G166 : Budget r2546Packed 2546 r2546Den 2656 16 1325 := by decide +kernel
private theorem r2546G167 : Budget r2546Packed 2546 r2546Den 2672 16 867 := by decide +kernel
private theorem r2546G168 : Budget r2546Packed 2546 r2546Den 2688 16 15 := by decide +kernel
private theorem r2546G169 : Budget r2546Packed 2546 r2546Den 2704 4 0 := by decide +kernel
private theorem r2546S2304N32 : Budget r2546Packed 2546 r2546Den 2304 32 2 := @join r2546Packed 2546 r2546Den 2304 16 16 1 1 r2546G144 r2546G145
private theorem r2546S2336N32 : Budget r2546Packed 2546 r2546Den 2336 32 2 := @join r2546Packed 2546 r2546Den 2336 16 16 1 1 r2546G146 r2546G147
private theorem r2546S2368N32 : Budget r2546Packed 2546 r2546Den 2368 32 233 := @join r2546Packed 2546 r2546Den 2368 16 16 7 226 r2546G148 r2546G149
private theorem r2546S2400N32 : Budget r2546Packed 2546 r2546Den 2400 32 277 := @join r2546Packed 2546 r2546Den 2400 16 16 123 154 r2546G150 r2546G151
private theorem r2546S2432N32 : Budget r2546Packed 2546 r2546Den 2432 32 125 := @join r2546Packed 2546 r2546Den 2432 16 16 67 58 r2546G152 r2546G153
private theorem r2546S2464N32 : Budget r2546Packed 2546 r2546Den 2464 32 174 := @join r2546Packed 2546 r2546Den 2464 16 16 107 67 r2546G154 r2546G155
private theorem r2546S2496N32 : Budget r2546Packed 2546 r2546Den 2496 32 192 := @join r2546Packed 2546 r2546Den 2496 16 16 126 66 r2546G156 r2546G157
private theorem r2546S2528N32 : Budget r2546Packed 2546 r2546Den 2528 32 358 := @join r2546Packed 2546 r2546Den 2528 16 16 124 234 r2546G158 r2546G159
private theorem r2546S2560N32 : Budget r2546Packed 2546 r2546Den 2560 32 397 := @join r2546Packed 2546 r2546Den 2560 16 16 232 165 r2546G160 r2546G161
private theorem r2546S2592N32 : Budget r2546Packed 2546 r2546Den 2592 32 817 := @join r2546Packed 2546 r2546Den 2592 16 16 388 429 r2546G162 r2546G163
private theorem r2546S2624N32 : Budget r2546Packed 2546 r2546Den 2624 32 1028 := @join r2546Packed 2546 r2546Den 2624 16 16 463 565 r2546G164 r2546G165
private theorem r2546S2656N32 : Budget r2546Packed 2546 r2546Den 2656 32 2192 := @join r2546Packed 2546 r2546Den 2656 16 16 1325 867 r2546G166 r2546G167
private theorem r2546S2688N20 : Budget r2546Packed 2546 r2546Den 2688 20 15 := @join r2546Packed 2546 r2546Den 2688 16 4 15 0 r2546G168 r2546G169
private theorem r2546S2304N64 : Budget r2546Packed 2546 r2546Den 2304 64 4 := @join r2546Packed 2546 r2546Den 2304 32 32 2 2 r2546S2304N32 r2546S2336N32
private theorem r2546S2368N64 : Budget r2546Packed 2546 r2546Den 2368 64 510 := @join r2546Packed 2546 r2546Den 2368 32 32 233 277 r2546S2368N32 r2546S2400N32
private theorem r2546S2432N64 : Budget r2546Packed 2546 r2546Den 2432 64 299 := @join r2546Packed 2546 r2546Den 2432 32 32 125 174 r2546S2432N32 r2546S2464N32
private theorem r2546S2496N64 : Budget r2546Packed 2546 r2546Den 2496 64 550 := @join r2546Packed 2546 r2546Den 2496 32 32 192 358 r2546S2496N32 r2546S2528N32
private theorem r2546S2560N64 : Budget r2546Packed 2546 r2546Den 2560 64 1214 := @join r2546Packed 2546 r2546Den 2560 32 32 397 817 r2546S2560N32 r2546S2592N32
private theorem r2546S2624N64 : Budget r2546Packed 2546 r2546Den 2624 64 3220 := @join r2546Packed 2546 r2546Den 2624 32 32 1028 2192 r2546S2624N32 r2546S2656N32
private theorem r2546S2304N128 : Budget r2546Packed 2546 r2546Den 2304 128 514 := @join r2546Packed 2546 r2546Den 2304 64 64 4 510 r2546S2304N64 r2546S2368N64
private theorem r2546S2432N128 : Budget r2546Packed 2546 r2546Den 2432 128 849 := @join r2546Packed 2546 r2546Den 2432 64 64 299 550 r2546S2432N64 r2546S2496N64
private theorem r2546S2560N128 : Budget r2546Packed 2546 r2546Den 2560 128 4434 := @join r2546Packed 2546 r2546Den 2560 64 64 1214 3220 r2546S2560N64 r2546S2624N64
private theorem r2546S2304N256 : Budget r2546Packed 2546 r2546Den 2304 256 1363 := @join r2546Packed 2546 r2546Den 2304 128 128 514 849 r2546S2304N128 r2546S2432N128
private theorem r2546S2560N148 : Budget r2546Packed 2546 r2546Den 2560 148 4449 := @join r2546Packed 2546 r2546Den 2560 128 20 4434 15 r2546S2560N128 r2546S2688N20
private theorem r2546S2304N404 : Budget r2546Packed 2546 r2546Den 2304 404 5812 := @join r2546Packed 2546 r2546Den 2304 256 148 1363 4449 r2546S2304N256 r2546S2560N148
theorem r2546Part3 : Budget r2546Packed 2546 r2546Den 2304 404 5812 := r2546S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
