import Round2uBatch2579Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2579G144 : Budget r2579Packed 2579 r2579Den 2304 16 1 := by decide +kernel
private theorem r2579G145 : Budget r2579Packed 2579 r2579Den 2320 16 1 := by decide +kernel
private theorem r2579G146 : Budget r2579Packed 2579 r2579Den 2336 16 1 := by decide +kernel
private theorem r2579G147 : Budget r2579Packed 2579 r2579Den 2352 16 1 := by decide +kernel
private theorem r2579G148 : Budget r2579Packed 2579 r2579Den 2368 16 1 := by decide +kernel
private theorem r2579G149 : Budget r2579Packed 2579 r2579Den 2384 16 3 := by decide +kernel
private theorem r2579G150 : Budget r2579Packed 2579 r2579Den 2400 16 2 := by decide +kernel
private theorem r2579G151 : Budget r2579Packed 2579 r2579Den 2416 16 2 := by decide +kernel
private theorem r2579G152 : Budget r2579Packed 2579 r2579Den 2432 16 2 := by decide +kernel
private theorem r2579G153 : Budget r2579Packed 2579 r2579Den 2448 16 1 := by decide +kernel
private theorem r2579G154 : Budget r2579Packed 2579 r2579Den 2464 16 1 := by decide +kernel
private theorem r2579G155 : Budget r2579Packed 2579 r2579Den 2480 16 2 := by decide +kernel
private theorem r2579G156 : Budget r2579Packed 2579 r2579Den 2496 16 10 := by decide +kernel
private theorem r2579G157 : Budget r2579Packed 2579 r2579Den 2512 16 16 := by decide +kernel
private theorem r2579G158 : Budget r2579Packed 2579 r2579Den 2528 16 43 := by decide +kernel
private theorem r2579G159 : Budget r2579Packed 2579 r2579Den 2544 16 85 := by decide +kernel
private theorem r2579G160 : Budget r2579Packed 2579 r2579Den 2560 16 190 := by decide +kernel
private theorem r2579G161 : Budget r2579Packed 2579 r2579Den 2576 16 83 := by decide +kernel
private theorem r2579G162 : Budget r2579Packed 2579 r2579Den 2592 16 7 := by decide +kernel
private theorem r2579G163 : Budget r2579Packed 2579 r2579Den 2608 16 3 := by decide +kernel
private theorem r2579G164 : Budget r2579Packed 2579 r2579Den 2624 16 4 := by decide +kernel
private theorem r2579G165 : Budget r2579Packed 2579 r2579Den 2640 16 11 := by decide +kernel
private theorem r2579G166 : Budget r2579Packed 2579 r2579Den 2656 16 13 := by decide +kernel
private theorem r2579G167 : Budget r2579Packed 2579 r2579Den 2672 16 6 := by decide +kernel
private theorem r2579G168 : Budget r2579Packed 2579 r2579Den 2688 16 1 := by decide +kernel
private theorem r2579G169 : Budget r2579Packed 2579 r2579Den 2704 4 0 := by decide +kernel
private theorem r2579S2304N32 : Budget r2579Packed 2579 r2579Den 2304 32 2 := @join r2579Packed 2579 r2579Den 2304 16 16 1 1 r2579G144 r2579G145
private theorem r2579S2336N32 : Budget r2579Packed 2579 r2579Den 2336 32 2 := @join r2579Packed 2579 r2579Den 2336 16 16 1 1 r2579G146 r2579G147
private theorem r2579S2368N32 : Budget r2579Packed 2579 r2579Den 2368 32 4 := @join r2579Packed 2579 r2579Den 2368 16 16 1 3 r2579G148 r2579G149
private theorem r2579S2400N32 : Budget r2579Packed 2579 r2579Den 2400 32 4 := @join r2579Packed 2579 r2579Den 2400 16 16 2 2 r2579G150 r2579G151
private theorem r2579S2432N32 : Budget r2579Packed 2579 r2579Den 2432 32 3 := @join r2579Packed 2579 r2579Den 2432 16 16 2 1 r2579G152 r2579G153
private theorem r2579S2464N32 : Budget r2579Packed 2579 r2579Den 2464 32 3 := @join r2579Packed 2579 r2579Den 2464 16 16 1 2 r2579G154 r2579G155
private theorem r2579S2496N32 : Budget r2579Packed 2579 r2579Den 2496 32 26 := @join r2579Packed 2579 r2579Den 2496 16 16 10 16 r2579G156 r2579G157
private theorem r2579S2528N32 : Budget r2579Packed 2579 r2579Den 2528 32 128 := @join r2579Packed 2579 r2579Den 2528 16 16 43 85 r2579G158 r2579G159
private theorem r2579S2560N32 : Budget r2579Packed 2579 r2579Den 2560 32 273 := @join r2579Packed 2579 r2579Den 2560 16 16 190 83 r2579G160 r2579G161
private theorem r2579S2592N32 : Budget r2579Packed 2579 r2579Den 2592 32 10 := @join r2579Packed 2579 r2579Den 2592 16 16 7 3 r2579G162 r2579G163
private theorem r2579S2624N32 : Budget r2579Packed 2579 r2579Den 2624 32 15 := @join r2579Packed 2579 r2579Den 2624 16 16 4 11 r2579G164 r2579G165
private theorem r2579S2656N32 : Budget r2579Packed 2579 r2579Den 2656 32 19 := @join r2579Packed 2579 r2579Den 2656 16 16 13 6 r2579G166 r2579G167
private theorem r2579S2688N20 : Budget r2579Packed 2579 r2579Den 2688 20 1 := @join r2579Packed 2579 r2579Den 2688 16 4 1 0 r2579G168 r2579G169
private theorem r2579S2304N64 : Budget r2579Packed 2579 r2579Den 2304 64 4 := @join r2579Packed 2579 r2579Den 2304 32 32 2 2 r2579S2304N32 r2579S2336N32
private theorem r2579S2368N64 : Budget r2579Packed 2579 r2579Den 2368 64 8 := @join r2579Packed 2579 r2579Den 2368 32 32 4 4 r2579S2368N32 r2579S2400N32
private theorem r2579S2432N64 : Budget r2579Packed 2579 r2579Den 2432 64 6 := @join r2579Packed 2579 r2579Den 2432 32 32 3 3 r2579S2432N32 r2579S2464N32
private theorem r2579S2496N64 : Budget r2579Packed 2579 r2579Den 2496 64 154 := @join r2579Packed 2579 r2579Den 2496 32 32 26 128 r2579S2496N32 r2579S2528N32
private theorem r2579S2560N64 : Budget r2579Packed 2579 r2579Den 2560 64 283 := @join r2579Packed 2579 r2579Den 2560 32 32 273 10 r2579S2560N32 r2579S2592N32
private theorem r2579S2624N64 : Budget r2579Packed 2579 r2579Den 2624 64 34 := @join r2579Packed 2579 r2579Den 2624 32 32 15 19 r2579S2624N32 r2579S2656N32
private theorem r2579S2304N128 : Budget r2579Packed 2579 r2579Den 2304 128 12 := @join r2579Packed 2579 r2579Den 2304 64 64 4 8 r2579S2304N64 r2579S2368N64
private theorem r2579S2432N128 : Budget r2579Packed 2579 r2579Den 2432 128 160 := @join r2579Packed 2579 r2579Den 2432 64 64 6 154 r2579S2432N64 r2579S2496N64
private theorem r2579S2560N128 : Budget r2579Packed 2579 r2579Den 2560 128 317 := @join r2579Packed 2579 r2579Den 2560 64 64 283 34 r2579S2560N64 r2579S2624N64
private theorem r2579S2304N256 : Budget r2579Packed 2579 r2579Den 2304 256 172 := @join r2579Packed 2579 r2579Den 2304 128 128 12 160 r2579S2304N128 r2579S2432N128
private theorem r2579S2560N148 : Budget r2579Packed 2579 r2579Den 2560 148 318 := @join r2579Packed 2579 r2579Den 2560 128 20 317 1 r2579S2560N128 r2579S2688N20
private theorem r2579S2304N404 : Budget r2579Packed 2579 r2579Den 2304 404 490 := @join r2579Packed 2579 r2579Den 2304 256 148 172 318 r2579S2304N256 r2579S2560N148
theorem r2579Part3 : Budget r2579Packed 2579 r2579Den 2304 404 490 := r2579S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
