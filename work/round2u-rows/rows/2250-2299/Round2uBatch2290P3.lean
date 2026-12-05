import Round2uBatch2290Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2290G144 : Budget r2290Packed 2290 r2290Den 2304 16 31 := by decide +kernel
private theorem r2290G145 : Budget r2290Packed 2290 r2290Den 2320 16 25 := by decide +kernel
private theorem r2290G146 : Budget r2290Packed 2290 r2290Den 2336 16 17 := by decide +kernel
private theorem r2290G147 : Budget r2290Packed 2290 r2290Den 2352 16 9 := by decide +kernel
private theorem r2290G148 : Budget r2290Packed 2290 r2290Den 2368 16 7 := by decide +kernel
private theorem r2290G149 : Budget r2290Packed 2290 r2290Den 2384 16 4 := by decide +kernel
private theorem r2290G150 : Budget r2290Packed 2290 r2290Den 2400 16 5 := by decide +kernel
private theorem r2290G151 : Budget r2290Packed 2290 r2290Den 2416 16 3 := by decide +kernel
private theorem r2290G152 : Budget r2290Packed 2290 r2290Den 2432 16 3 := by decide +kernel
private theorem r2290G153 : Budget r2290Packed 2290 r2290Den 2448 16 2 := by decide +kernel
private theorem r2290G154 : Budget r2290Packed 2290 r2290Den 2464 16 2 := by decide +kernel
private theorem r2290G155 : Budget r2290Packed 2290 r2290Den 2480 16 2 := by decide +kernel
private theorem r2290G156 : Budget r2290Packed 2290 r2290Den 2496 16 2 := by decide +kernel
private theorem r2290G157 : Budget r2290Packed 2290 r2290Den 2512 16 3 := by decide +kernel
private theorem r2290G158 : Budget r2290Packed 2290 r2290Den 2528 16 3 := by decide +kernel
private theorem r2290G159 : Budget r2290Packed 2290 r2290Den 2544 16 4 := by decide +kernel
private theorem r2290G160 : Budget r2290Packed 2290 r2290Den 2560 16 6 := by decide +kernel
private theorem r2290G161 : Budget r2290Packed 2290 r2290Den 2576 16 4 := by decide +kernel
private theorem r2290G162 : Budget r2290Packed 2290 r2290Den 2592 16 7 := by decide +kernel
private theorem r2290G163 : Budget r2290Packed 2290 r2290Den 2608 16 7 := by decide +kernel
private theorem r2290G164 : Budget r2290Packed 2290 r2290Den 2624 16 12 := by decide +kernel
private theorem r2290G165 : Budget r2290Packed 2290 r2290Den 2640 16 18 := by decide +kernel
private theorem r2290G166 : Budget r2290Packed 2290 r2290Den 2656 16 17 := by decide +kernel
private theorem r2290G167 : Budget r2290Packed 2290 r2290Den 2672 16 22 := by decide +kernel
private theorem r2290G168 : Budget r2290Packed 2290 r2290Den 2688 16 1 := by decide +kernel
private theorem r2290G169 : Budget r2290Packed 2290 r2290Den 2704 4 0 := by decide +kernel
private theorem r2290S2304N32 : Budget r2290Packed 2290 r2290Den 2304 32 56 := @join r2290Packed 2290 r2290Den 2304 16 16 31 25 r2290G144 r2290G145
private theorem r2290S2336N32 : Budget r2290Packed 2290 r2290Den 2336 32 26 := @join r2290Packed 2290 r2290Den 2336 16 16 17 9 r2290G146 r2290G147
private theorem r2290S2368N32 : Budget r2290Packed 2290 r2290Den 2368 32 11 := @join r2290Packed 2290 r2290Den 2368 16 16 7 4 r2290G148 r2290G149
private theorem r2290S2400N32 : Budget r2290Packed 2290 r2290Den 2400 32 8 := @join r2290Packed 2290 r2290Den 2400 16 16 5 3 r2290G150 r2290G151
private theorem r2290S2432N32 : Budget r2290Packed 2290 r2290Den 2432 32 5 := @join r2290Packed 2290 r2290Den 2432 16 16 3 2 r2290G152 r2290G153
private theorem r2290S2464N32 : Budget r2290Packed 2290 r2290Den 2464 32 4 := @join r2290Packed 2290 r2290Den 2464 16 16 2 2 r2290G154 r2290G155
private theorem r2290S2496N32 : Budget r2290Packed 2290 r2290Den 2496 32 5 := @join r2290Packed 2290 r2290Den 2496 16 16 2 3 r2290G156 r2290G157
private theorem r2290S2528N32 : Budget r2290Packed 2290 r2290Den 2528 32 7 := @join r2290Packed 2290 r2290Den 2528 16 16 3 4 r2290G158 r2290G159
private theorem r2290S2560N32 : Budget r2290Packed 2290 r2290Den 2560 32 10 := @join r2290Packed 2290 r2290Den 2560 16 16 6 4 r2290G160 r2290G161
private theorem r2290S2592N32 : Budget r2290Packed 2290 r2290Den 2592 32 14 := @join r2290Packed 2290 r2290Den 2592 16 16 7 7 r2290G162 r2290G163
private theorem r2290S2624N32 : Budget r2290Packed 2290 r2290Den 2624 32 30 := @join r2290Packed 2290 r2290Den 2624 16 16 12 18 r2290G164 r2290G165
private theorem r2290S2656N32 : Budget r2290Packed 2290 r2290Den 2656 32 39 := @join r2290Packed 2290 r2290Den 2656 16 16 17 22 r2290G166 r2290G167
private theorem r2290S2688N20 : Budget r2290Packed 2290 r2290Den 2688 20 1 := @join r2290Packed 2290 r2290Den 2688 16 4 1 0 r2290G168 r2290G169
private theorem r2290S2304N64 : Budget r2290Packed 2290 r2290Den 2304 64 82 := @join r2290Packed 2290 r2290Den 2304 32 32 56 26 r2290S2304N32 r2290S2336N32
private theorem r2290S2368N64 : Budget r2290Packed 2290 r2290Den 2368 64 19 := @join r2290Packed 2290 r2290Den 2368 32 32 11 8 r2290S2368N32 r2290S2400N32
private theorem r2290S2432N64 : Budget r2290Packed 2290 r2290Den 2432 64 9 := @join r2290Packed 2290 r2290Den 2432 32 32 5 4 r2290S2432N32 r2290S2464N32
private theorem r2290S2496N64 : Budget r2290Packed 2290 r2290Den 2496 64 12 := @join r2290Packed 2290 r2290Den 2496 32 32 5 7 r2290S2496N32 r2290S2528N32
private theorem r2290S2560N64 : Budget r2290Packed 2290 r2290Den 2560 64 24 := @join r2290Packed 2290 r2290Den 2560 32 32 10 14 r2290S2560N32 r2290S2592N32
private theorem r2290S2624N64 : Budget r2290Packed 2290 r2290Den 2624 64 69 := @join r2290Packed 2290 r2290Den 2624 32 32 30 39 r2290S2624N32 r2290S2656N32
private theorem r2290S2304N128 : Budget r2290Packed 2290 r2290Den 2304 128 101 := @join r2290Packed 2290 r2290Den 2304 64 64 82 19 r2290S2304N64 r2290S2368N64
private theorem r2290S2432N128 : Budget r2290Packed 2290 r2290Den 2432 128 21 := @join r2290Packed 2290 r2290Den 2432 64 64 9 12 r2290S2432N64 r2290S2496N64
private theorem r2290S2560N128 : Budget r2290Packed 2290 r2290Den 2560 128 93 := @join r2290Packed 2290 r2290Den 2560 64 64 24 69 r2290S2560N64 r2290S2624N64
private theorem r2290S2304N256 : Budget r2290Packed 2290 r2290Den 2304 256 122 := @join r2290Packed 2290 r2290Den 2304 128 128 101 21 r2290S2304N128 r2290S2432N128
private theorem r2290S2560N148 : Budget r2290Packed 2290 r2290Den 2560 148 94 := @join r2290Packed 2290 r2290Den 2560 128 20 93 1 r2290S2560N128 r2290S2688N20
private theorem r2290S2304N404 : Budget r2290Packed 2290 r2290Den 2304 404 216 := @join r2290Packed 2290 r2290Den 2304 256 148 122 94 r2290S2304N256 r2290S2560N148
theorem r2290Part3 : Budget r2290Packed 2290 r2290Den 2304 404 216 := r2290S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
