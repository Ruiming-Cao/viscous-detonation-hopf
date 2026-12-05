import Round2uBatch2597Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2597G144 : Budget r2597Packed 2597 r2597Den 2304 16 1 := by decide +kernel
private theorem r2597G145 : Budget r2597Packed 2597 r2597Den 2320 16 1 := by decide +kernel
private theorem r2597G146 : Budget r2597Packed 2597 r2597Den 2336 16 1 := by decide +kernel
private theorem r2597G147 : Budget r2597Packed 2597 r2597Den 2352 16 1 := by decide +kernel
private theorem r2597G148 : Budget r2597Packed 2597 r2597Den 2368 16 2 := by decide +kernel
private theorem r2597G149 : Budget r2597Packed 2597 r2597Den 2384 16 77 := by decide +kernel
private theorem r2597G150 : Budget r2597Packed 2597 r2597Den 2400 16 50 := by decide +kernel
private theorem r2597G151 : Budget r2597Packed 2597 r2597Den 2416 16 56 := by decide +kernel
private theorem r2597G152 : Budget r2597Packed 2597 r2597Den 2432 16 37 := by decide +kernel
private theorem r2597G153 : Budget r2597Packed 2597 r2597Den 2448 16 39 := by decide +kernel
private theorem r2597G154 : Budget r2597Packed 2597 r2597Den 2464 16 20 := by decide +kernel
private theorem r2597G155 : Budget r2597Packed 2597 r2597Den 2480 16 42 := by decide +kernel
private theorem r2597G156 : Budget r2597Packed 2597 r2597Den 2496 16 22 := by decide +kernel
private theorem r2597G157 : Budget r2597Packed 2597 r2597Den 2512 16 51 := by decide +kernel
private theorem r2597G158 : Budget r2597Packed 2597 r2597Den 2528 16 81 := by decide +kernel
private theorem r2597G159 : Budget r2597Packed 2597 r2597Den 2544 16 104 := by decide +kernel
private theorem r2597G160 : Budget r2597Packed 2597 r2597Den 2560 16 105 := by decide +kernel
private theorem r2597G161 : Budget r2597Packed 2597 r2597Den 2576 16 114 := by decide +kernel
private theorem r2597G162 : Budget r2597Packed 2597 r2597Den 2592 16 139 := by decide +kernel
private theorem r2597G163 : Budget r2597Packed 2597 r2597Den 2608 16 108 := by decide +kernel
private theorem r2597G164 : Budget r2597Packed 2597 r2597Den 2624 16 129 := by decide +kernel
private theorem r2597G165 : Budget r2597Packed 2597 r2597Den 2640 16 406 := by decide +kernel
private theorem r2597G166 : Budget r2597Packed 2597 r2597Den 2656 16 255 := by decide +kernel
private theorem r2597G167 : Budget r2597Packed 2597 r2597Den 2672 16 266 := by decide +kernel
private theorem r2597G168 : Budget r2597Packed 2597 r2597Den 2688 16 7 := by decide +kernel
private theorem r2597G169 : Budget r2597Packed 2597 r2597Den 2704 4 0 := by decide +kernel
private theorem r2597S2304N32 : Budget r2597Packed 2597 r2597Den 2304 32 2 := @join r2597Packed 2597 r2597Den 2304 16 16 1 1 r2597G144 r2597G145
private theorem r2597S2336N32 : Budget r2597Packed 2597 r2597Den 2336 32 2 := @join r2597Packed 2597 r2597Den 2336 16 16 1 1 r2597G146 r2597G147
private theorem r2597S2368N32 : Budget r2597Packed 2597 r2597Den 2368 32 79 := @join r2597Packed 2597 r2597Den 2368 16 16 2 77 r2597G148 r2597G149
private theorem r2597S2400N32 : Budget r2597Packed 2597 r2597Den 2400 32 106 := @join r2597Packed 2597 r2597Den 2400 16 16 50 56 r2597G150 r2597G151
private theorem r2597S2432N32 : Budget r2597Packed 2597 r2597Den 2432 32 76 := @join r2597Packed 2597 r2597Den 2432 16 16 37 39 r2597G152 r2597G153
private theorem r2597S2464N32 : Budget r2597Packed 2597 r2597Den 2464 32 62 := @join r2597Packed 2597 r2597Den 2464 16 16 20 42 r2597G154 r2597G155
private theorem r2597S2496N32 : Budget r2597Packed 2597 r2597Den 2496 32 73 := @join r2597Packed 2597 r2597Den 2496 16 16 22 51 r2597G156 r2597G157
private theorem r2597S2528N32 : Budget r2597Packed 2597 r2597Den 2528 32 185 := @join r2597Packed 2597 r2597Den 2528 16 16 81 104 r2597G158 r2597G159
private theorem r2597S2560N32 : Budget r2597Packed 2597 r2597Den 2560 32 219 := @join r2597Packed 2597 r2597Den 2560 16 16 105 114 r2597G160 r2597G161
private theorem r2597S2592N32 : Budget r2597Packed 2597 r2597Den 2592 32 247 := @join r2597Packed 2597 r2597Den 2592 16 16 139 108 r2597G162 r2597G163
private theorem r2597S2624N32 : Budget r2597Packed 2597 r2597Den 2624 32 535 := @join r2597Packed 2597 r2597Den 2624 16 16 129 406 r2597G164 r2597G165
private theorem r2597S2656N32 : Budget r2597Packed 2597 r2597Den 2656 32 521 := @join r2597Packed 2597 r2597Den 2656 16 16 255 266 r2597G166 r2597G167
private theorem r2597S2688N20 : Budget r2597Packed 2597 r2597Den 2688 20 7 := @join r2597Packed 2597 r2597Den 2688 16 4 7 0 r2597G168 r2597G169
private theorem r2597S2304N64 : Budget r2597Packed 2597 r2597Den 2304 64 4 := @join r2597Packed 2597 r2597Den 2304 32 32 2 2 r2597S2304N32 r2597S2336N32
private theorem r2597S2368N64 : Budget r2597Packed 2597 r2597Den 2368 64 185 := @join r2597Packed 2597 r2597Den 2368 32 32 79 106 r2597S2368N32 r2597S2400N32
private theorem r2597S2432N64 : Budget r2597Packed 2597 r2597Den 2432 64 138 := @join r2597Packed 2597 r2597Den 2432 32 32 76 62 r2597S2432N32 r2597S2464N32
private theorem r2597S2496N64 : Budget r2597Packed 2597 r2597Den 2496 64 258 := @join r2597Packed 2597 r2597Den 2496 32 32 73 185 r2597S2496N32 r2597S2528N32
private theorem r2597S2560N64 : Budget r2597Packed 2597 r2597Den 2560 64 466 := @join r2597Packed 2597 r2597Den 2560 32 32 219 247 r2597S2560N32 r2597S2592N32
private theorem r2597S2624N64 : Budget r2597Packed 2597 r2597Den 2624 64 1056 := @join r2597Packed 2597 r2597Den 2624 32 32 535 521 r2597S2624N32 r2597S2656N32
private theorem r2597S2304N128 : Budget r2597Packed 2597 r2597Den 2304 128 189 := @join r2597Packed 2597 r2597Den 2304 64 64 4 185 r2597S2304N64 r2597S2368N64
private theorem r2597S2432N128 : Budget r2597Packed 2597 r2597Den 2432 128 396 := @join r2597Packed 2597 r2597Den 2432 64 64 138 258 r2597S2432N64 r2597S2496N64
private theorem r2597S2560N128 : Budget r2597Packed 2597 r2597Den 2560 128 1522 := @join r2597Packed 2597 r2597Den 2560 64 64 466 1056 r2597S2560N64 r2597S2624N64
private theorem r2597S2304N256 : Budget r2597Packed 2597 r2597Den 2304 256 585 := @join r2597Packed 2597 r2597Den 2304 128 128 189 396 r2597S2304N128 r2597S2432N128
private theorem r2597S2560N148 : Budget r2597Packed 2597 r2597Den 2560 148 1529 := @join r2597Packed 2597 r2597Den 2560 128 20 1522 7 r2597S2560N128 r2597S2688N20
private theorem r2597S2304N404 : Budget r2597Packed 2597 r2597Den 2304 404 2114 := @join r2597Packed 2597 r2597Den 2304 256 148 585 1529 r2597S2304N256 r2597S2560N148
theorem r2597Part3 : Budget r2597Packed 2597 r2597Den 2304 404 2114 := r2597S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
