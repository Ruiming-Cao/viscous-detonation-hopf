import Round2uBatch1626Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1626G144 : Budget r1626Packed 1626 r1626Den 2304 16 2 := by decide +kernel
private theorem r1626G145 : Budget r1626Packed 1626 r1626Den 2320 16 1 := by decide +kernel
private theorem r1626G146 : Budget r1626Packed 1626 r1626Den 2336 16 1 := by decide +kernel
private theorem r1626G147 : Budget r1626Packed 1626 r1626Den 2352 16 1 := by decide +kernel
private theorem r1626G148 : Budget r1626Packed 1626 r1626Den 2368 16 1 := by decide +kernel
private theorem r1626G149 : Budget r1626Packed 1626 r1626Den 2384 16 1 := by decide +kernel
private theorem r1626G150 : Budget r1626Packed 1626 r1626Den 2400 16 1 := by decide +kernel
private theorem r1626G151 : Budget r1626Packed 1626 r1626Den 2416 16 1 := by decide +kernel
private theorem r1626G152 : Budget r1626Packed 1626 r1626Den 2432 16 1 := by decide +kernel
private theorem r1626G153 : Budget r1626Packed 1626 r1626Den 2448 16 1 := by decide +kernel
private theorem r1626G154 : Budget r1626Packed 1626 r1626Den 2464 16 1 := by decide +kernel
private theorem r1626G155 : Budget r1626Packed 1626 r1626Den 2480 16 1 := by decide +kernel
private theorem r1626G156 : Budget r1626Packed 1626 r1626Den 2496 16 1 := by decide +kernel
private theorem r1626G157 : Budget r1626Packed 1626 r1626Den 2512 16 1 := by decide +kernel
private theorem r1626G158 : Budget r1626Packed 1626 r1626Den 2528 16 1 := by decide +kernel
private theorem r1626G159 : Budget r1626Packed 1626 r1626Den 2544 16 1 := by decide +kernel
private theorem r1626G160 : Budget r1626Packed 1626 r1626Den 2560 16 1 := by decide +kernel
private theorem r1626G161 : Budget r1626Packed 1626 r1626Den 2576 16 1 := by decide +kernel
private theorem r1626G162 : Budget r1626Packed 1626 r1626Den 2592 16 1 := by decide +kernel
private theorem r1626G163 : Budget r1626Packed 1626 r1626Den 2608 16 1 := by decide +kernel
private theorem r1626G164 : Budget r1626Packed 1626 r1626Den 2624 16 1 := by decide +kernel
private theorem r1626G165 : Budget r1626Packed 1626 r1626Den 2640 16 1 := by decide +kernel
private theorem r1626G166 : Budget r1626Packed 1626 r1626Den 2656 16 1 := by decide +kernel
private theorem r1626G167 : Budget r1626Packed 1626 r1626Den 2672 16 1 := by decide +kernel
private theorem r1626G168 : Budget r1626Packed 1626 r1626Den 2688 16 1 := by decide +kernel
private theorem r1626G169 : Budget r1626Packed 1626 r1626Den 2704 4 0 := by decide +kernel
private theorem r1626S2304N32 : Budget r1626Packed 1626 r1626Den 2304 32 3 := @join r1626Packed 1626 r1626Den 2304 16 16 2 1 r1626G144 r1626G145
private theorem r1626S2336N32 : Budget r1626Packed 1626 r1626Den 2336 32 2 := @join r1626Packed 1626 r1626Den 2336 16 16 1 1 r1626G146 r1626G147
private theorem r1626S2368N32 : Budget r1626Packed 1626 r1626Den 2368 32 2 := @join r1626Packed 1626 r1626Den 2368 16 16 1 1 r1626G148 r1626G149
private theorem r1626S2400N32 : Budget r1626Packed 1626 r1626Den 2400 32 2 := @join r1626Packed 1626 r1626Den 2400 16 16 1 1 r1626G150 r1626G151
private theorem r1626S2432N32 : Budget r1626Packed 1626 r1626Den 2432 32 2 := @join r1626Packed 1626 r1626Den 2432 16 16 1 1 r1626G152 r1626G153
private theorem r1626S2464N32 : Budget r1626Packed 1626 r1626Den 2464 32 2 := @join r1626Packed 1626 r1626Den 2464 16 16 1 1 r1626G154 r1626G155
private theorem r1626S2496N32 : Budget r1626Packed 1626 r1626Den 2496 32 2 := @join r1626Packed 1626 r1626Den 2496 16 16 1 1 r1626G156 r1626G157
private theorem r1626S2528N32 : Budget r1626Packed 1626 r1626Den 2528 32 2 := @join r1626Packed 1626 r1626Den 2528 16 16 1 1 r1626G158 r1626G159
private theorem r1626S2560N32 : Budget r1626Packed 1626 r1626Den 2560 32 2 := @join r1626Packed 1626 r1626Den 2560 16 16 1 1 r1626G160 r1626G161
private theorem r1626S2592N32 : Budget r1626Packed 1626 r1626Den 2592 32 2 := @join r1626Packed 1626 r1626Den 2592 16 16 1 1 r1626G162 r1626G163
private theorem r1626S2624N32 : Budget r1626Packed 1626 r1626Den 2624 32 2 := @join r1626Packed 1626 r1626Den 2624 16 16 1 1 r1626G164 r1626G165
private theorem r1626S2656N32 : Budget r1626Packed 1626 r1626Den 2656 32 2 := @join r1626Packed 1626 r1626Den 2656 16 16 1 1 r1626G166 r1626G167
private theorem r1626S2688N20 : Budget r1626Packed 1626 r1626Den 2688 20 1 := @join r1626Packed 1626 r1626Den 2688 16 4 1 0 r1626G168 r1626G169
private theorem r1626S2304N64 : Budget r1626Packed 1626 r1626Den 2304 64 5 := @join r1626Packed 1626 r1626Den 2304 32 32 3 2 r1626S2304N32 r1626S2336N32
private theorem r1626S2368N64 : Budget r1626Packed 1626 r1626Den 2368 64 4 := @join r1626Packed 1626 r1626Den 2368 32 32 2 2 r1626S2368N32 r1626S2400N32
private theorem r1626S2432N64 : Budget r1626Packed 1626 r1626Den 2432 64 4 := @join r1626Packed 1626 r1626Den 2432 32 32 2 2 r1626S2432N32 r1626S2464N32
private theorem r1626S2496N64 : Budget r1626Packed 1626 r1626Den 2496 64 4 := @join r1626Packed 1626 r1626Den 2496 32 32 2 2 r1626S2496N32 r1626S2528N32
private theorem r1626S2560N64 : Budget r1626Packed 1626 r1626Den 2560 64 4 := @join r1626Packed 1626 r1626Den 2560 32 32 2 2 r1626S2560N32 r1626S2592N32
private theorem r1626S2624N64 : Budget r1626Packed 1626 r1626Den 2624 64 4 := @join r1626Packed 1626 r1626Den 2624 32 32 2 2 r1626S2624N32 r1626S2656N32
private theorem r1626S2304N128 : Budget r1626Packed 1626 r1626Den 2304 128 9 := @join r1626Packed 1626 r1626Den 2304 64 64 5 4 r1626S2304N64 r1626S2368N64
private theorem r1626S2432N128 : Budget r1626Packed 1626 r1626Den 2432 128 8 := @join r1626Packed 1626 r1626Den 2432 64 64 4 4 r1626S2432N64 r1626S2496N64
private theorem r1626S2560N128 : Budget r1626Packed 1626 r1626Den 2560 128 8 := @join r1626Packed 1626 r1626Den 2560 64 64 4 4 r1626S2560N64 r1626S2624N64
private theorem r1626S2304N256 : Budget r1626Packed 1626 r1626Den 2304 256 17 := @join r1626Packed 1626 r1626Den 2304 128 128 9 8 r1626S2304N128 r1626S2432N128
private theorem r1626S2560N148 : Budget r1626Packed 1626 r1626Den 2560 148 9 := @join r1626Packed 1626 r1626Den 2560 128 20 8 1 r1626S2560N128 r1626S2688N20
private theorem r1626S2304N404 : Budget r1626Packed 1626 r1626Den 2304 404 26 := @join r1626Packed 1626 r1626Den 2304 256 148 17 9 r1626S2304N256 r1626S2560N148
theorem r1626Part3 : Budget r1626Packed 1626 r1626Den 2304 404 26 := r1626S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
