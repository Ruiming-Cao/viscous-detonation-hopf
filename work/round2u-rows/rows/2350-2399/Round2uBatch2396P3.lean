import Round2uBatch2396Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2396G144 : Budget r2396Packed 2396 r2396Den 2304 16 1 := by decide +kernel
private theorem r2396G145 : Budget r2396Packed 2396 r2396Den 2320 16 1 := by decide +kernel
private theorem r2396G146 : Budget r2396Packed 2396 r2396Den 2336 16 1 := by decide +kernel
private theorem r2396G147 : Budget r2396Packed 2396 r2396Den 2352 16 1 := by decide +kernel
private theorem r2396G148 : Budget r2396Packed 2396 r2396Den 2368 16 1 := by decide +kernel
private theorem r2396G149 : Budget r2396Packed 2396 r2396Den 2384 16 9 := by decide +kernel
private theorem r2396G150 : Budget r2396Packed 2396 r2396Den 2400 16 11 := by decide +kernel
private theorem r2396G151 : Budget r2396Packed 2396 r2396Den 2416 16 12 := by decide +kernel
private theorem r2396G152 : Budget r2396Packed 2396 r2396Den 2432 16 12 := by decide +kernel
private theorem r2396G153 : Budget r2396Packed 2396 r2396Den 2448 16 10 := by decide +kernel
private theorem r2396G154 : Budget r2396Packed 2396 r2396Den 2464 16 5 := by decide +kernel
private theorem r2396G155 : Budget r2396Packed 2396 r2396Den 2480 16 7 := by decide +kernel
private theorem r2396G156 : Budget r2396Packed 2396 r2396Den 2496 16 9 := by decide +kernel
private theorem r2396G157 : Budget r2396Packed 2396 r2396Den 2512 16 8 := by decide +kernel
private theorem r2396G158 : Budget r2396Packed 2396 r2396Den 2528 16 12 := by decide +kernel
private theorem r2396G159 : Budget r2396Packed 2396 r2396Den 2544 16 14 := by decide +kernel
private theorem r2396G160 : Budget r2396Packed 2396 r2396Den 2560 16 16 := by decide +kernel
private theorem r2396G161 : Budget r2396Packed 2396 r2396Den 2576 16 18 := by decide +kernel
private theorem r2396G162 : Budget r2396Packed 2396 r2396Den 2592 16 27 := by decide +kernel
private theorem r2396G163 : Budget r2396Packed 2396 r2396Den 2608 16 50 := by decide +kernel
private theorem r2396G164 : Budget r2396Packed 2396 r2396Den 2624 16 63 := by decide +kernel
private theorem r2396G165 : Budget r2396Packed 2396 r2396Den 2640 16 60 := by decide +kernel
private theorem r2396G166 : Budget r2396Packed 2396 r2396Den 2656 16 70 := by decide +kernel
private theorem r2396G167 : Budget r2396Packed 2396 r2396Den 2672 16 46 := by decide +kernel
private theorem r2396G168 : Budget r2396Packed 2396 r2396Den 2688 16 2 := by decide +kernel
private theorem r2396G169 : Budget r2396Packed 2396 r2396Den 2704 4 0 := by decide +kernel
private theorem r2396S2304N32 : Budget r2396Packed 2396 r2396Den 2304 32 2 := @join r2396Packed 2396 r2396Den 2304 16 16 1 1 r2396G144 r2396G145
private theorem r2396S2336N32 : Budget r2396Packed 2396 r2396Den 2336 32 2 := @join r2396Packed 2396 r2396Den 2336 16 16 1 1 r2396G146 r2396G147
private theorem r2396S2368N32 : Budget r2396Packed 2396 r2396Den 2368 32 10 := @join r2396Packed 2396 r2396Den 2368 16 16 1 9 r2396G148 r2396G149
private theorem r2396S2400N32 : Budget r2396Packed 2396 r2396Den 2400 32 23 := @join r2396Packed 2396 r2396Den 2400 16 16 11 12 r2396G150 r2396G151
private theorem r2396S2432N32 : Budget r2396Packed 2396 r2396Den 2432 32 22 := @join r2396Packed 2396 r2396Den 2432 16 16 12 10 r2396G152 r2396G153
private theorem r2396S2464N32 : Budget r2396Packed 2396 r2396Den 2464 32 12 := @join r2396Packed 2396 r2396Den 2464 16 16 5 7 r2396G154 r2396G155
private theorem r2396S2496N32 : Budget r2396Packed 2396 r2396Den 2496 32 17 := @join r2396Packed 2396 r2396Den 2496 16 16 9 8 r2396G156 r2396G157
private theorem r2396S2528N32 : Budget r2396Packed 2396 r2396Den 2528 32 26 := @join r2396Packed 2396 r2396Den 2528 16 16 12 14 r2396G158 r2396G159
private theorem r2396S2560N32 : Budget r2396Packed 2396 r2396Den 2560 32 34 := @join r2396Packed 2396 r2396Den 2560 16 16 16 18 r2396G160 r2396G161
private theorem r2396S2592N32 : Budget r2396Packed 2396 r2396Den 2592 32 77 := @join r2396Packed 2396 r2396Den 2592 16 16 27 50 r2396G162 r2396G163
private theorem r2396S2624N32 : Budget r2396Packed 2396 r2396Den 2624 32 123 := @join r2396Packed 2396 r2396Den 2624 16 16 63 60 r2396G164 r2396G165
private theorem r2396S2656N32 : Budget r2396Packed 2396 r2396Den 2656 32 116 := @join r2396Packed 2396 r2396Den 2656 16 16 70 46 r2396G166 r2396G167
private theorem r2396S2688N20 : Budget r2396Packed 2396 r2396Den 2688 20 2 := @join r2396Packed 2396 r2396Den 2688 16 4 2 0 r2396G168 r2396G169
private theorem r2396S2304N64 : Budget r2396Packed 2396 r2396Den 2304 64 4 := @join r2396Packed 2396 r2396Den 2304 32 32 2 2 r2396S2304N32 r2396S2336N32
private theorem r2396S2368N64 : Budget r2396Packed 2396 r2396Den 2368 64 33 := @join r2396Packed 2396 r2396Den 2368 32 32 10 23 r2396S2368N32 r2396S2400N32
private theorem r2396S2432N64 : Budget r2396Packed 2396 r2396Den 2432 64 34 := @join r2396Packed 2396 r2396Den 2432 32 32 22 12 r2396S2432N32 r2396S2464N32
private theorem r2396S2496N64 : Budget r2396Packed 2396 r2396Den 2496 64 43 := @join r2396Packed 2396 r2396Den 2496 32 32 17 26 r2396S2496N32 r2396S2528N32
private theorem r2396S2560N64 : Budget r2396Packed 2396 r2396Den 2560 64 111 := @join r2396Packed 2396 r2396Den 2560 32 32 34 77 r2396S2560N32 r2396S2592N32
private theorem r2396S2624N64 : Budget r2396Packed 2396 r2396Den 2624 64 239 := @join r2396Packed 2396 r2396Den 2624 32 32 123 116 r2396S2624N32 r2396S2656N32
private theorem r2396S2304N128 : Budget r2396Packed 2396 r2396Den 2304 128 37 := @join r2396Packed 2396 r2396Den 2304 64 64 4 33 r2396S2304N64 r2396S2368N64
private theorem r2396S2432N128 : Budget r2396Packed 2396 r2396Den 2432 128 77 := @join r2396Packed 2396 r2396Den 2432 64 64 34 43 r2396S2432N64 r2396S2496N64
private theorem r2396S2560N128 : Budget r2396Packed 2396 r2396Den 2560 128 350 := @join r2396Packed 2396 r2396Den 2560 64 64 111 239 r2396S2560N64 r2396S2624N64
private theorem r2396S2304N256 : Budget r2396Packed 2396 r2396Den 2304 256 114 := @join r2396Packed 2396 r2396Den 2304 128 128 37 77 r2396S2304N128 r2396S2432N128
private theorem r2396S2560N148 : Budget r2396Packed 2396 r2396Den 2560 148 352 := @join r2396Packed 2396 r2396Den 2560 128 20 350 2 r2396S2560N128 r2396S2688N20
private theorem r2396S2304N404 : Budget r2396Packed 2396 r2396Den 2304 404 466 := @join r2396Packed 2396 r2396Den 2304 256 148 114 352 r2396S2304N256 r2396S2560N148
theorem r2396Part3 : Budget r2396Packed 2396 r2396Den 2304 404 466 := r2396S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
