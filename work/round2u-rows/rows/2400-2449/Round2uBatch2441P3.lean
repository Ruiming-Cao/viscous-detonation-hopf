import Round2uBatch2441Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2441G144 : Budget r2441Packed 2441 r2441Den 2304 16 1 := by decide +kernel
private theorem r2441G145 : Budget r2441Packed 2441 r2441Den 2320 16 1 := by decide +kernel
private theorem r2441G146 : Budget r2441Packed 2441 r2441Den 2336 16 1 := by decide +kernel
private theorem r2441G147 : Budget r2441Packed 2441 r2441Den 2352 16 1 := by decide +kernel
private theorem r2441G148 : Budget r2441Packed 2441 r2441Den 2368 16 1 := by decide +kernel
private theorem r2441G149 : Budget r2441Packed 2441 r2441Den 2384 16 85 := by decide +kernel
private theorem r2441G150 : Budget r2441Packed 2441 r2441Den 2400 16 51 := by decide +kernel
private theorem r2441G151 : Budget r2441Packed 2441 r2441Den 2416 16 55 := by decide +kernel
private theorem r2441G152 : Budget r2441Packed 2441 r2441Den 2432 16 66 := by decide +kernel
private theorem r2441G153 : Budget r2441Packed 2441 r2441Den 2448 16 27 := by decide +kernel
private theorem r2441G154 : Budget r2441Packed 2441 r2441Den 2464 16 30 := by decide +kernel
private theorem r2441G155 : Budget r2441Packed 2441 r2441Den 2480 16 20 := by decide +kernel
private theorem r2441G156 : Budget r2441Packed 2441 r2441Den 2496 16 32 := by decide +kernel
private theorem r2441G157 : Budget r2441Packed 2441 r2441Den 2512 16 68 := by decide +kernel
private theorem r2441G158 : Budget r2441Packed 2441 r2441Den 2528 16 99 := by decide +kernel
private theorem r2441G159 : Budget r2441Packed 2441 r2441Den 2544 16 71 := by decide +kernel
private theorem r2441G160 : Budget r2441Packed 2441 r2441Den 2560 16 68 := by decide +kernel
private theorem r2441G161 : Budget r2441Packed 2441 r2441Den 2576 16 75 := by decide +kernel
private theorem r2441G162 : Budget r2441Packed 2441 r2441Den 2592 16 150 := by decide +kernel
private theorem r2441G163 : Budget r2441Packed 2441 r2441Den 2608 16 207 := by decide +kernel
private theorem r2441G164 : Budget r2441Packed 2441 r2441Den 2624 16 139 := by decide +kernel
private theorem r2441G165 : Budget r2441Packed 2441 r2441Den 2640 16 288 := by decide +kernel
private theorem r2441G166 : Budget r2441Packed 2441 r2441Den 2656 16 227 := by decide +kernel
private theorem r2441G167 : Budget r2441Packed 2441 r2441Den 2672 16 303 := by decide +kernel
private theorem r2441G168 : Budget r2441Packed 2441 r2441Den 2688 16 11 := by decide +kernel
private theorem r2441G169 : Budget r2441Packed 2441 r2441Den 2704 4 0 := by decide +kernel
private theorem r2441S2304N32 : Budget r2441Packed 2441 r2441Den 2304 32 2 := @join r2441Packed 2441 r2441Den 2304 16 16 1 1 r2441G144 r2441G145
private theorem r2441S2336N32 : Budget r2441Packed 2441 r2441Den 2336 32 2 := @join r2441Packed 2441 r2441Den 2336 16 16 1 1 r2441G146 r2441G147
private theorem r2441S2368N32 : Budget r2441Packed 2441 r2441Den 2368 32 86 := @join r2441Packed 2441 r2441Den 2368 16 16 1 85 r2441G148 r2441G149
private theorem r2441S2400N32 : Budget r2441Packed 2441 r2441Den 2400 32 106 := @join r2441Packed 2441 r2441Den 2400 16 16 51 55 r2441G150 r2441G151
private theorem r2441S2432N32 : Budget r2441Packed 2441 r2441Den 2432 32 93 := @join r2441Packed 2441 r2441Den 2432 16 16 66 27 r2441G152 r2441G153
private theorem r2441S2464N32 : Budget r2441Packed 2441 r2441Den 2464 32 50 := @join r2441Packed 2441 r2441Den 2464 16 16 30 20 r2441G154 r2441G155
private theorem r2441S2496N32 : Budget r2441Packed 2441 r2441Den 2496 32 100 := @join r2441Packed 2441 r2441Den 2496 16 16 32 68 r2441G156 r2441G157
private theorem r2441S2528N32 : Budget r2441Packed 2441 r2441Den 2528 32 170 := @join r2441Packed 2441 r2441Den 2528 16 16 99 71 r2441G158 r2441G159
private theorem r2441S2560N32 : Budget r2441Packed 2441 r2441Den 2560 32 143 := @join r2441Packed 2441 r2441Den 2560 16 16 68 75 r2441G160 r2441G161
private theorem r2441S2592N32 : Budget r2441Packed 2441 r2441Den 2592 32 357 := @join r2441Packed 2441 r2441Den 2592 16 16 150 207 r2441G162 r2441G163
private theorem r2441S2624N32 : Budget r2441Packed 2441 r2441Den 2624 32 427 := @join r2441Packed 2441 r2441Den 2624 16 16 139 288 r2441G164 r2441G165
private theorem r2441S2656N32 : Budget r2441Packed 2441 r2441Den 2656 32 530 := @join r2441Packed 2441 r2441Den 2656 16 16 227 303 r2441G166 r2441G167
private theorem r2441S2688N20 : Budget r2441Packed 2441 r2441Den 2688 20 11 := @join r2441Packed 2441 r2441Den 2688 16 4 11 0 r2441G168 r2441G169
private theorem r2441S2304N64 : Budget r2441Packed 2441 r2441Den 2304 64 4 := @join r2441Packed 2441 r2441Den 2304 32 32 2 2 r2441S2304N32 r2441S2336N32
private theorem r2441S2368N64 : Budget r2441Packed 2441 r2441Den 2368 64 192 := @join r2441Packed 2441 r2441Den 2368 32 32 86 106 r2441S2368N32 r2441S2400N32
private theorem r2441S2432N64 : Budget r2441Packed 2441 r2441Den 2432 64 143 := @join r2441Packed 2441 r2441Den 2432 32 32 93 50 r2441S2432N32 r2441S2464N32
private theorem r2441S2496N64 : Budget r2441Packed 2441 r2441Den 2496 64 270 := @join r2441Packed 2441 r2441Den 2496 32 32 100 170 r2441S2496N32 r2441S2528N32
private theorem r2441S2560N64 : Budget r2441Packed 2441 r2441Den 2560 64 500 := @join r2441Packed 2441 r2441Den 2560 32 32 143 357 r2441S2560N32 r2441S2592N32
private theorem r2441S2624N64 : Budget r2441Packed 2441 r2441Den 2624 64 957 := @join r2441Packed 2441 r2441Den 2624 32 32 427 530 r2441S2624N32 r2441S2656N32
private theorem r2441S2304N128 : Budget r2441Packed 2441 r2441Den 2304 128 196 := @join r2441Packed 2441 r2441Den 2304 64 64 4 192 r2441S2304N64 r2441S2368N64
private theorem r2441S2432N128 : Budget r2441Packed 2441 r2441Den 2432 128 413 := @join r2441Packed 2441 r2441Den 2432 64 64 143 270 r2441S2432N64 r2441S2496N64
private theorem r2441S2560N128 : Budget r2441Packed 2441 r2441Den 2560 128 1457 := @join r2441Packed 2441 r2441Den 2560 64 64 500 957 r2441S2560N64 r2441S2624N64
private theorem r2441S2304N256 : Budget r2441Packed 2441 r2441Den 2304 256 609 := @join r2441Packed 2441 r2441Den 2304 128 128 196 413 r2441S2304N128 r2441S2432N128
private theorem r2441S2560N148 : Budget r2441Packed 2441 r2441Den 2560 148 1468 := @join r2441Packed 2441 r2441Den 2560 128 20 1457 11 r2441S2560N128 r2441S2688N20
private theorem r2441S2304N404 : Budget r2441Packed 2441 r2441Den 2304 404 2077 := @join r2441Packed 2441 r2441Den 2304 256 148 609 1468 r2441S2304N256 r2441S2560N148
theorem r2441Part3 : Budget r2441Packed 2441 r2441Den 2304 404 2077 := r2441S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
