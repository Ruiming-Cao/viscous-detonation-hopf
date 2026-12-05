import Round2uBatch2473Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2473G144 : Budget r2473Packed 2473 r2473Den 2304 16 1 := by decide +kernel
private theorem r2473G145 : Budget r2473Packed 2473 r2473Den 2320 16 1 := by decide +kernel
private theorem r2473G146 : Budget r2473Packed 2473 r2473Den 2336 16 1 := by decide +kernel
private theorem r2473G147 : Budget r2473Packed 2473 r2473Den 2352 16 1 := by decide +kernel
private theorem r2473G148 : Budget r2473Packed 2473 r2473Den 2368 16 5 := by decide +kernel
private theorem r2473G149 : Budget r2473Packed 2473 r2473Den 2384 16 128 := by decide +kernel
private theorem r2473G150 : Budget r2473Packed 2473 r2473Den 2400 16 71 := by decide +kernel
private theorem r2473G151 : Budget r2473Packed 2473 r2473Den 2416 16 74 := by decide +kernel
private theorem r2473G152 : Budget r2473Packed 2473 r2473Den 2432 16 63 := by decide +kernel
private theorem r2473G153 : Budget r2473Packed 2473 r2473Den 2448 16 60 := by decide +kernel
private theorem r2473G154 : Budget r2473Packed 2473 r2473Den 2464 16 36 := by decide +kernel
private theorem r2473G155 : Budget r2473Packed 2473 r2473Den 2480 16 41 := by decide +kernel
private theorem r2473G156 : Budget r2473Packed 2473 r2473Den 2496 16 49 := by decide +kernel
private theorem r2473G157 : Budget r2473Packed 2473 r2473Den 2512 16 38 := by decide +kernel
private theorem r2473G158 : Budget r2473Packed 2473 r2473Den 2528 16 65 := by decide +kernel
private theorem r2473G159 : Budget r2473Packed 2473 r2473Den 2544 16 93 := by decide +kernel
private theorem r2473G160 : Budget r2473Packed 2473 r2473Den 2560 16 66 := by decide +kernel
private theorem r2473G161 : Budget r2473Packed 2473 r2473Den 2576 16 122 := by decide +kernel
private theorem r2473G162 : Budget r2473Packed 2473 r2473Den 2592 16 215 := by decide +kernel
private theorem r2473G163 : Budget r2473Packed 2473 r2473Den 2608 16 240 := by decide +kernel
private theorem r2473G164 : Budget r2473Packed 2473 r2473Den 2624 16 262 := by decide +kernel
private theorem r2473G165 : Budget r2473Packed 2473 r2473Den 2640 16 409 := by decide +kernel
private theorem r2473G166 : Budget r2473Packed 2473 r2473Den 2656 16 659 := by decide +kernel
private theorem r2473G167 : Budget r2473Packed 2473 r2473Den 2672 16 438 := by decide +kernel
private theorem r2473G168 : Budget r2473Packed 2473 r2473Den 2688 16 16 := by decide +kernel
private theorem r2473G169 : Budget r2473Packed 2473 r2473Den 2704 4 0 := by decide +kernel
private theorem r2473S2304N32 : Budget r2473Packed 2473 r2473Den 2304 32 2 := @join r2473Packed 2473 r2473Den 2304 16 16 1 1 r2473G144 r2473G145
private theorem r2473S2336N32 : Budget r2473Packed 2473 r2473Den 2336 32 2 := @join r2473Packed 2473 r2473Den 2336 16 16 1 1 r2473G146 r2473G147
private theorem r2473S2368N32 : Budget r2473Packed 2473 r2473Den 2368 32 133 := @join r2473Packed 2473 r2473Den 2368 16 16 5 128 r2473G148 r2473G149
private theorem r2473S2400N32 : Budget r2473Packed 2473 r2473Den 2400 32 145 := @join r2473Packed 2473 r2473Den 2400 16 16 71 74 r2473G150 r2473G151
private theorem r2473S2432N32 : Budget r2473Packed 2473 r2473Den 2432 32 123 := @join r2473Packed 2473 r2473Den 2432 16 16 63 60 r2473G152 r2473G153
private theorem r2473S2464N32 : Budget r2473Packed 2473 r2473Den 2464 32 77 := @join r2473Packed 2473 r2473Den 2464 16 16 36 41 r2473G154 r2473G155
private theorem r2473S2496N32 : Budget r2473Packed 2473 r2473Den 2496 32 87 := @join r2473Packed 2473 r2473Den 2496 16 16 49 38 r2473G156 r2473G157
private theorem r2473S2528N32 : Budget r2473Packed 2473 r2473Den 2528 32 158 := @join r2473Packed 2473 r2473Den 2528 16 16 65 93 r2473G158 r2473G159
private theorem r2473S2560N32 : Budget r2473Packed 2473 r2473Den 2560 32 188 := @join r2473Packed 2473 r2473Den 2560 16 16 66 122 r2473G160 r2473G161
private theorem r2473S2592N32 : Budget r2473Packed 2473 r2473Den 2592 32 455 := @join r2473Packed 2473 r2473Den 2592 16 16 215 240 r2473G162 r2473G163
private theorem r2473S2624N32 : Budget r2473Packed 2473 r2473Den 2624 32 671 := @join r2473Packed 2473 r2473Den 2624 16 16 262 409 r2473G164 r2473G165
private theorem r2473S2656N32 : Budget r2473Packed 2473 r2473Den 2656 32 1097 := @join r2473Packed 2473 r2473Den 2656 16 16 659 438 r2473G166 r2473G167
private theorem r2473S2688N20 : Budget r2473Packed 2473 r2473Den 2688 20 16 := @join r2473Packed 2473 r2473Den 2688 16 4 16 0 r2473G168 r2473G169
private theorem r2473S2304N64 : Budget r2473Packed 2473 r2473Den 2304 64 4 := @join r2473Packed 2473 r2473Den 2304 32 32 2 2 r2473S2304N32 r2473S2336N32
private theorem r2473S2368N64 : Budget r2473Packed 2473 r2473Den 2368 64 278 := @join r2473Packed 2473 r2473Den 2368 32 32 133 145 r2473S2368N32 r2473S2400N32
private theorem r2473S2432N64 : Budget r2473Packed 2473 r2473Den 2432 64 200 := @join r2473Packed 2473 r2473Den 2432 32 32 123 77 r2473S2432N32 r2473S2464N32
private theorem r2473S2496N64 : Budget r2473Packed 2473 r2473Den 2496 64 245 := @join r2473Packed 2473 r2473Den 2496 32 32 87 158 r2473S2496N32 r2473S2528N32
private theorem r2473S2560N64 : Budget r2473Packed 2473 r2473Den 2560 64 643 := @join r2473Packed 2473 r2473Den 2560 32 32 188 455 r2473S2560N32 r2473S2592N32
private theorem r2473S2624N64 : Budget r2473Packed 2473 r2473Den 2624 64 1768 := @join r2473Packed 2473 r2473Den 2624 32 32 671 1097 r2473S2624N32 r2473S2656N32
private theorem r2473S2304N128 : Budget r2473Packed 2473 r2473Den 2304 128 282 := @join r2473Packed 2473 r2473Den 2304 64 64 4 278 r2473S2304N64 r2473S2368N64
private theorem r2473S2432N128 : Budget r2473Packed 2473 r2473Den 2432 128 445 := @join r2473Packed 2473 r2473Den 2432 64 64 200 245 r2473S2432N64 r2473S2496N64
private theorem r2473S2560N128 : Budget r2473Packed 2473 r2473Den 2560 128 2411 := @join r2473Packed 2473 r2473Den 2560 64 64 643 1768 r2473S2560N64 r2473S2624N64
private theorem r2473S2304N256 : Budget r2473Packed 2473 r2473Den 2304 256 727 := @join r2473Packed 2473 r2473Den 2304 128 128 282 445 r2473S2304N128 r2473S2432N128
private theorem r2473S2560N148 : Budget r2473Packed 2473 r2473Den 2560 148 2427 := @join r2473Packed 2473 r2473Den 2560 128 20 2411 16 r2473S2560N128 r2473S2688N20
private theorem r2473S2304N404 : Budget r2473Packed 2473 r2473Den 2304 404 3154 := @join r2473Packed 2473 r2473Den 2304 256 148 727 2427 r2473S2304N256 r2473S2560N148
theorem r2473Part3 : Budget r2473Packed 2473 r2473Den 2304 404 3154 := r2473S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
