import Round2uBatch2368Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2368G144 : Budget r2368Packed 2368 r2368Den 2304 16 1 := by decide +kernel
private theorem r2368G145 : Budget r2368Packed 2368 r2368Den 2320 16 1 := by decide +kernel
private theorem r2368G146 : Budget r2368Packed 2368 r2368Den 2336 16 1 := by decide +kernel
private theorem r2368G147 : Budget r2368Packed 2368 r2368Den 2352 16 5 := by decide +kernel
private theorem r2368G148 : Budget r2368Packed 2368 r2368Den 2368 16 17 := by decide +kernel
private theorem r2368G149 : Budget r2368Packed 2368 r2368Den 2384 16 8 := by decide +kernel
private theorem r2368G150 : Budget r2368Packed 2368 r2368Den 2400 16 6 := by decide +kernel
private theorem r2368G151 : Budget r2368Packed 2368 r2368Den 2416 16 4 := by decide +kernel
private theorem r2368G152 : Budget r2368Packed 2368 r2368Den 2432 16 3 := by decide +kernel
private theorem r2368G153 : Budget r2368Packed 2368 r2368Den 2448 16 4 := by decide +kernel
private theorem r2368G154 : Budget r2368Packed 2368 r2368Den 2464 16 2 := by decide +kernel
private theorem r2368G155 : Budget r2368Packed 2368 r2368Den 2480 16 4 := by decide +kernel
private theorem r2368G156 : Budget r2368Packed 2368 r2368Den 2496 16 6 := by decide +kernel
private theorem r2368G157 : Budget r2368Packed 2368 r2368Den 2512 16 6 := by decide +kernel
private theorem r2368G158 : Budget r2368Packed 2368 r2368Den 2528 16 4 := by decide +kernel
private theorem r2368G159 : Budget r2368Packed 2368 r2368Den 2544 16 8 := by decide +kernel
private theorem r2368G160 : Budget r2368Packed 2368 r2368Den 2560 16 6 := by decide +kernel
private theorem r2368G161 : Budget r2368Packed 2368 r2368Den 2576 16 10 := by decide +kernel
private theorem r2368G162 : Budget r2368Packed 2368 r2368Den 2592 16 13 := by decide +kernel
private theorem r2368G163 : Budget r2368Packed 2368 r2368Den 2608 16 13 := by decide +kernel
private theorem r2368G164 : Budget r2368Packed 2368 r2368Den 2624 16 20 := by decide +kernel
private theorem r2368G165 : Budget r2368Packed 2368 r2368Den 2640 16 45 := by decide +kernel
private theorem r2368G166 : Budget r2368Packed 2368 r2368Den 2656 16 15 := by decide +kernel
private theorem r2368G167 : Budget r2368Packed 2368 r2368Den 2672 16 27 := by decide +kernel
private theorem r2368G168 : Budget r2368Packed 2368 r2368Den 2688 16 1 := by decide +kernel
private theorem r2368G169 : Budget r2368Packed 2368 r2368Den 2704 4 0 := by decide +kernel
private theorem r2368S2304N32 : Budget r2368Packed 2368 r2368Den 2304 32 2 := @join r2368Packed 2368 r2368Den 2304 16 16 1 1 r2368G144 r2368G145
private theorem r2368S2336N32 : Budget r2368Packed 2368 r2368Den 2336 32 6 := @join r2368Packed 2368 r2368Den 2336 16 16 1 5 r2368G146 r2368G147
private theorem r2368S2368N32 : Budget r2368Packed 2368 r2368Den 2368 32 25 := @join r2368Packed 2368 r2368Den 2368 16 16 17 8 r2368G148 r2368G149
private theorem r2368S2400N32 : Budget r2368Packed 2368 r2368Den 2400 32 10 := @join r2368Packed 2368 r2368Den 2400 16 16 6 4 r2368G150 r2368G151
private theorem r2368S2432N32 : Budget r2368Packed 2368 r2368Den 2432 32 7 := @join r2368Packed 2368 r2368Den 2432 16 16 3 4 r2368G152 r2368G153
private theorem r2368S2464N32 : Budget r2368Packed 2368 r2368Den 2464 32 6 := @join r2368Packed 2368 r2368Den 2464 16 16 2 4 r2368G154 r2368G155
private theorem r2368S2496N32 : Budget r2368Packed 2368 r2368Den 2496 32 12 := @join r2368Packed 2368 r2368Den 2496 16 16 6 6 r2368G156 r2368G157
private theorem r2368S2528N32 : Budget r2368Packed 2368 r2368Den 2528 32 12 := @join r2368Packed 2368 r2368Den 2528 16 16 4 8 r2368G158 r2368G159
private theorem r2368S2560N32 : Budget r2368Packed 2368 r2368Den 2560 32 16 := @join r2368Packed 2368 r2368Den 2560 16 16 6 10 r2368G160 r2368G161
private theorem r2368S2592N32 : Budget r2368Packed 2368 r2368Den 2592 32 26 := @join r2368Packed 2368 r2368Den 2592 16 16 13 13 r2368G162 r2368G163
private theorem r2368S2624N32 : Budget r2368Packed 2368 r2368Den 2624 32 65 := @join r2368Packed 2368 r2368Den 2624 16 16 20 45 r2368G164 r2368G165
private theorem r2368S2656N32 : Budget r2368Packed 2368 r2368Den 2656 32 42 := @join r2368Packed 2368 r2368Den 2656 16 16 15 27 r2368G166 r2368G167
private theorem r2368S2688N20 : Budget r2368Packed 2368 r2368Den 2688 20 1 := @join r2368Packed 2368 r2368Den 2688 16 4 1 0 r2368G168 r2368G169
private theorem r2368S2304N64 : Budget r2368Packed 2368 r2368Den 2304 64 8 := @join r2368Packed 2368 r2368Den 2304 32 32 2 6 r2368S2304N32 r2368S2336N32
private theorem r2368S2368N64 : Budget r2368Packed 2368 r2368Den 2368 64 35 := @join r2368Packed 2368 r2368Den 2368 32 32 25 10 r2368S2368N32 r2368S2400N32
private theorem r2368S2432N64 : Budget r2368Packed 2368 r2368Den 2432 64 13 := @join r2368Packed 2368 r2368Den 2432 32 32 7 6 r2368S2432N32 r2368S2464N32
private theorem r2368S2496N64 : Budget r2368Packed 2368 r2368Den 2496 64 24 := @join r2368Packed 2368 r2368Den 2496 32 32 12 12 r2368S2496N32 r2368S2528N32
private theorem r2368S2560N64 : Budget r2368Packed 2368 r2368Den 2560 64 42 := @join r2368Packed 2368 r2368Den 2560 32 32 16 26 r2368S2560N32 r2368S2592N32
private theorem r2368S2624N64 : Budget r2368Packed 2368 r2368Den 2624 64 107 := @join r2368Packed 2368 r2368Den 2624 32 32 65 42 r2368S2624N32 r2368S2656N32
private theorem r2368S2304N128 : Budget r2368Packed 2368 r2368Den 2304 128 43 := @join r2368Packed 2368 r2368Den 2304 64 64 8 35 r2368S2304N64 r2368S2368N64
private theorem r2368S2432N128 : Budget r2368Packed 2368 r2368Den 2432 128 37 := @join r2368Packed 2368 r2368Den 2432 64 64 13 24 r2368S2432N64 r2368S2496N64
private theorem r2368S2560N128 : Budget r2368Packed 2368 r2368Den 2560 128 149 := @join r2368Packed 2368 r2368Den 2560 64 64 42 107 r2368S2560N64 r2368S2624N64
private theorem r2368S2304N256 : Budget r2368Packed 2368 r2368Den 2304 256 80 := @join r2368Packed 2368 r2368Den 2304 128 128 43 37 r2368S2304N128 r2368S2432N128
private theorem r2368S2560N148 : Budget r2368Packed 2368 r2368Den 2560 148 150 := @join r2368Packed 2368 r2368Den 2560 128 20 149 1 r2368S2560N128 r2368S2688N20
private theorem r2368S2304N404 : Budget r2368Packed 2368 r2368Den 2304 404 230 := @join r2368Packed 2368 r2368Den 2304 256 148 80 150 r2368S2304N256 r2368S2560N148
theorem r2368Part3 : Budget r2368Packed 2368 r2368Den 2304 404 230 := r2368S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
