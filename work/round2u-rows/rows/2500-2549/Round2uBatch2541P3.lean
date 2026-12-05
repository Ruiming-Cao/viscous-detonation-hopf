import Round2uBatch2541Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2541G144 : Budget r2541Packed 2541 r2541Den 2304 16 1 := by decide +kernel
private theorem r2541G145 : Budget r2541Packed 2541 r2541Den 2320 16 1 := by decide +kernel
private theorem r2541G146 : Budget r2541Packed 2541 r2541Den 2336 16 1 := by decide +kernel
private theorem r2541G147 : Budget r2541Packed 2541 r2541Den 2352 16 1 := by decide +kernel
private theorem r2541G148 : Budget r2541Packed 2541 r2541Den 2368 16 2 := by decide +kernel
private theorem r2541G149 : Budget r2541Packed 2541 r2541Den 2384 16 84 := by decide +kernel
private theorem r2541G150 : Budget r2541Packed 2541 r2541Den 2400 16 113 := by decide +kernel
private theorem r2541G151 : Budget r2541Packed 2541 r2541Den 2416 16 106 := by decide +kernel
private theorem r2541G152 : Budget r2541Packed 2541 r2541Den 2432 16 115 := by decide +kernel
private theorem r2541G153 : Budget r2541Packed 2541 r2541Den 2448 16 76 := by decide +kernel
private theorem r2541G154 : Budget r2541Packed 2541 r2541Den 2464 16 23 := by decide +kernel
private theorem r2541G155 : Budget r2541Packed 2541 r2541Den 2480 16 72 := by decide +kernel
private theorem r2541G156 : Budget r2541Packed 2541 r2541Den 2496 16 93 := by decide +kernel
private theorem r2541G157 : Budget r2541Packed 2541 r2541Den 2512 16 86 := by decide +kernel
private theorem r2541G158 : Budget r2541Packed 2541 r2541Den 2528 16 91 := by decide +kernel
private theorem r2541G159 : Budget r2541Packed 2541 r2541Den 2544 16 94 := by decide +kernel
private theorem r2541G160 : Budget r2541Packed 2541 r2541Den 2560 16 184 := by decide +kernel
private theorem r2541G161 : Budget r2541Packed 2541 r2541Den 2576 16 210 := by decide +kernel
private theorem r2541G162 : Budget r2541Packed 2541 r2541Den 2592 16 301 := by decide +kernel
private theorem r2541G163 : Budget r2541Packed 2541 r2541Den 2608 16 181 := by decide +kernel
private theorem r2541G164 : Budget r2541Packed 2541 r2541Den 2624 16 395 := by decide +kernel
private theorem r2541G165 : Budget r2541Packed 2541 r2541Den 2640 16 675 := by decide +kernel
private theorem r2541G166 : Budget r2541Packed 2541 r2541Den 2656 16 528 := by decide +kernel
private theorem r2541G167 : Budget r2541Packed 2541 r2541Den 2672 16 340 := by decide +kernel
private theorem r2541G168 : Budget r2541Packed 2541 r2541Den 2688 16 14 := by decide +kernel
private theorem r2541G169 : Budget r2541Packed 2541 r2541Den 2704 4 0 := by decide +kernel
private theorem r2541S2304N32 : Budget r2541Packed 2541 r2541Den 2304 32 2 := @join r2541Packed 2541 r2541Den 2304 16 16 1 1 r2541G144 r2541G145
private theorem r2541S2336N32 : Budget r2541Packed 2541 r2541Den 2336 32 2 := @join r2541Packed 2541 r2541Den 2336 16 16 1 1 r2541G146 r2541G147
private theorem r2541S2368N32 : Budget r2541Packed 2541 r2541Den 2368 32 86 := @join r2541Packed 2541 r2541Den 2368 16 16 2 84 r2541G148 r2541G149
private theorem r2541S2400N32 : Budget r2541Packed 2541 r2541Den 2400 32 219 := @join r2541Packed 2541 r2541Den 2400 16 16 113 106 r2541G150 r2541G151
private theorem r2541S2432N32 : Budget r2541Packed 2541 r2541Den 2432 32 191 := @join r2541Packed 2541 r2541Den 2432 16 16 115 76 r2541G152 r2541G153
private theorem r2541S2464N32 : Budget r2541Packed 2541 r2541Den 2464 32 95 := @join r2541Packed 2541 r2541Den 2464 16 16 23 72 r2541G154 r2541G155
private theorem r2541S2496N32 : Budget r2541Packed 2541 r2541Den 2496 32 179 := @join r2541Packed 2541 r2541Den 2496 16 16 93 86 r2541G156 r2541G157
private theorem r2541S2528N32 : Budget r2541Packed 2541 r2541Den 2528 32 185 := @join r2541Packed 2541 r2541Den 2528 16 16 91 94 r2541G158 r2541G159
private theorem r2541S2560N32 : Budget r2541Packed 2541 r2541Den 2560 32 394 := @join r2541Packed 2541 r2541Den 2560 16 16 184 210 r2541G160 r2541G161
private theorem r2541S2592N32 : Budget r2541Packed 2541 r2541Den 2592 32 482 := @join r2541Packed 2541 r2541Den 2592 16 16 301 181 r2541G162 r2541G163
private theorem r2541S2624N32 : Budget r2541Packed 2541 r2541Den 2624 32 1070 := @join r2541Packed 2541 r2541Den 2624 16 16 395 675 r2541G164 r2541G165
private theorem r2541S2656N32 : Budget r2541Packed 2541 r2541Den 2656 32 868 := @join r2541Packed 2541 r2541Den 2656 16 16 528 340 r2541G166 r2541G167
private theorem r2541S2688N20 : Budget r2541Packed 2541 r2541Den 2688 20 14 := @join r2541Packed 2541 r2541Den 2688 16 4 14 0 r2541G168 r2541G169
private theorem r2541S2304N64 : Budget r2541Packed 2541 r2541Den 2304 64 4 := @join r2541Packed 2541 r2541Den 2304 32 32 2 2 r2541S2304N32 r2541S2336N32
private theorem r2541S2368N64 : Budget r2541Packed 2541 r2541Den 2368 64 305 := @join r2541Packed 2541 r2541Den 2368 32 32 86 219 r2541S2368N32 r2541S2400N32
private theorem r2541S2432N64 : Budget r2541Packed 2541 r2541Den 2432 64 286 := @join r2541Packed 2541 r2541Den 2432 32 32 191 95 r2541S2432N32 r2541S2464N32
private theorem r2541S2496N64 : Budget r2541Packed 2541 r2541Den 2496 64 364 := @join r2541Packed 2541 r2541Den 2496 32 32 179 185 r2541S2496N32 r2541S2528N32
private theorem r2541S2560N64 : Budget r2541Packed 2541 r2541Den 2560 64 876 := @join r2541Packed 2541 r2541Den 2560 32 32 394 482 r2541S2560N32 r2541S2592N32
private theorem r2541S2624N64 : Budget r2541Packed 2541 r2541Den 2624 64 1938 := @join r2541Packed 2541 r2541Den 2624 32 32 1070 868 r2541S2624N32 r2541S2656N32
private theorem r2541S2304N128 : Budget r2541Packed 2541 r2541Den 2304 128 309 := @join r2541Packed 2541 r2541Den 2304 64 64 4 305 r2541S2304N64 r2541S2368N64
private theorem r2541S2432N128 : Budget r2541Packed 2541 r2541Den 2432 128 650 := @join r2541Packed 2541 r2541Den 2432 64 64 286 364 r2541S2432N64 r2541S2496N64
private theorem r2541S2560N128 : Budget r2541Packed 2541 r2541Den 2560 128 2814 := @join r2541Packed 2541 r2541Den 2560 64 64 876 1938 r2541S2560N64 r2541S2624N64
private theorem r2541S2304N256 : Budget r2541Packed 2541 r2541Den 2304 256 959 := @join r2541Packed 2541 r2541Den 2304 128 128 309 650 r2541S2304N128 r2541S2432N128
private theorem r2541S2560N148 : Budget r2541Packed 2541 r2541Den 2560 148 2828 := @join r2541Packed 2541 r2541Den 2560 128 20 2814 14 r2541S2560N128 r2541S2688N20
private theorem r2541S2304N404 : Budget r2541Packed 2541 r2541Den 2304 404 3787 := @join r2541Packed 2541 r2541Den 2304 256 148 959 2828 r2541S2304N256 r2541S2560N148
theorem r2541Part3 : Budget r2541Packed 2541 r2541Den 2304 404 3787 := r2541S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
