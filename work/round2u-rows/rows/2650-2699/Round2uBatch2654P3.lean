import Round2uBatch2654Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2654G144 : Budget r2654Packed 2654 r2654Den 2304 16 1 := by decide +kernel
private theorem r2654G145 : Budget r2654Packed 2654 r2654Den 2320 16 1 := by decide +kernel
private theorem r2654G146 : Budget r2654Packed 2654 r2654Den 2336 16 1 := by decide +kernel
private theorem r2654G147 : Budget r2654Packed 2654 r2654Den 2352 16 1 := by decide +kernel
private theorem r2654G148 : Budget r2654Packed 2654 r2654Den 2368 16 1 := by decide +kernel
private theorem r2654G149 : Budget r2654Packed 2654 r2654Den 2384 16 83 := by decide +kernel
private theorem r2654G150 : Budget r2654Packed 2654 r2654Den 2400 16 95 := by decide +kernel
private theorem r2654G151 : Budget r2654Packed 2654 r2654Den 2416 16 47 := by decide +kernel
private theorem r2654G152 : Budget r2654Packed 2654 r2654Den 2432 16 57 := by decide +kernel
private theorem r2654G153 : Budget r2654Packed 2654 r2654Den 2448 16 68 := by decide +kernel
private theorem r2654G154 : Budget r2654Packed 2654 r2654Den 2464 16 35 := by decide +kernel
private theorem r2654G155 : Budget r2654Packed 2654 r2654Den 2480 16 59 := by decide +kernel
private theorem r2654G156 : Budget r2654Packed 2654 r2654Den 2496 16 35 := by decide +kernel
private theorem r2654G157 : Budget r2654Packed 2654 r2654Den 2512 16 71 := by decide +kernel
private theorem r2654G158 : Budget r2654Packed 2654 r2654Den 2528 16 77 := by decide +kernel
private theorem r2654G159 : Budget r2654Packed 2654 r2654Den 2544 16 88 := by decide +kernel
private theorem r2654G160 : Budget r2654Packed 2654 r2654Den 2560 16 142 := by decide +kernel
private theorem r2654G161 : Budget r2654Packed 2654 r2654Den 2576 16 78 := by decide +kernel
private theorem r2654G162 : Budget r2654Packed 2654 r2654Den 2592 16 164 := by decide +kernel
private theorem r2654G163 : Budget r2654Packed 2654 r2654Den 2608 16 295 := by decide +kernel
private theorem r2654G164 : Budget r2654Packed 2654 r2654Den 2624 16 206 := by decide +kernel
private theorem r2654G165 : Budget r2654Packed 2654 r2654Den 2640 16 356 := by decide +kernel
private theorem r2654G166 : Budget r2654Packed 2654 r2654Den 2656 16 353 := by decide +kernel
private theorem r2654G167 : Budget r2654Packed 2654 r2654Den 2672 16 378 := by decide +kernel
private theorem r2654G168 : Budget r2654Packed 2654 r2654Den 2688 16 8 := by decide +kernel
private theorem r2654G169 : Budget r2654Packed 2654 r2654Den 2704 4 0 := by decide +kernel
private theorem r2654S2304N32 : Budget r2654Packed 2654 r2654Den 2304 32 2 := @join r2654Packed 2654 r2654Den 2304 16 16 1 1 r2654G144 r2654G145
private theorem r2654S2336N32 : Budget r2654Packed 2654 r2654Den 2336 32 2 := @join r2654Packed 2654 r2654Den 2336 16 16 1 1 r2654G146 r2654G147
private theorem r2654S2368N32 : Budget r2654Packed 2654 r2654Den 2368 32 84 := @join r2654Packed 2654 r2654Den 2368 16 16 1 83 r2654G148 r2654G149
private theorem r2654S2400N32 : Budget r2654Packed 2654 r2654Den 2400 32 142 := @join r2654Packed 2654 r2654Den 2400 16 16 95 47 r2654G150 r2654G151
private theorem r2654S2432N32 : Budget r2654Packed 2654 r2654Den 2432 32 125 := @join r2654Packed 2654 r2654Den 2432 16 16 57 68 r2654G152 r2654G153
private theorem r2654S2464N32 : Budget r2654Packed 2654 r2654Den 2464 32 94 := @join r2654Packed 2654 r2654Den 2464 16 16 35 59 r2654G154 r2654G155
private theorem r2654S2496N32 : Budget r2654Packed 2654 r2654Den 2496 32 106 := @join r2654Packed 2654 r2654Den 2496 16 16 35 71 r2654G156 r2654G157
private theorem r2654S2528N32 : Budget r2654Packed 2654 r2654Den 2528 32 165 := @join r2654Packed 2654 r2654Den 2528 16 16 77 88 r2654G158 r2654G159
private theorem r2654S2560N32 : Budget r2654Packed 2654 r2654Den 2560 32 220 := @join r2654Packed 2654 r2654Den 2560 16 16 142 78 r2654G160 r2654G161
private theorem r2654S2592N32 : Budget r2654Packed 2654 r2654Den 2592 32 459 := @join r2654Packed 2654 r2654Den 2592 16 16 164 295 r2654G162 r2654G163
private theorem r2654S2624N32 : Budget r2654Packed 2654 r2654Den 2624 32 562 := @join r2654Packed 2654 r2654Den 2624 16 16 206 356 r2654G164 r2654G165
private theorem r2654S2656N32 : Budget r2654Packed 2654 r2654Den 2656 32 731 := @join r2654Packed 2654 r2654Den 2656 16 16 353 378 r2654G166 r2654G167
private theorem r2654S2688N20 : Budget r2654Packed 2654 r2654Den 2688 20 8 := @join r2654Packed 2654 r2654Den 2688 16 4 8 0 r2654G168 r2654G169
private theorem r2654S2304N64 : Budget r2654Packed 2654 r2654Den 2304 64 4 := @join r2654Packed 2654 r2654Den 2304 32 32 2 2 r2654S2304N32 r2654S2336N32
private theorem r2654S2368N64 : Budget r2654Packed 2654 r2654Den 2368 64 226 := @join r2654Packed 2654 r2654Den 2368 32 32 84 142 r2654S2368N32 r2654S2400N32
private theorem r2654S2432N64 : Budget r2654Packed 2654 r2654Den 2432 64 219 := @join r2654Packed 2654 r2654Den 2432 32 32 125 94 r2654S2432N32 r2654S2464N32
private theorem r2654S2496N64 : Budget r2654Packed 2654 r2654Den 2496 64 271 := @join r2654Packed 2654 r2654Den 2496 32 32 106 165 r2654S2496N32 r2654S2528N32
private theorem r2654S2560N64 : Budget r2654Packed 2654 r2654Den 2560 64 679 := @join r2654Packed 2654 r2654Den 2560 32 32 220 459 r2654S2560N32 r2654S2592N32
private theorem r2654S2624N64 : Budget r2654Packed 2654 r2654Den 2624 64 1293 := @join r2654Packed 2654 r2654Den 2624 32 32 562 731 r2654S2624N32 r2654S2656N32
private theorem r2654S2304N128 : Budget r2654Packed 2654 r2654Den 2304 128 230 := @join r2654Packed 2654 r2654Den 2304 64 64 4 226 r2654S2304N64 r2654S2368N64
private theorem r2654S2432N128 : Budget r2654Packed 2654 r2654Den 2432 128 490 := @join r2654Packed 2654 r2654Den 2432 64 64 219 271 r2654S2432N64 r2654S2496N64
private theorem r2654S2560N128 : Budget r2654Packed 2654 r2654Den 2560 128 1972 := @join r2654Packed 2654 r2654Den 2560 64 64 679 1293 r2654S2560N64 r2654S2624N64
private theorem r2654S2304N256 : Budget r2654Packed 2654 r2654Den 2304 256 720 := @join r2654Packed 2654 r2654Den 2304 128 128 230 490 r2654S2304N128 r2654S2432N128
private theorem r2654S2560N148 : Budget r2654Packed 2654 r2654Den 2560 148 1980 := @join r2654Packed 2654 r2654Den 2560 128 20 1972 8 r2654S2560N128 r2654S2688N20
private theorem r2654S2304N404 : Budget r2654Packed 2654 r2654Den 2304 404 2700 := @join r2654Packed 2654 r2654Den 2304 256 148 720 1980 r2654S2304N256 r2654S2560N148
theorem r2654Part3 : Budget r2654Packed 2654 r2654Den 2304 404 2700 := r2654S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
