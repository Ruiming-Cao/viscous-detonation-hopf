import Round2uBatch2684Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2684G144 : Budget r2684Packed 2684 r2684Den 2304 16 1 := by decide +kernel
private theorem r2684G145 : Budget r2684Packed 2684 r2684Den 2320 16 1 := by decide +kernel
private theorem r2684G146 : Budget r2684Packed 2684 r2684Den 2336 16 1 := by decide +kernel
private theorem r2684G147 : Budget r2684Packed 2684 r2684Den 2352 16 1 := by decide +kernel
private theorem r2684G148 : Budget r2684Packed 2684 r2684Den 2368 16 1 := by decide +kernel
private theorem r2684G149 : Budget r2684Packed 2684 r2684Den 2384 16 14 := by decide +kernel
private theorem r2684G150 : Budget r2684Packed 2684 r2684Den 2400 16 7 := by decide +kernel
private theorem r2684G151 : Budget r2684Packed 2684 r2684Den 2416 16 6 := by decide +kernel
private theorem r2684G152 : Budget r2684Packed 2684 r2684Den 2432 16 6 := by decide +kernel
private theorem r2684G153 : Budget r2684Packed 2684 r2684Den 2448 16 5 := by decide +kernel
private theorem r2684G154 : Budget r2684Packed 2684 r2684Den 2464 16 4 := by decide +kernel
private theorem r2684G155 : Budget r2684Packed 2684 r2684Den 2480 16 4 := by decide +kernel
private theorem r2684G156 : Budget r2684Packed 2684 r2684Den 2496 16 8 := by decide +kernel
private theorem r2684G157 : Budget r2684Packed 2684 r2684Den 2512 16 4 := by decide +kernel
private theorem r2684G158 : Budget r2684Packed 2684 r2684Den 2528 16 4 := by decide +kernel
private theorem r2684G159 : Budget r2684Packed 2684 r2684Den 2544 16 16 := by decide +kernel
private theorem r2684G160 : Budget r2684Packed 2684 r2684Den 2560 16 9 := by decide +kernel
private theorem r2684G161 : Budget r2684Packed 2684 r2684Den 2576 16 13 := by decide +kernel
private theorem r2684G162 : Budget r2684Packed 2684 r2684Den 2592 16 16 := by decide +kernel
private theorem r2684G163 : Budget r2684Packed 2684 r2684Den 2608 16 21 := by decide +kernel
private theorem r2684G164 : Budget r2684Packed 2684 r2684Den 2624 16 23 := by decide +kernel
private theorem r2684G165 : Budget r2684Packed 2684 r2684Den 2640 16 31 := by decide +kernel
private theorem r2684G166 : Budget r2684Packed 2684 r2684Den 2656 16 73 := by decide +kernel
private theorem r2684G167 : Budget r2684Packed 2684 r2684Den 2672 16 53 := by decide +kernel
private theorem r2684G168 : Budget r2684Packed 2684 r2684Den 2688 16 2 := by decide +kernel
private theorem r2684G169 : Budget r2684Packed 2684 r2684Den 2704 4 0 := by decide +kernel
private theorem r2684S2304N32 : Budget r2684Packed 2684 r2684Den 2304 32 2 := @join r2684Packed 2684 r2684Den 2304 16 16 1 1 r2684G144 r2684G145
private theorem r2684S2336N32 : Budget r2684Packed 2684 r2684Den 2336 32 2 := @join r2684Packed 2684 r2684Den 2336 16 16 1 1 r2684G146 r2684G147
private theorem r2684S2368N32 : Budget r2684Packed 2684 r2684Den 2368 32 15 := @join r2684Packed 2684 r2684Den 2368 16 16 1 14 r2684G148 r2684G149
private theorem r2684S2400N32 : Budget r2684Packed 2684 r2684Den 2400 32 13 := @join r2684Packed 2684 r2684Den 2400 16 16 7 6 r2684G150 r2684G151
private theorem r2684S2432N32 : Budget r2684Packed 2684 r2684Den 2432 32 11 := @join r2684Packed 2684 r2684Den 2432 16 16 6 5 r2684G152 r2684G153
private theorem r2684S2464N32 : Budget r2684Packed 2684 r2684Den 2464 32 8 := @join r2684Packed 2684 r2684Den 2464 16 16 4 4 r2684G154 r2684G155
private theorem r2684S2496N32 : Budget r2684Packed 2684 r2684Den 2496 32 12 := @join r2684Packed 2684 r2684Den 2496 16 16 8 4 r2684G156 r2684G157
private theorem r2684S2528N32 : Budget r2684Packed 2684 r2684Den 2528 32 20 := @join r2684Packed 2684 r2684Den 2528 16 16 4 16 r2684G158 r2684G159
private theorem r2684S2560N32 : Budget r2684Packed 2684 r2684Den 2560 32 22 := @join r2684Packed 2684 r2684Den 2560 16 16 9 13 r2684G160 r2684G161
private theorem r2684S2592N32 : Budget r2684Packed 2684 r2684Den 2592 32 37 := @join r2684Packed 2684 r2684Den 2592 16 16 16 21 r2684G162 r2684G163
private theorem r2684S2624N32 : Budget r2684Packed 2684 r2684Den 2624 32 54 := @join r2684Packed 2684 r2684Den 2624 16 16 23 31 r2684G164 r2684G165
private theorem r2684S2656N32 : Budget r2684Packed 2684 r2684Den 2656 32 126 := @join r2684Packed 2684 r2684Den 2656 16 16 73 53 r2684G166 r2684G167
private theorem r2684S2688N20 : Budget r2684Packed 2684 r2684Den 2688 20 2 := @join r2684Packed 2684 r2684Den 2688 16 4 2 0 r2684G168 r2684G169
private theorem r2684S2304N64 : Budget r2684Packed 2684 r2684Den 2304 64 4 := @join r2684Packed 2684 r2684Den 2304 32 32 2 2 r2684S2304N32 r2684S2336N32
private theorem r2684S2368N64 : Budget r2684Packed 2684 r2684Den 2368 64 28 := @join r2684Packed 2684 r2684Den 2368 32 32 15 13 r2684S2368N32 r2684S2400N32
private theorem r2684S2432N64 : Budget r2684Packed 2684 r2684Den 2432 64 19 := @join r2684Packed 2684 r2684Den 2432 32 32 11 8 r2684S2432N32 r2684S2464N32
private theorem r2684S2496N64 : Budget r2684Packed 2684 r2684Den 2496 64 32 := @join r2684Packed 2684 r2684Den 2496 32 32 12 20 r2684S2496N32 r2684S2528N32
private theorem r2684S2560N64 : Budget r2684Packed 2684 r2684Den 2560 64 59 := @join r2684Packed 2684 r2684Den 2560 32 32 22 37 r2684S2560N32 r2684S2592N32
private theorem r2684S2624N64 : Budget r2684Packed 2684 r2684Den 2624 64 180 := @join r2684Packed 2684 r2684Den 2624 32 32 54 126 r2684S2624N32 r2684S2656N32
private theorem r2684S2304N128 : Budget r2684Packed 2684 r2684Den 2304 128 32 := @join r2684Packed 2684 r2684Den 2304 64 64 4 28 r2684S2304N64 r2684S2368N64
private theorem r2684S2432N128 : Budget r2684Packed 2684 r2684Den 2432 128 51 := @join r2684Packed 2684 r2684Den 2432 64 64 19 32 r2684S2432N64 r2684S2496N64
private theorem r2684S2560N128 : Budget r2684Packed 2684 r2684Den 2560 128 239 := @join r2684Packed 2684 r2684Den 2560 64 64 59 180 r2684S2560N64 r2684S2624N64
private theorem r2684S2304N256 : Budget r2684Packed 2684 r2684Den 2304 256 83 := @join r2684Packed 2684 r2684Den 2304 128 128 32 51 r2684S2304N128 r2684S2432N128
private theorem r2684S2560N148 : Budget r2684Packed 2684 r2684Den 2560 148 241 := @join r2684Packed 2684 r2684Den 2560 128 20 239 2 r2684S2560N128 r2684S2688N20
private theorem r2684S2304N404 : Budget r2684Packed 2684 r2684Den 2304 404 324 := @join r2684Packed 2684 r2684Den 2304 256 148 83 241 r2684S2304N256 r2684S2560N148
theorem r2684Part3 : Budget r2684Packed 2684 r2684Den 2304 404 324 := r2684S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
