import Round2uBatch2613Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2613G144 : Budget r2613Packed 2613 r2613Den 2304 16 1 := by decide +kernel
private theorem r2613G145 : Budget r2613Packed 2613 r2613Den 2320 16 1 := by decide +kernel
private theorem r2613G146 : Budget r2613Packed 2613 r2613Den 2336 16 1 := by decide +kernel
private theorem r2613G147 : Budget r2613Packed 2613 r2613Den 2352 16 1 := by decide +kernel
private theorem r2613G148 : Budget r2613Packed 2613 r2613Den 2368 16 1 := by decide +kernel
private theorem r2613G149 : Budget r2613Packed 2613 r2613Den 2384 16 75 := by decide +kernel
private theorem r2613G150 : Budget r2613Packed 2613 r2613Den 2400 16 29 := by decide +kernel
private theorem r2613G151 : Budget r2613Packed 2613 r2613Den 2416 16 40 := by decide +kernel
private theorem r2613G152 : Budget r2613Packed 2613 r2613Den 2432 16 64 := by decide +kernel
private theorem r2613G153 : Budget r2613Packed 2613 r2613Den 2448 16 24 := by decide +kernel
private theorem r2613G154 : Budget r2613Packed 2613 r2613Den 2464 16 17 := by decide +kernel
private theorem r2613G155 : Budget r2613Packed 2613 r2613Den 2480 16 38 := by decide +kernel
private theorem r2613G156 : Budget r2613Packed 2613 r2613Den 2496 16 36 := by decide +kernel
private theorem r2613G157 : Budget r2613Packed 2613 r2613Den 2512 16 50 := by decide +kernel
private theorem r2613G158 : Budget r2613Packed 2613 r2613Den 2528 16 60 := by decide +kernel
private theorem r2613G159 : Budget r2613Packed 2613 r2613Den 2544 16 118 := by decide +kernel
private theorem r2613G160 : Budget r2613Packed 2613 r2613Den 2560 16 93 := by decide +kernel
private theorem r2613G161 : Budget r2613Packed 2613 r2613Den 2576 16 57 := by decide +kernel
private theorem r2613G162 : Budget r2613Packed 2613 r2613Den 2592 16 99 := by decide +kernel
private theorem r2613G163 : Budget r2613Packed 2613 r2613Den 2608 16 236 := by decide +kernel
private theorem r2613G164 : Budget r2613Packed 2613 r2613Den 2624 16 234 := by decide +kernel
private theorem r2613G165 : Budget r2613Packed 2613 r2613Den 2640 16 159 := by decide +kernel
private theorem r2613G166 : Budget r2613Packed 2613 r2613Den 2656 16 217 := by decide +kernel
private theorem r2613G167 : Budget r2613Packed 2613 r2613Den 2672 16 211 := by decide +kernel
private theorem r2613G168 : Budget r2613Packed 2613 r2613Den 2688 16 7 := by decide +kernel
private theorem r2613G169 : Budget r2613Packed 2613 r2613Den 2704 4 0 := by decide +kernel
private theorem r2613S2304N32 : Budget r2613Packed 2613 r2613Den 2304 32 2 := @join r2613Packed 2613 r2613Den 2304 16 16 1 1 r2613G144 r2613G145
private theorem r2613S2336N32 : Budget r2613Packed 2613 r2613Den 2336 32 2 := @join r2613Packed 2613 r2613Den 2336 16 16 1 1 r2613G146 r2613G147
private theorem r2613S2368N32 : Budget r2613Packed 2613 r2613Den 2368 32 76 := @join r2613Packed 2613 r2613Den 2368 16 16 1 75 r2613G148 r2613G149
private theorem r2613S2400N32 : Budget r2613Packed 2613 r2613Den 2400 32 69 := @join r2613Packed 2613 r2613Den 2400 16 16 29 40 r2613G150 r2613G151
private theorem r2613S2432N32 : Budget r2613Packed 2613 r2613Den 2432 32 88 := @join r2613Packed 2613 r2613Den 2432 16 16 64 24 r2613G152 r2613G153
private theorem r2613S2464N32 : Budget r2613Packed 2613 r2613Den 2464 32 55 := @join r2613Packed 2613 r2613Den 2464 16 16 17 38 r2613G154 r2613G155
private theorem r2613S2496N32 : Budget r2613Packed 2613 r2613Den 2496 32 86 := @join r2613Packed 2613 r2613Den 2496 16 16 36 50 r2613G156 r2613G157
private theorem r2613S2528N32 : Budget r2613Packed 2613 r2613Den 2528 32 178 := @join r2613Packed 2613 r2613Den 2528 16 16 60 118 r2613G158 r2613G159
private theorem r2613S2560N32 : Budget r2613Packed 2613 r2613Den 2560 32 150 := @join r2613Packed 2613 r2613Den 2560 16 16 93 57 r2613G160 r2613G161
private theorem r2613S2592N32 : Budget r2613Packed 2613 r2613Den 2592 32 335 := @join r2613Packed 2613 r2613Den 2592 16 16 99 236 r2613G162 r2613G163
private theorem r2613S2624N32 : Budget r2613Packed 2613 r2613Den 2624 32 393 := @join r2613Packed 2613 r2613Den 2624 16 16 234 159 r2613G164 r2613G165
private theorem r2613S2656N32 : Budget r2613Packed 2613 r2613Den 2656 32 428 := @join r2613Packed 2613 r2613Den 2656 16 16 217 211 r2613G166 r2613G167
private theorem r2613S2688N20 : Budget r2613Packed 2613 r2613Den 2688 20 7 := @join r2613Packed 2613 r2613Den 2688 16 4 7 0 r2613G168 r2613G169
private theorem r2613S2304N64 : Budget r2613Packed 2613 r2613Den 2304 64 4 := @join r2613Packed 2613 r2613Den 2304 32 32 2 2 r2613S2304N32 r2613S2336N32
private theorem r2613S2368N64 : Budget r2613Packed 2613 r2613Den 2368 64 145 := @join r2613Packed 2613 r2613Den 2368 32 32 76 69 r2613S2368N32 r2613S2400N32
private theorem r2613S2432N64 : Budget r2613Packed 2613 r2613Den 2432 64 143 := @join r2613Packed 2613 r2613Den 2432 32 32 88 55 r2613S2432N32 r2613S2464N32
private theorem r2613S2496N64 : Budget r2613Packed 2613 r2613Den 2496 64 264 := @join r2613Packed 2613 r2613Den 2496 32 32 86 178 r2613S2496N32 r2613S2528N32
private theorem r2613S2560N64 : Budget r2613Packed 2613 r2613Den 2560 64 485 := @join r2613Packed 2613 r2613Den 2560 32 32 150 335 r2613S2560N32 r2613S2592N32
private theorem r2613S2624N64 : Budget r2613Packed 2613 r2613Den 2624 64 821 := @join r2613Packed 2613 r2613Den 2624 32 32 393 428 r2613S2624N32 r2613S2656N32
private theorem r2613S2304N128 : Budget r2613Packed 2613 r2613Den 2304 128 149 := @join r2613Packed 2613 r2613Den 2304 64 64 4 145 r2613S2304N64 r2613S2368N64
private theorem r2613S2432N128 : Budget r2613Packed 2613 r2613Den 2432 128 407 := @join r2613Packed 2613 r2613Den 2432 64 64 143 264 r2613S2432N64 r2613S2496N64
private theorem r2613S2560N128 : Budget r2613Packed 2613 r2613Den 2560 128 1306 := @join r2613Packed 2613 r2613Den 2560 64 64 485 821 r2613S2560N64 r2613S2624N64
private theorem r2613S2304N256 : Budget r2613Packed 2613 r2613Den 2304 256 556 := @join r2613Packed 2613 r2613Den 2304 128 128 149 407 r2613S2304N128 r2613S2432N128
private theorem r2613S2560N148 : Budget r2613Packed 2613 r2613Den 2560 148 1313 := @join r2613Packed 2613 r2613Den 2560 128 20 1306 7 r2613S2560N128 r2613S2688N20
private theorem r2613S2304N404 : Budget r2613Packed 2613 r2613Den 2304 404 1869 := @join r2613Packed 2613 r2613Den 2304 256 148 556 1313 r2613S2304N256 r2613S2560N148
theorem r2613Part3 : Budget r2613Packed 2613 r2613Den 2304 404 1869 := r2613S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
