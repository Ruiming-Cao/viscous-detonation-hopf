import Round2uBatch2315Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2315G144 : Budget r2315Packed 2315 r2315Den 2304 16 22 := by decide +kernel
private theorem r2315G145 : Budget r2315Packed 2315 r2315Den 2320 16 15 := by decide +kernel
private theorem r2315G146 : Budget r2315Packed 2315 r2315Den 2336 16 5 := by decide +kernel
private theorem r2315G147 : Budget r2315Packed 2315 r2315Den 2352 16 6 := by decide +kernel
private theorem r2315G148 : Budget r2315Packed 2315 r2315Den 2368 16 3 := by decide +kernel
private theorem r2315G149 : Budget r2315Packed 2315 r2315Den 2384 16 2 := by decide +kernel
private theorem r2315G150 : Budget r2315Packed 2315 r2315Den 2400 16 2 := by decide +kernel
private theorem r2315G151 : Budget r2315Packed 2315 r2315Den 2416 16 2 := by decide +kernel
private theorem r2315G152 : Budget r2315Packed 2315 r2315Den 2432 16 2 := by decide +kernel
private theorem r2315G153 : Budget r2315Packed 2315 r2315Den 2448 16 2 := by decide +kernel
private theorem r2315G154 : Budget r2315Packed 2315 r2315Den 2464 16 2 := by decide +kernel
private theorem r2315G155 : Budget r2315Packed 2315 r2315Den 2480 16 1 := by decide +kernel
private theorem r2315G156 : Budget r2315Packed 2315 r2315Den 2496 16 1 := by decide +kernel
private theorem r2315G157 : Budget r2315Packed 2315 r2315Den 2512 16 1 := by decide +kernel
private theorem r2315G158 : Budget r2315Packed 2315 r2315Den 2528 16 3 := by decide +kernel
private theorem r2315G159 : Budget r2315Packed 2315 r2315Den 2544 16 2 := by decide +kernel
private theorem r2315G160 : Budget r2315Packed 2315 r2315Den 2560 16 4 := by decide +kernel
private theorem r2315G161 : Budget r2315Packed 2315 r2315Den 2576 16 4 := by decide +kernel
private theorem r2315G162 : Budget r2315Packed 2315 r2315Den 2592 16 5 := by decide +kernel
private theorem r2315G163 : Budget r2315Packed 2315 r2315Den 2608 16 7 := by decide +kernel
private theorem r2315G164 : Budget r2315Packed 2315 r2315Den 2624 16 5 := by decide +kernel
private theorem r2315G165 : Budget r2315Packed 2315 r2315Den 2640 16 11 := by decide +kernel
private theorem r2315G166 : Budget r2315Packed 2315 r2315Den 2656 16 9 := by decide +kernel
private theorem r2315G167 : Budget r2315Packed 2315 r2315Den 2672 16 10 := by decide +kernel
private theorem r2315G168 : Budget r2315Packed 2315 r2315Den 2688 16 1 := by decide +kernel
private theorem r2315G169 : Budget r2315Packed 2315 r2315Den 2704 4 0 := by decide +kernel
private theorem r2315S2304N32 : Budget r2315Packed 2315 r2315Den 2304 32 37 := @join r2315Packed 2315 r2315Den 2304 16 16 22 15 r2315G144 r2315G145
private theorem r2315S2336N32 : Budget r2315Packed 2315 r2315Den 2336 32 11 := @join r2315Packed 2315 r2315Den 2336 16 16 5 6 r2315G146 r2315G147
private theorem r2315S2368N32 : Budget r2315Packed 2315 r2315Den 2368 32 5 := @join r2315Packed 2315 r2315Den 2368 16 16 3 2 r2315G148 r2315G149
private theorem r2315S2400N32 : Budget r2315Packed 2315 r2315Den 2400 32 4 := @join r2315Packed 2315 r2315Den 2400 16 16 2 2 r2315G150 r2315G151
private theorem r2315S2432N32 : Budget r2315Packed 2315 r2315Den 2432 32 4 := @join r2315Packed 2315 r2315Den 2432 16 16 2 2 r2315G152 r2315G153
private theorem r2315S2464N32 : Budget r2315Packed 2315 r2315Den 2464 32 3 := @join r2315Packed 2315 r2315Den 2464 16 16 2 1 r2315G154 r2315G155
private theorem r2315S2496N32 : Budget r2315Packed 2315 r2315Den 2496 32 2 := @join r2315Packed 2315 r2315Den 2496 16 16 1 1 r2315G156 r2315G157
private theorem r2315S2528N32 : Budget r2315Packed 2315 r2315Den 2528 32 5 := @join r2315Packed 2315 r2315Den 2528 16 16 3 2 r2315G158 r2315G159
private theorem r2315S2560N32 : Budget r2315Packed 2315 r2315Den 2560 32 8 := @join r2315Packed 2315 r2315Den 2560 16 16 4 4 r2315G160 r2315G161
private theorem r2315S2592N32 : Budget r2315Packed 2315 r2315Den 2592 32 12 := @join r2315Packed 2315 r2315Den 2592 16 16 5 7 r2315G162 r2315G163
private theorem r2315S2624N32 : Budget r2315Packed 2315 r2315Den 2624 32 16 := @join r2315Packed 2315 r2315Den 2624 16 16 5 11 r2315G164 r2315G165
private theorem r2315S2656N32 : Budget r2315Packed 2315 r2315Den 2656 32 19 := @join r2315Packed 2315 r2315Den 2656 16 16 9 10 r2315G166 r2315G167
private theorem r2315S2688N20 : Budget r2315Packed 2315 r2315Den 2688 20 1 := @join r2315Packed 2315 r2315Den 2688 16 4 1 0 r2315G168 r2315G169
private theorem r2315S2304N64 : Budget r2315Packed 2315 r2315Den 2304 64 48 := @join r2315Packed 2315 r2315Den 2304 32 32 37 11 r2315S2304N32 r2315S2336N32
private theorem r2315S2368N64 : Budget r2315Packed 2315 r2315Den 2368 64 9 := @join r2315Packed 2315 r2315Den 2368 32 32 5 4 r2315S2368N32 r2315S2400N32
private theorem r2315S2432N64 : Budget r2315Packed 2315 r2315Den 2432 64 7 := @join r2315Packed 2315 r2315Den 2432 32 32 4 3 r2315S2432N32 r2315S2464N32
private theorem r2315S2496N64 : Budget r2315Packed 2315 r2315Den 2496 64 7 := @join r2315Packed 2315 r2315Den 2496 32 32 2 5 r2315S2496N32 r2315S2528N32
private theorem r2315S2560N64 : Budget r2315Packed 2315 r2315Den 2560 64 20 := @join r2315Packed 2315 r2315Den 2560 32 32 8 12 r2315S2560N32 r2315S2592N32
private theorem r2315S2624N64 : Budget r2315Packed 2315 r2315Den 2624 64 35 := @join r2315Packed 2315 r2315Den 2624 32 32 16 19 r2315S2624N32 r2315S2656N32
private theorem r2315S2304N128 : Budget r2315Packed 2315 r2315Den 2304 128 57 := @join r2315Packed 2315 r2315Den 2304 64 64 48 9 r2315S2304N64 r2315S2368N64
private theorem r2315S2432N128 : Budget r2315Packed 2315 r2315Den 2432 128 14 := @join r2315Packed 2315 r2315Den 2432 64 64 7 7 r2315S2432N64 r2315S2496N64
private theorem r2315S2560N128 : Budget r2315Packed 2315 r2315Den 2560 128 55 := @join r2315Packed 2315 r2315Den 2560 64 64 20 35 r2315S2560N64 r2315S2624N64
private theorem r2315S2304N256 : Budget r2315Packed 2315 r2315Den 2304 256 71 := @join r2315Packed 2315 r2315Den 2304 128 128 57 14 r2315S2304N128 r2315S2432N128
private theorem r2315S2560N148 : Budget r2315Packed 2315 r2315Den 2560 148 56 := @join r2315Packed 2315 r2315Den 2560 128 20 55 1 r2315S2560N128 r2315S2688N20
private theorem r2315S2304N404 : Budget r2315Packed 2315 r2315Den 2304 404 127 := @join r2315Packed 2315 r2315Den 2304 256 148 71 56 r2315S2304N256 r2315S2560N148
theorem r2315Part3 : Budget r2315Packed 2315 r2315Den 2304 404 127 := r2315S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
