import Round2uBatch2269Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2269G144 : Budget r2269Packed 2269 r2269Den 2304 16 8 := by decide +kernel
private theorem r2269G145 : Budget r2269Packed 2269 r2269Den 2320 16 6 := by decide +kernel
private theorem r2269G146 : Budget r2269Packed 2269 r2269Den 2336 16 5 := by decide +kernel
private theorem r2269G147 : Budget r2269Packed 2269 r2269Den 2352 16 5 := by decide +kernel
private theorem r2269G148 : Budget r2269Packed 2269 r2269Den 2368 16 2 := by decide +kernel
private theorem r2269G149 : Budget r2269Packed 2269 r2269Den 2384 16 1 := by decide +kernel
private theorem r2269G150 : Budget r2269Packed 2269 r2269Den 2400 16 2 := by decide +kernel
private theorem r2269G151 : Budget r2269Packed 2269 r2269Den 2416 16 1 := by decide +kernel
private theorem r2269G152 : Budget r2269Packed 2269 r2269Den 2432 16 1 := by decide +kernel
private theorem r2269G153 : Budget r2269Packed 2269 r2269Den 2448 16 1 := by decide +kernel
private theorem r2269G154 : Budget r2269Packed 2269 r2269Den 2464 16 1 := by decide +kernel
private theorem r2269G155 : Budget r2269Packed 2269 r2269Den 2480 16 1 := by decide +kernel
private theorem r2269G156 : Budget r2269Packed 2269 r2269Den 2496 16 1 := by decide +kernel
private theorem r2269G157 : Budget r2269Packed 2269 r2269Den 2512 16 1 := by decide +kernel
private theorem r2269G158 : Budget r2269Packed 2269 r2269Den 2528 16 1 := by decide +kernel
private theorem r2269G159 : Budget r2269Packed 2269 r2269Den 2544 16 2 := by decide +kernel
private theorem r2269G160 : Budget r2269Packed 2269 r2269Den 2560 16 2 := by decide +kernel
private theorem r2269G161 : Budget r2269Packed 2269 r2269Den 2576 16 3 := by decide +kernel
private theorem r2269G162 : Budget r2269Packed 2269 r2269Den 2592 16 2 := by decide +kernel
private theorem r2269G163 : Budget r2269Packed 2269 r2269Den 2608 16 3 := by decide +kernel
private theorem r2269G164 : Budget r2269Packed 2269 r2269Den 2624 16 3 := by decide +kernel
private theorem r2269G165 : Budget r2269Packed 2269 r2269Den 2640 16 5 := by decide +kernel
private theorem r2269G166 : Budget r2269Packed 2269 r2269Den 2656 16 6 := by decide +kernel
private theorem r2269G167 : Budget r2269Packed 2269 r2269Den 2672 16 8 := by decide +kernel
private theorem r2269G168 : Budget r2269Packed 2269 r2269Den 2688 16 1 := by decide +kernel
private theorem r2269G169 : Budget r2269Packed 2269 r2269Den 2704 4 0 := by decide +kernel
private theorem r2269S2304N32 : Budget r2269Packed 2269 r2269Den 2304 32 14 := @join r2269Packed 2269 r2269Den 2304 16 16 8 6 r2269G144 r2269G145
private theorem r2269S2336N32 : Budget r2269Packed 2269 r2269Den 2336 32 10 := @join r2269Packed 2269 r2269Den 2336 16 16 5 5 r2269G146 r2269G147
private theorem r2269S2368N32 : Budget r2269Packed 2269 r2269Den 2368 32 3 := @join r2269Packed 2269 r2269Den 2368 16 16 2 1 r2269G148 r2269G149
private theorem r2269S2400N32 : Budget r2269Packed 2269 r2269Den 2400 32 3 := @join r2269Packed 2269 r2269Den 2400 16 16 2 1 r2269G150 r2269G151
private theorem r2269S2432N32 : Budget r2269Packed 2269 r2269Den 2432 32 2 := @join r2269Packed 2269 r2269Den 2432 16 16 1 1 r2269G152 r2269G153
private theorem r2269S2464N32 : Budget r2269Packed 2269 r2269Den 2464 32 2 := @join r2269Packed 2269 r2269Den 2464 16 16 1 1 r2269G154 r2269G155
private theorem r2269S2496N32 : Budget r2269Packed 2269 r2269Den 2496 32 2 := @join r2269Packed 2269 r2269Den 2496 16 16 1 1 r2269G156 r2269G157
private theorem r2269S2528N32 : Budget r2269Packed 2269 r2269Den 2528 32 3 := @join r2269Packed 2269 r2269Den 2528 16 16 1 2 r2269G158 r2269G159
private theorem r2269S2560N32 : Budget r2269Packed 2269 r2269Den 2560 32 5 := @join r2269Packed 2269 r2269Den 2560 16 16 2 3 r2269G160 r2269G161
private theorem r2269S2592N32 : Budget r2269Packed 2269 r2269Den 2592 32 5 := @join r2269Packed 2269 r2269Den 2592 16 16 2 3 r2269G162 r2269G163
private theorem r2269S2624N32 : Budget r2269Packed 2269 r2269Den 2624 32 8 := @join r2269Packed 2269 r2269Den 2624 16 16 3 5 r2269G164 r2269G165
private theorem r2269S2656N32 : Budget r2269Packed 2269 r2269Den 2656 32 14 := @join r2269Packed 2269 r2269Den 2656 16 16 6 8 r2269G166 r2269G167
private theorem r2269S2688N20 : Budget r2269Packed 2269 r2269Den 2688 20 1 := @join r2269Packed 2269 r2269Den 2688 16 4 1 0 r2269G168 r2269G169
private theorem r2269S2304N64 : Budget r2269Packed 2269 r2269Den 2304 64 24 := @join r2269Packed 2269 r2269Den 2304 32 32 14 10 r2269S2304N32 r2269S2336N32
private theorem r2269S2368N64 : Budget r2269Packed 2269 r2269Den 2368 64 6 := @join r2269Packed 2269 r2269Den 2368 32 32 3 3 r2269S2368N32 r2269S2400N32
private theorem r2269S2432N64 : Budget r2269Packed 2269 r2269Den 2432 64 4 := @join r2269Packed 2269 r2269Den 2432 32 32 2 2 r2269S2432N32 r2269S2464N32
private theorem r2269S2496N64 : Budget r2269Packed 2269 r2269Den 2496 64 5 := @join r2269Packed 2269 r2269Den 2496 32 32 2 3 r2269S2496N32 r2269S2528N32
private theorem r2269S2560N64 : Budget r2269Packed 2269 r2269Den 2560 64 10 := @join r2269Packed 2269 r2269Den 2560 32 32 5 5 r2269S2560N32 r2269S2592N32
private theorem r2269S2624N64 : Budget r2269Packed 2269 r2269Den 2624 64 22 := @join r2269Packed 2269 r2269Den 2624 32 32 8 14 r2269S2624N32 r2269S2656N32
private theorem r2269S2304N128 : Budget r2269Packed 2269 r2269Den 2304 128 30 := @join r2269Packed 2269 r2269Den 2304 64 64 24 6 r2269S2304N64 r2269S2368N64
private theorem r2269S2432N128 : Budget r2269Packed 2269 r2269Den 2432 128 9 := @join r2269Packed 2269 r2269Den 2432 64 64 4 5 r2269S2432N64 r2269S2496N64
private theorem r2269S2560N128 : Budget r2269Packed 2269 r2269Den 2560 128 32 := @join r2269Packed 2269 r2269Den 2560 64 64 10 22 r2269S2560N64 r2269S2624N64
private theorem r2269S2304N256 : Budget r2269Packed 2269 r2269Den 2304 256 39 := @join r2269Packed 2269 r2269Den 2304 128 128 30 9 r2269S2304N128 r2269S2432N128
private theorem r2269S2560N148 : Budget r2269Packed 2269 r2269Den 2560 148 33 := @join r2269Packed 2269 r2269Den 2560 128 20 32 1 r2269S2560N128 r2269S2688N20
private theorem r2269S2304N404 : Budget r2269Packed 2269 r2269Den 2304 404 72 := @join r2269Packed 2269 r2269Den 2304 256 148 39 33 r2269S2304N256 r2269S2560N148
theorem r2269Part3 : Budget r2269Packed 2269 r2269Den 2304 404 72 := r2269S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
