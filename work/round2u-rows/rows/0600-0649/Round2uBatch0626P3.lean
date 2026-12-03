import Round2uBatch0626Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0626G144 : Budget r0626Packed 626 r0626Den 2304 16 1 := by decide +kernel
private theorem r0626G145 : Budget r0626Packed 626 r0626Den 2320 16 1 := by decide +kernel
private theorem r0626G146 : Budget r0626Packed 626 r0626Den 2336 16 1 := by decide +kernel
private theorem r0626G147 : Budget r0626Packed 626 r0626Den 2352 16 1 := by decide +kernel
private theorem r0626G148 : Budget r0626Packed 626 r0626Den 2368 16 1 := by decide +kernel
private theorem r0626G149 : Budget r0626Packed 626 r0626Den 2384 16 1 := by decide +kernel
private theorem r0626G150 : Budget r0626Packed 626 r0626Den 2400 16 1 := by decide +kernel
private theorem r0626G151 : Budget r0626Packed 626 r0626Den 2416 16 1 := by decide +kernel
private theorem r0626G152 : Budget r0626Packed 626 r0626Den 2432 16 1 := by decide +kernel
private theorem r0626G153 : Budget r0626Packed 626 r0626Den 2448 16 1 := by decide +kernel
private theorem r0626G154 : Budget r0626Packed 626 r0626Den 2464 16 1 := by decide +kernel
private theorem r0626G155 : Budget r0626Packed 626 r0626Den 2480 16 1 := by decide +kernel
private theorem r0626G156 : Budget r0626Packed 626 r0626Den 2496 16 1 := by decide +kernel
private theorem r0626G157 : Budget r0626Packed 626 r0626Den 2512 16 1 := by decide +kernel
private theorem r0626G158 : Budget r0626Packed 626 r0626Den 2528 16 1 := by decide +kernel
private theorem r0626G159 : Budget r0626Packed 626 r0626Den 2544 16 1 := by decide +kernel
private theorem r0626G160 : Budget r0626Packed 626 r0626Den 2560 16 1 := by decide +kernel
private theorem r0626G161 : Budget r0626Packed 626 r0626Den 2576 16 1 := by decide +kernel
private theorem r0626G162 : Budget r0626Packed 626 r0626Den 2592 16 1 := by decide +kernel
private theorem r0626G163 : Budget r0626Packed 626 r0626Den 2608 16 1 := by decide +kernel
private theorem r0626G164 : Budget r0626Packed 626 r0626Den 2624 16 1 := by decide +kernel
private theorem r0626G165 : Budget r0626Packed 626 r0626Den 2640 16 1 := by decide +kernel
private theorem r0626G166 : Budget r0626Packed 626 r0626Den 2656 16 1 := by decide +kernel
private theorem r0626G167 : Budget r0626Packed 626 r0626Den 2672 16 1 := by decide +kernel
private theorem r0626G168 : Budget r0626Packed 626 r0626Den 2688 16 1 := by decide +kernel
private theorem r0626G169 : Budget r0626Packed 626 r0626Den 2704 4 0 := by decide +kernel
private theorem r0626S2304N32 : Budget r0626Packed 626 r0626Den 2304 32 2 := @join r0626Packed 626 r0626Den 2304 16 16 1 1 r0626G144 r0626G145
private theorem r0626S2336N32 : Budget r0626Packed 626 r0626Den 2336 32 2 := @join r0626Packed 626 r0626Den 2336 16 16 1 1 r0626G146 r0626G147
private theorem r0626S2368N32 : Budget r0626Packed 626 r0626Den 2368 32 2 := @join r0626Packed 626 r0626Den 2368 16 16 1 1 r0626G148 r0626G149
private theorem r0626S2400N32 : Budget r0626Packed 626 r0626Den 2400 32 2 := @join r0626Packed 626 r0626Den 2400 16 16 1 1 r0626G150 r0626G151
private theorem r0626S2432N32 : Budget r0626Packed 626 r0626Den 2432 32 2 := @join r0626Packed 626 r0626Den 2432 16 16 1 1 r0626G152 r0626G153
private theorem r0626S2464N32 : Budget r0626Packed 626 r0626Den 2464 32 2 := @join r0626Packed 626 r0626Den 2464 16 16 1 1 r0626G154 r0626G155
private theorem r0626S2496N32 : Budget r0626Packed 626 r0626Den 2496 32 2 := @join r0626Packed 626 r0626Den 2496 16 16 1 1 r0626G156 r0626G157
private theorem r0626S2528N32 : Budget r0626Packed 626 r0626Den 2528 32 2 := @join r0626Packed 626 r0626Den 2528 16 16 1 1 r0626G158 r0626G159
private theorem r0626S2560N32 : Budget r0626Packed 626 r0626Den 2560 32 2 := @join r0626Packed 626 r0626Den 2560 16 16 1 1 r0626G160 r0626G161
private theorem r0626S2592N32 : Budget r0626Packed 626 r0626Den 2592 32 2 := @join r0626Packed 626 r0626Den 2592 16 16 1 1 r0626G162 r0626G163
private theorem r0626S2624N32 : Budget r0626Packed 626 r0626Den 2624 32 2 := @join r0626Packed 626 r0626Den 2624 16 16 1 1 r0626G164 r0626G165
private theorem r0626S2656N32 : Budget r0626Packed 626 r0626Den 2656 32 2 := @join r0626Packed 626 r0626Den 2656 16 16 1 1 r0626G166 r0626G167
private theorem r0626S2688N20 : Budget r0626Packed 626 r0626Den 2688 20 1 := @join r0626Packed 626 r0626Den 2688 16 4 1 0 r0626G168 r0626G169
private theorem r0626S2304N64 : Budget r0626Packed 626 r0626Den 2304 64 4 := @join r0626Packed 626 r0626Den 2304 32 32 2 2 r0626S2304N32 r0626S2336N32
private theorem r0626S2368N64 : Budget r0626Packed 626 r0626Den 2368 64 4 := @join r0626Packed 626 r0626Den 2368 32 32 2 2 r0626S2368N32 r0626S2400N32
private theorem r0626S2432N64 : Budget r0626Packed 626 r0626Den 2432 64 4 := @join r0626Packed 626 r0626Den 2432 32 32 2 2 r0626S2432N32 r0626S2464N32
private theorem r0626S2496N64 : Budget r0626Packed 626 r0626Den 2496 64 4 := @join r0626Packed 626 r0626Den 2496 32 32 2 2 r0626S2496N32 r0626S2528N32
private theorem r0626S2560N64 : Budget r0626Packed 626 r0626Den 2560 64 4 := @join r0626Packed 626 r0626Den 2560 32 32 2 2 r0626S2560N32 r0626S2592N32
private theorem r0626S2624N64 : Budget r0626Packed 626 r0626Den 2624 64 4 := @join r0626Packed 626 r0626Den 2624 32 32 2 2 r0626S2624N32 r0626S2656N32
private theorem r0626S2304N128 : Budget r0626Packed 626 r0626Den 2304 128 8 := @join r0626Packed 626 r0626Den 2304 64 64 4 4 r0626S2304N64 r0626S2368N64
private theorem r0626S2432N128 : Budget r0626Packed 626 r0626Den 2432 128 8 := @join r0626Packed 626 r0626Den 2432 64 64 4 4 r0626S2432N64 r0626S2496N64
private theorem r0626S2560N128 : Budget r0626Packed 626 r0626Den 2560 128 8 := @join r0626Packed 626 r0626Den 2560 64 64 4 4 r0626S2560N64 r0626S2624N64
private theorem r0626S2304N256 : Budget r0626Packed 626 r0626Den 2304 256 16 := @join r0626Packed 626 r0626Den 2304 128 128 8 8 r0626S2304N128 r0626S2432N128
private theorem r0626S2560N148 : Budget r0626Packed 626 r0626Den 2560 148 9 := @join r0626Packed 626 r0626Den 2560 128 20 8 1 r0626S2560N128 r0626S2688N20
private theorem r0626S2304N404 : Budget r0626Packed 626 r0626Den 2304 404 25 := @join r0626Packed 626 r0626Den 2304 256 148 16 9 r0626S2304N256 r0626S2560N148
theorem r0626Part3 : Budget r0626Packed 626 r0626Den 2304 404 25 := r0626S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
