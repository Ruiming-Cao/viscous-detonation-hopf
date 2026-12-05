import Round2uBatch2178Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2178G144 : Budget r2178Packed 2178 r2178Den 2304 16 2 := by decide +kernel
private theorem r2178G145 : Budget r2178Packed 2178 r2178Den 2320 16 2 := by decide +kernel
private theorem r2178G146 : Budget r2178Packed 2178 r2178Den 2336 16 1 := by decide +kernel
private theorem r2178G147 : Budget r2178Packed 2178 r2178Den 2352 16 1 := by decide +kernel
private theorem r2178G148 : Budget r2178Packed 2178 r2178Den 2368 16 1 := by decide +kernel
private theorem r2178G149 : Budget r2178Packed 2178 r2178Den 2384 16 1 := by decide +kernel
private theorem r2178G150 : Budget r2178Packed 2178 r2178Den 2400 16 1 := by decide +kernel
private theorem r2178G151 : Budget r2178Packed 2178 r2178Den 2416 16 1 := by decide +kernel
private theorem r2178G152 : Budget r2178Packed 2178 r2178Den 2432 16 1 := by decide +kernel
private theorem r2178G153 : Budget r2178Packed 2178 r2178Den 2448 16 1 := by decide +kernel
private theorem r2178G154 : Budget r2178Packed 2178 r2178Den 2464 16 1 := by decide +kernel
private theorem r2178G155 : Budget r2178Packed 2178 r2178Den 2480 16 1 := by decide +kernel
private theorem r2178G156 : Budget r2178Packed 2178 r2178Den 2496 16 1 := by decide +kernel
private theorem r2178G157 : Budget r2178Packed 2178 r2178Den 2512 16 1 := by decide +kernel
private theorem r2178G158 : Budget r2178Packed 2178 r2178Den 2528 16 1 := by decide +kernel
private theorem r2178G159 : Budget r2178Packed 2178 r2178Den 2544 16 1 := by decide +kernel
private theorem r2178G160 : Budget r2178Packed 2178 r2178Den 2560 16 1 := by decide +kernel
private theorem r2178G161 : Budget r2178Packed 2178 r2178Den 2576 16 1 := by decide +kernel
private theorem r2178G162 : Budget r2178Packed 2178 r2178Den 2592 16 1 := by decide +kernel
private theorem r2178G163 : Budget r2178Packed 2178 r2178Den 2608 16 1 := by decide +kernel
private theorem r2178G164 : Budget r2178Packed 2178 r2178Den 2624 16 1 := by decide +kernel
private theorem r2178G165 : Budget r2178Packed 2178 r2178Den 2640 16 1 := by decide +kernel
private theorem r2178G166 : Budget r2178Packed 2178 r2178Den 2656 16 1 := by decide +kernel
private theorem r2178G167 : Budget r2178Packed 2178 r2178Den 2672 16 1 := by decide +kernel
private theorem r2178G168 : Budget r2178Packed 2178 r2178Den 2688 16 1 := by decide +kernel
private theorem r2178G169 : Budget r2178Packed 2178 r2178Den 2704 4 0 := by decide +kernel
private theorem r2178S2304N32 : Budget r2178Packed 2178 r2178Den 2304 32 4 := @join r2178Packed 2178 r2178Den 2304 16 16 2 2 r2178G144 r2178G145
private theorem r2178S2336N32 : Budget r2178Packed 2178 r2178Den 2336 32 2 := @join r2178Packed 2178 r2178Den 2336 16 16 1 1 r2178G146 r2178G147
private theorem r2178S2368N32 : Budget r2178Packed 2178 r2178Den 2368 32 2 := @join r2178Packed 2178 r2178Den 2368 16 16 1 1 r2178G148 r2178G149
private theorem r2178S2400N32 : Budget r2178Packed 2178 r2178Den 2400 32 2 := @join r2178Packed 2178 r2178Den 2400 16 16 1 1 r2178G150 r2178G151
private theorem r2178S2432N32 : Budget r2178Packed 2178 r2178Den 2432 32 2 := @join r2178Packed 2178 r2178Den 2432 16 16 1 1 r2178G152 r2178G153
private theorem r2178S2464N32 : Budget r2178Packed 2178 r2178Den 2464 32 2 := @join r2178Packed 2178 r2178Den 2464 16 16 1 1 r2178G154 r2178G155
private theorem r2178S2496N32 : Budget r2178Packed 2178 r2178Den 2496 32 2 := @join r2178Packed 2178 r2178Den 2496 16 16 1 1 r2178G156 r2178G157
private theorem r2178S2528N32 : Budget r2178Packed 2178 r2178Den 2528 32 2 := @join r2178Packed 2178 r2178Den 2528 16 16 1 1 r2178G158 r2178G159
private theorem r2178S2560N32 : Budget r2178Packed 2178 r2178Den 2560 32 2 := @join r2178Packed 2178 r2178Den 2560 16 16 1 1 r2178G160 r2178G161
private theorem r2178S2592N32 : Budget r2178Packed 2178 r2178Den 2592 32 2 := @join r2178Packed 2178 r2178Den 2592 16 16 1 1 r2178G162 r2178G163
private theorem r2178S2624N32 : Budget r2178Packed 2178 r2178Den 2624 32 2 := @join r2178Packed 2178 r2178Den 2624 16 16 1 1 r2178G164 r2178G165
private theorem r2178S2656N32 : Budget r2178Packed 2178 r2178Den 2656 32 2 := @join r2178Packed 2178 r2178Den 2656 16 16 1 1 r2178G166 r2178G167
private theorem r2178S2688N20 : Budget r2178Packed 2178 r2178Den 2688 20 1 := @join r2178Packed 2178 r2178Den 2688 16 4 1 0 r2178G168 r2178G169
private theorem r2178S2304N64 : Budget r2178Packed 2178 r2178Den 2304 64 6 := @join r2178Packed 2178 r2178Den 2304 32 32 4 2 r2178S2304N32 r2178S2336N32
private theorem r2178S2368N64 : Budget r2178Packed 2178 r2178Den 2368 64 4 := @join r2178Packed 2178 r2178Den 2368 32 32 2 2 r2178S2368N32 r2178S2400N32
private theorem r2178S2432N64 : Budget r2178Packed 2178 r2178Den 2432 64 4 := @join r2178Packed 2178 r2178Den 2432 32 32 2 2 r2178S2432N32 r2178S2464N32
private theorem r2178S2496N64 : Budget r2178Packed 2178 r2178Den 2496 64 4 := @join r2178Packed 2178 r2178Den 2496 32 32 2 2 r2178S2496N32 r2178S2528N32
private theorem r2178S2560N64 : Budget r2178Packed 2178 r2178Den 2560 64 4 := @join r2178Packed 2178 r2178Den 2560 32 32 2 2 r2178S2560N32 r2178S2592N32
private theorem r2178S2624N64 : Budget r2178Packed 2178 r2178Den 2624 64 4 := @join r2178Packed 2178 r2178Den 2624 32 32 2 2 r2178S2624N32 r2178S2656N32
private theorem r2178S2304N128 : Budget r2178Packed 2178 r2178Den 2304 128 10 := @join r2178Packed 2178 r2178Den 2304 64 64 6 4 r2178S2304N64 r2178S2368N64
private theorem r2178S2432N128 : Budget r2178Packed 2178 r2178Den 2432 128 8 := @join r2178Packed 2178 r2178Den 2432 64 64 4 4 r2178S2432N64 r2178S2496N64
private theorem r2178S2560N128 : Budget r2178Packed 2178 r2178Den 2560 128 8 := @join r2178Packed 2178 r2178Den 2560 64 64 4 4 r2178S2560N64 r2178S2624N64
private theorem r2178S2304N256 : Budget r2178Packed 2178 r2178Den 2304 256 18 := @join r2178Packed 2178 r2178Den 2304 128 128 10 8 r2178S2304N128 r2178S2432N128
private theorem r2178S2560N148 : Budget r2178Packed 2178 r2178Den 2560 148 9 := @join r2178Packed 2178 r2178Den 2560 128 20 8 1 r2178S2560N128 r2178S2688N20
private theorem r2178S2304N404 : Budget r2178Packed 2178 r2178Den 2304 404 27 := @join r2178Packed 2178 r2178Den 2304 256 148 18 9 r2178S2304N256 r2178S2560N148
theorem r2178Part3 : Budget r2178Packed 2178 r2178Den 2304 404 27 := r2178S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
