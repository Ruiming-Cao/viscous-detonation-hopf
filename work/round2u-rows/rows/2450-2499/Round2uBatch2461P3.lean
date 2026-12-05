import Round2uBatch2461Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2461G144 : Budget r2461Packed 2461 r2461Den 2304 16 1 := by decide +kernel
private theorem r2461G145 : Budget r2461Packed 2461 r2461Den 2320 16 1 := by decide +kernel
private theorem r2461G146 : Budget r2461Packed 2461 r2461Den 2336 16 1 := by decide +kernel
private theorem r2461G147 : Budget r2461Packed 2461 r2461Den 2352 16 1 := by decide +kernel
private theorem r2461G148 : Budget r2461Packed 2461 r2461Den 2368 16 3 := by decide +kernel
private theorem r2461G149 : Budget r2461Packed 2461 r2461Den 2384 16 134 := by decide +kernel
private theorem r2461G150 : Budget r2461Packed 2461 r2461Den 2400 16 85 := by decide +kernel
private theorem r2461G151 : Budget r2461Packed 2461 r2461Den 2416 16 93 := by decide +kernel
private theorem r2461G152 : Budget r2461Packed 2461 r2461Den 2432 16 70 := by decide +kernel
private theorem r2461G153 : Budget r2461Packed 2461 r2461Den 2448 16 36 := by decide +kernel
private theorem r2461G154 : Budget r2461Packed 2461 r2461Den 2464 16 38 := by decide +kernel
private theorem r2461G155 : Budget r2461Packed 2461 r2461Den 2480 16 27 := by decide +kernel
private theorem r2461G156 : Budget r2461Packed 2461 r2461Den 2496 16 38 := by decide +kernel
private theorem r2461G157 : Budget r2461Packed 2461 r2461Den 2512 16 69 := by decide +kernel
private theorem r2461G158 : Budget r2461Packed 2461 r2461Den 2528 16 49 := by decide +kernel
private theorem r2461G159 : Budget r2461Packed 2461 r2461Den 2544 16 86 := by decide +kernel
private theorem r2461G160 : Budget r2461Packed 2461 r2461Den 2560 16 52 := by decide +kernel
private theorem r2461G161 : Budget r2461Packed 2461 r2461Den 2576 16 226 := by decide +kernel
private theorem r2461G162 : Budget r2461Packed 2461 r2461Den 2592 16 102 := by decide +kernel
private theorem r2461G163 : Budget r2461Packed 2461 r2461Den 2608 16 249 := by decide +kernel
private theorem r2461G164 : Budget r2461Packed 2461 r2461Den 2624 16 237 := by decide +kernel
private theorem r2461G165 : Budget r2461Packed 2461 r2461Den 2640 16 377 := by decide +kernel
private theorem r2461G166 : Budget r2461Packed 2461 r2461Den 2656 16 440 := by decide +kernel
private theorem r2461G167 : Budget r2461Packed 2461 r2461Den 2672 16 265 := by decide +kernel
private theorem r2461G168 : Budget r2461Packed 2461 r2461Den 2688 16 9 := by decide +kernel
private theorem r2461G169 : Budget r2461Packed 2461 r2461Den 2704 4 0 := by decide +kernel
private theorem r2461S2304N32 : Budget r2461Packed 2461 r2461Den 2304 32 2 := @join r2461Packed 2461 r2461Den 2304 16 16 1 1 r2461G144 r2461G145
private theorem r2461S2336N32 : Budget r2461Packed 2461 r2461Den 2336 32 2 := @join r2461Packed 2461 r2461Den 2336 16 16 1 1 r2461G146 r2461G147
private theorem r2461S2368N32 : Budget r2461Packed 2461 r2461Den 2368 32 137 := @join r2461Packed 2461 r2461Den 2368 16 16 3 134 r2461G148 r2461G149
private theorem r2461S2400N32 : Budget r2461Packed 2461 r2461Den 2400 32 178 := @join r2461Packed 2461 r2461Den 2400 16 16 85 93 r2461G150 r2461G151
private theorem r2461S2432N32 : Budget r2461Packed 2461 r2461Den 2432 32 106 := @join r2461Packed 2461 r2461Den 2432 16 16 70 36 r2461G152 r2461G153
private theorem r2461S2464N32 : Budget r2461Packed 2461 r2461Den 2464 32 65 := @join r2461Packed 2461 r2461Den 2464 16 16 38 27 r2461G154 r2461G155
private theorem r2461S2496N32 : Budget r2461Packed 2461 r2461Den 2496 32 107 := @join r2461Packed 2461 r2461Den 2496 16 16 38 69 r2461G156 r2461G157
private theorem r2461S2528N32 : Budget r2461Packed 2461 r2461Den 2528 32 135 := @join r2461Packed 2461 r2461Den 2528 16 16 49 86 r2461G158 r2461G159
private theorem r2461S2560N32 : Budget r2461Packed 2461 r2461Den 2560 32 278 := @join r2461Packed 2461 r2461Den 2560 16 16 52 226 r2461G160 r2461G161
private theorem r2461S2592N32 : Budget r2461Packed 2461 r2461Den 2592 32 351 := @join r2461Packed 2461 r2461Den 2592 16 16 102 249 r2461G162 r2461G163
private theorem r2461S2624N32 : Budget r2461Packed 2461 r2461Den 2624 32 614 := @join r2461Packed 2461 r2461Den 2624 16 16 237 377 r2461G164 r2461G165
private theorem r2461S2656N32 : Budget r2461Packed 2461 r2461Den 2656 32 705 := @join r2461Packed 2461 r2461Den 2656 16 16 440 265 r2461G166 r2461G167
private theorem r2461S2688N20 : Budget r2461Packed 2461 r2461Den 2688 20 9 := @join r2461Packed 2461 r2461Den 2688 16 4 9 0 r2461G168 r2461G169
private theorem r2461S2304N64 : Budget r2461Packed 2461 r2461Den 2304 64 4 := @join r2461Packed 2461 r2461Den 2304 32 32 2 2 r2461S2304N32 r2461S2336N32
private theorem r2461S2368N64 : Budget r2461Packed 2461 r2461Den 2368 64 315 := @join r2461Packed 2461 r2461Den 2368 32 32 137 178 r2461S2368N32 r2461S2400N32
private theorem r2461S2432N64 : Budget r2461Packed 2461 r2461Den 2432 64 171 := @join r2461Packed 2461 r2461Den 2432 32 32 106 65 r2461S2432N32 r2461S2464N32
private theorem r2461S2496N64 : Budget r2461Packed 2461 r2461Den 2496 64 242 := @join r2461Packed 2461 r2461Den 2496 32 32 107 135 r2461S2496N32 r2461S2528N32
private theorem r2461S2560N64 : Budget r2461Packed 2461 r2461Den 2560 64 629 := @join r2461Packed 2461 r2461Den 2560 32 32 278 351 r2461S2560N32 r2461S2592N32
private theorem r2461S2624N64 : Budget r2461Packed 2461 r2461Den 2624 64 1319 := @join r2461Packed 2461 r2461Den 2624 32 32 614 705 r2461S2624N32 r2461S2656N32
private theorem r2461S2304N128 : Budget r2461Packed 2461 r2461Den 2304 128 319 := @join r2461Packed 2461 r2461Den 2304 64 64 4 315 r2461S2304N64 r2461S2368N64
private theorem r2461S2432N128 : Budget r2461Packed 2461 r2461Den 2432 128 413 := @join r2461Packed 2461 r2461Den 2432 64 64 171 242 r2461S2432N64 r2461S2496N64
private theorem r2461S2560N128 : Budget r2461Packed 2461 r2461Den 2560 128 1948 := @join r2461Packed 2461 r2461Den 2560 64 64 629 1319 r2461S2560N64 r2461S2624N64
private theorem r2461S2304N256 : Budget r2461Packed 2461 r2461Den 2304 256 732 := @join r2461Packed 2461 r2461Den 2304 128 128 319 413 r2461S2304N128 r2461S2432N128
private theorem r2461S2560N148 : Budget r2461Packed 2461 r2461Den 2560 148 1957 := @join r2461Packed 2461 r2461Den 2560 128 20 1948 9 r2461S2560N128 r2461S2688N20
private theorem r2461S2304N404 : Budget r2461Packed 2461 r2461Den 2304 404 2689 := @join r2461Packed 2461 r2461Den 2304 256 148 732 1957 r2461S2304N256 r2461S2560N148
theorem r2461Part3 : Budget r2461Packed 2461 r2461Den 2304 404 2689 := r2461S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
