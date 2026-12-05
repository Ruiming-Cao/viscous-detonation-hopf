import Round2uBatch2314Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2314G144 : Budget r2314Packed 2314 r2314Den 2304 16 53 := by decide +kernel
private theorem r2314G145 : Budget r2314Packed 2314 r2314Den 2320 16 39 := by decide +kernel
private theorem r2314G146 : Budget r2314Packed 2314 r2314Den 2336 16 19 := by decide +kernel
private theorem r2314G147 : Budget r2314Packed 2314 r2314Den 2352 16 17 := by decide +kernel
private theorem r2314G148 : Budget r2314Packed 2314 r2314Den 2368 16 13 := by decide +kernel
private theorem r2314G149 : Budget r2314Packed 2314 r2314Den 2384 16 8 := by decide +kernel
private theorem r2314G150 : Budget r2314Packed 2314 r2314Den 2400 16 7 := by decide +kernel
private theorem r2314G151 : Budget r2314Packed 2314 r2314Den 2416 16 4 := by decide +kernel
private theorem r2314G152 : Budget r2314Packed 2314 r2314Den 2432 16 7 := by decide +kernel
private theorem r2314G153 : Budget r2314Packed 2314 r2314Den 2448 16 4 := by decide +kernel
private theorem r2314G154 : Budget r2314Packed 2314 r2314Den 2464 16 2 := by decide +kernel
private theorem r2314G155 : Budget r2314Packed 2314 r2314Den 2480 16 3 := by decide +kernel
private theorem r2314G156 : Budget r2314Packed 2314 r2314Den 2496 16 5 := by decide +kernel
private theorem r2314G157 : Budget r2314Packed 2314 r2314Den 2512 16 4 := by decide +kernel
private theorem r2314G158 : Budget r2314Packed 2314 r2314Den 2528 16 4 := by decide +kernel
private theorem r2314G159 : Budget r2314Packed 2314 r2314Den 2544 16 7 := by decide +kernel
private theorem r2314G160 : Budget r2314Packed 2314 r2314Den 2560 16 9 := by decide +kernel
private theorem r2314G161 : Budget r2314Packed 2314 r2314Den 2576 16 10 := by decide +kernel
private theorem r2314G162 : Budget r2314Packed 2314 r2314Den 2592 16 9 := by decide +kernel
private theorem r2314G163 : Budget r2314Packed 2314 r2314Den 2608 16 19 := by decide +kernel
private theorem r2314G164 : Budget r2314Packed 2314 r2314Den 2624 16 28 := by decide +kernel
private theorem r2314G165 : Budget r2314Packed 2314 r2314Den 2640 16 27 := by decide +kernel
private theorem r2314G166 : Budget r2314Packed 2314 r2314Den 2656 16 17 := by decide +kernel
private theorem r2314G167 : Budget r2314Packed 2314 r2314Den 2672 16 26 := by decide +kernel
private theorem r2314G168 : Budget r2314Packed 2314 r2314Den 2688 16 1 := by decide +kernel
private theorem r2314G169 : Budget r2314Packed 2314 r2314Den 2704 4 0 := by decide +kernel
private theorem r2314S2304N32 : Budget r2314Packed 2314 r2314Den 2304 32 92 := @join r2314Packed 2314 r2314Den 2304 16 16 53 39 r2314G144 r2314G145
private theorem r2314S2336N32 : Budget r2314Packed 2314 r2314Den 2336 32 36 := @join r2314Packed 2314 r2314Den 2336 16 16 19 17 r2314G146 r2314G147
private theorem r2314S2368N32 : Budget r2314Packed 2314 r2314Den 2368 32 21 := @join r2314Packed 2314 r2314Den 2368 16 16 13 8 r2314G148 r2314G149
private theorem r2314S2400N32 : Budget r2314Packed 2314 r2314Den 2400 32 11 := @join r2314Packed 2314 r2314Den 2400 16 16 7 4 r2314G150 r2314G151
private theorem r2314S2432N32 : Budget r2314Packed 2314 r2314Den 2432 32 11 := @join r2314Packed 2314 r2314Den 2432 16 16 7 4 r2314G152 r2314G153
private theorem r2314S2464N32 : Budget r2314Packed 2314 r2314Den 2464 32 5 := @join r2314Packed 2314 r2314Den 2464 16 16 2 3 r2314G154 r2314G155
private theorem r2314S2496N32 : Budget r2314Packed 2314 r2314Den 2496 32 9 := @join r2314Packed 2314 r2314Den 2496 16 16 5 4 r2314G156 r2314G157
private theorem r2314S2528N32 : Budget r2314Packed 2314 r2314Den 2528 32 11 := @join r2314Packed 2314 r2314Den 2528 16 16 4 7 r2314G158 r2314G159
private theorem r2314S2560N32 : Budget r2314Packed 2314 r2314Den 2560 32 19 := @join r2314Packed 2314 r2314Den 2560 16 16 9 10 r2314G160 r2314G161
private theorem r2314S2592N32 : Budget r2314Packed 2314 r2314Den 2592 32 28 := @join r2314Packed 2314 r2314Den 2592 16 16 9 19 r2314G162 r2314G163
private theorem r2314S2624N32 : Budget r2314Packed 2314 r2314Den 2624 32 55 := @join r2314Packed 2314 r2314Den 2624 16 16 28 27 r2314G164 r2314G165
private theorem r2314S2656N32 : Budget r2314Packed 2314 r2314Den 2656 32 43 := @join r2314Packed 2314 r2314Den 2656 16 16 17 26 r2314G166 r2314G167
private theorem r2314S2688N20 : Budget r2314Packed 2314 r2314Den 2688 20 1 := @join r2314Packed 2314 r2314Den 2688 16 4 1 0 r2314G168 r2314G169
private theorem r2314S2304N64 : Budget r2314Packed 2314 r2314Den 2304 64 128 := @join r2314Packed 2314 r2314Den 2304 32 32 92 36 r2314S2304N32 r2314S2336N32
private theorem r2314S2368N64 : Budget r2314Packed 2314 r2314Den 2368 64 32 := @join r2314Packed 2314 r2314Den 2368 32 32 21 11 r2314S2368N32 r2314S2400N32
private theorem r2314S2432N64 : Budget r2314Packed 2314 r2314Den 2432 64 16 := @join r2314Packed 2314 r2314Den 2432 32 32 11 5 r2314S2432N32 r2314S2464N32
private theorem r2314S2496N64 : Budget r2314Packed 2314 r2314Den 2496 64 20 := @join r2314Packed 2314 r2314Den 2496 32 32 9 11 r2314S2496N32 r2314S2528N32
private theorem r2314S2560N64 : Budget r2314Packed 2314 r2314Den 2560 64 47 := @join r2314Packed 2314 r2314Den 2560 32 32 19 28 r2314S2560N32 r2314S2592N32
private theorem r2314S2624N64 : Budget r2314Packed 2314 r2314Den 2624 64 98 := @join r2314Packed 2314 r2314Den 2624 32 32 55 43 r2314S2624N32 r2314S2656N32
private theorem r2314S2304N128 : Budget r2314Packed 2314 r2314Den 2304 128 160 := @join r2314Packed 2314 r2314Den 2304 64 64 128 32 r2314S2304N64 r2314S2368N64
private theorem r2314S2432N128 : Budget r2314Packed 2314 r2314Den 2432 128 36 := @join r2314Packed 2314 r2314Den 2432 64 64 16 20 r2314S2432N64 r2314S2496N64
private theorem r2314S2560N128 : Budget r2314Packed 2314 r2314Den 2560 128 145 := @join r2314Packed 2314 r2314Den 2560 64 64 47 98 r2314S2560N64 r2314S2624N64
private theorem r2314S2304N256 : Budget r2314Packed 2314 r2314Den 2304 256 196 := @join r2314Packed 2314 r2314Den 2304 128 128 160 36 r2314S2304N128 r2314S2432N128
private theorem r2314S2560N148 : Budget r2314Packed 2314 r2314Den 2560 148 146 := @join r2314Packed 2314 r2314Den 2560 128 20 145 1 r2314S2560N128 r2314S2688N20
private theorem r2314S2304N404 : Budget r2314Packed 2314 r2314Den 2304 404 342 := @join r2314Packed 2314 r2314Den 2304 256 148 196 146 r2314S2304N256 r2314S2560N148
theorem r2314Part3 : Budget r2314Packed 2314 r2314Den 2304 404 342 := r2314S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
