import Round2uBatch2668Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2668G144 : Budget r2668Packed 2668 r2668Den 2304 16 1 := by decide +kernel
private theorem r2668G145 : Budget r2668Packed 2668 r2668Den 2320 16 1 := by decide +kernel
private theorem r2668G146 : Budget r2668Packed 2668 r2668Den 2336 16 1 := by decide +kernel
private theorem r2668G147 : Budget r2668Packed 2668 r2668Den 2352 16 1 := by decide +kernel
private theorem r2668G148 : Budget r2668Packed 2668 r2668Den 2368 16 1 := by decide +kernel
private theorem r2668G149 : Budget r2668Packed 2668 r2668Den 2384 16 9 := by decide +kernel
private theorem r2668G150 : Budget r2668Packed 2668 r2668Den 2400 16 10 := by decide +kernel
private theorem r2668G151 : Budget r2668Packed 2668 r2668Den 2416 16 5 := by decide +kernel
private theorem r2668G152 : Budget r2668Packed 2668 r2668Den 2432 16 9 := by decide +kernel
private theorem r2668G153 : Budget r2668Packed 2668 r2668Den 2448 16 5 := by decide +kernel
private theorem r2668G154 : Budget r2668Packed 2668 r2668Den 2464 16 5 := by decide +kernel
private theorem r2668G155 : Budget r2668Packed 2668 r2668Den 2480 16 3 := by decide +kernel
private theorem r2668G156 : Budget r2668Packed 2668 r2668Den 2496 16 5 := by decide +kernel
private theorem r2668G157 : Budget r2668Packed 2668 r2668Den 2512 16 4 := by decide +kernel
private theorem r2668G158 : Budget r2668Packed 2668 r2668Den 2528 16 6 := by decide +kernel
private theorem r2668G159 : Budget r2668Packed 2668 r2668Den 2544 16 10 := by decide +kernel
private theorem r2668G160 : Budget r2668Packed 2668 r2668Den 2560 16 11 := by decide +kernel
private theorem r2668G161 : Budget r2668Packed 2668 r2668Den 2576 16 26 := by decide +kernel
private theorem r2668G162 : Budget r2668Packed 2668 r2668Den 2592 16 24 := by decide +kernel
private theorem r2668G163 : Budget r2668Packed 2668 r2668Den 2608 16 38 := by decide +kernel
private theorem r2668G164 : Budget r2668Packed 2668 r2668Den 2624 16 24 := by decide +kernel
private theorem r2668G165 : Budget r2668Packed 2668 r2668Den 2640 16 23 := by decide +kernel
private theorem r2668G166 : Budget r2668Packed 2668 r2668Den 2656 16 47 := by decide +kernel
private theorem r2668G167 : Budget r2668Packed 2668 r2668Den 2672 16 32 := by decide +kernel
private theorem r2668G168 : Budget r2668Packed 2668 r2668Den 2688 16 2 := by decide +kernel
private theorem r2668G169 : Budget r2668Packed 2668 r2668Den 2704 4 0 := by decide +kernel
private theorem r2668S2304N32 : Budget r2668Packed 2668 r2668Den 2304 32 2 := @join r2668Packed 2668 r2668Den 2304 16 16 1 1 r2668G144 r2668G145
private theorem r2668S2336N32 : Budget r2668Packed 2668 r2668Den 2336 32 2 := @join r2668Packed 2668 r2668Den 2336 16 16 1 1 r2668G146 r2668G147
private theorem r2668S2368N32 : Budget r2668Packed 2668 r2668Den 2368 32 10 := @join r2668Packed 2668 r2668Den 2368 16 16 1 9 r2668G148 r2668G149
private theorem r2668S2400N32 : Budget r2668Packed 2668 r2668Den 2400 32 15 := @join r2668Packed 2668 r2668Den 2400 16 16 10 5 r2668G150 r2668G151
private theorem r2668S2432N32 : Budget r2668Packed 2668 r2668Den 2432 32 14 := @join r2668Packed 2668 r2668Den 2432 16 16 9 5 r2668G152 r2668G153
private theorem r2668S2464N32 : Budget r2668Packed 2668 r2668Den 2464 32 8 := @join r2668Packed 2668 r2668Den 2464 16 16 5 3 r2668G154 r2668G155
private theorem r2668S2496N32 : Budget r2668Packed 2668 r2668Den 2496 32 9 := @join r2668Packed 2668 r2668Den 2496 16 16 5 4 r2668G156 r2668G157
private theorem r2668S2528N32 : Budget r2668Packed 2668 r2668Den 2528 32 16 := @join r2668Packed 2668 r2668Den 2528 16 16 6 10 r2668G158 r2668G159
private theorem r2668S2560N32 : Budget r2668Packed 2668 r2668Den 2560 32 37 := @join r2668Packed 2668 r2668Den 2560 16 16 11 26 r2668G160 r2668G161
private theorem r2668S2592N32 : Budget r2668Packed 2668 r2668Den 2592 32 62 := @join r2668Packed 2668 r2668Den 2592 16 16 24 38 r2668G162 r2668G163
private theorem r2668S2624N32 : Budget r2668Packed 2668 r2668Den 2624 32 47 := @join r2668Packed 2668 r2668Den 2624 16 16 24 23 r2668G164 r2668G165
private theorem r2668S2656N32 : Budget r2668Packed 2668 r2668Den 2656 32 79 := @join r2668Packed 2668 r2668Den 2656 16 16 47 32 r2668G166 r2668G167
private theorem r2668S2688N20 : Budget r2668Packed 2668 r2668Den 2688 20 2 := @join r2668Packed 2668 r2668Den 2688 16 4 2 0 r2668G168 r2668G169
private theorem r2668S2304N64 : Budget r2668Packed 2668 r2668Den 2304 64 4 := @join r2668Packed 2668 r2668Den 2304 32 32 2 2 r2668S2304N32 r2668S2336N32
private theorem r2668S2368N64 : Budget r2668Packed 2668 r2668Den 2368 64 25 := @join r2668Packed 2668 r2668Den 2368 32 32 10 15 r2668S2368N32 r2668S2400N32
private theorem r2668S2432N64 : Budget r2668Packed 2668 r2668Den 2432 64 22 := @join r2668Packed 2668 r2668Den 2432 32 32 14 8 r2668S2432N32 r2668S2464N32
private theorem r2668S2496N64 : Budget r2668Packed 2668 r2668Den 2496 64 25 := @join r2668Packed 2668 r2668Den 2496 32 32 9 16 r2668S2496N32 r2668S2528N32
private theorem r2668S2560N64 : Budget r2668Packed 2668 r2668Den 2560 64 99 := @join r2668Packed 2668 r2668Den 2560 32 32 37 62 r2668S2560N32 r2668S2592N32
private theorem r2668S2624N64 : Budget r2668Packed 2668 r2668Den 2624 64 126 := @join r2668Packed 2668 r2668Den 2624 32 32 47 79 r2668S2624N32 r2668S2656N32
private theorem r2668S2304N128 : Budget r2668Packed 2668 r2668Den 2304 128 29 := @join r2668Packed 2668 r2668Den 2304 64 64 4 25 r2668S2304N64 r2668S2368N64
private theorem r2668S2432N128 : Budget r2668Packed 2668 r2668Den 2432 128 47 := @join r2668Packed 2668 r2668Den 2432 64 64 22 25 r2668S2432N64 r2668S2496N64
private theorem r2668S2560N128 : Budget r2668Packed 2668 r2668Den 2560 128 225 := @join r2668Packed 2668 r2668Den 2560 64 64 99 126 r2668S2560N64 r2668S2624N64
private theorem r2668S2304N256 : Budget r2668Packed 2668 r2668Den 2304 256 76 := @join r2668Packed 2668 r2668Den 2304 128 128 29 47 r2668S2304N128 r2668S2432N128
private theorem r2668S2560N148 : Budget r2668Packed 2668 r2668Den 2560 148 227 := @join r2668Packed 2668 r2668Den 2560 128 20 225 2 r2668S2560N128 r2668S2688N20
private theorem r2668S2304N404 : Budget r2668Packed 2668 r2668Den 2304 404 303 := @join r2668Packed 2668 r2668Den 2304 256 148 76 227 r2668S2304N256 r2668S2560N148
theorem r2668Part3 : Budget r2668Packed 2668 r2668Den 2304 404 303 := r2668S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
