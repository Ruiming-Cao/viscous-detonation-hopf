import Round2uBatch2647Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2647G144 : Budget r2647Packed 2647 r2647Den 2304 16 1 := by decide +kernel
private theorem r2647G145 : Budget r2647Packed 2647 r2647Den 2320 16 1 := by decide +kernel
private theorem r2647G146 : Budget r2647Packed 2647 r2647Den 2336 16 1 := by decide +kernel
private theorem r2647G147 : Budget r2647Packed 2647 r2647Den 2352 16 1 := by decide +kernel
private theorem r2647G148 : Budget r2647Packed 2647 r2647Den 2368 16 1 := by decide +kernel
private theorem r2647G149 : Budget r2647Packed 2647 r2647Den 2384 16 21 := by decide +kernel
private theorem r2647G150 : Budget r2647Packed 2647 r2647Den 2400 16 13 := by decide +kernel
private theorem r2647G151 : Budget r2647Packed 2647 r2647Den 2416 16 13 := by decide +kernel
private theorem r2647G152 : Budget r2647Packed 2647 r2647Den 2432 16 8 := by decide +kernel
private theorem r2647G153 : Budget r2647Packed 2647 r2647Den 2448 16 12 := by decide +kernel
private theorem r2647G154 : Budget r2647Packed 2647 r2647Den 2464 16 8 := by decide +kernel
private theorem r2647G155 : Budget r2647Packed 2647 r2647Den 2480 16 9 := by decide +kernel
private theorem r2647G156 : Budget r2647Packed 2647 r2647Den 2496 16 11 := by decide +kernel
private theorem r2647G157 : Budget r2647Packed 2647 r2647Den 2512 16 8 := by decide +kernel
private theorem r2647G158 : Budget r2647Packed 2647 r2647Den 2528 16 8 := by decide +kernel
private theorem r2647G159 : Budget r2647Packed 2647 r2647Den 2544 16 17 := by decide +kernel
private theorem r2647G160 : Budget r2647Packed 2647 r2647Den 2560 16 43 := by decide +kernel
private theorem r2647G161 : Budget r2647Packed 2647 r2647Den 2576 16 90 := by decide +kernel
private theorem r2647G162 : Budget r2647Packed 2647 r2647Den 2592 16 119 := by decide +kernel
private theorem r2647G163 : Budget r2647Packed 2647 r2647Den 2608 16 183 := by decide +kernel
private theorem r2647G164 : Budget r2647Packed 2647 r2647Den 2624 16 147 := by decide +kernel
private theorem r2647G165 : Budget r2647Packed 2647 r2647Den 2640 16 141 := by decide +kernel
private theorem r2647G166 : Budget r2647Packed 2647 r2647Den 2656 16 80 := by decide +kernel
private theorem r2647G167 : Budget r2647Packed 2647 r2647Den 2672 16 135 := by decide +kernel
private theorem r2647G168 : Budget r2647Packed 2647 r2647Den 2688 16 2 := by decide +kernel
private theorem r2647G169 : Budget r2647Packed 2647 r2647Den 2704 4 0 := by decide +kernel
private theorem r2647S2304N32 : Budget r2647Packed 2647 r2647Den 2304 32 2 := @join r2647Packed 2647 r2647Den 2304 16 16 1 1 r2647G144 r2647G145
private theorem r2647S2336N32 : Budget r2647Packed 2647 r2647Den 2336 32 2 := @join r2647Packed 2647 r2647Den 2336 16 16 1 1 r2647G146 r2647G147
private theorem r2647S2368N32 : Budget r2647Packed 2647 r2647Den 2368 32 22 := @join r2647Packed 2647 r2647Den 2368 16 16 1 21 r2647G148 r2647G149
private theorem r2647S2400N32 : Budget r2647Packed 2647 r2647Den 2400 32 26 := @join r2647Packed 2647 r2647Den 2400 16 16 13 13 r2647G150 r2647G151
private theorem r2647S2432N32 : Budget r2647Packed 2647 r2647Den 2432 32 20 := @join r2647Packed 2647 r2647Den 2432 16 16 8 12 r2647G152 r2647G153
private theorem r2647S2464N32 : Budget r2647Packed 2647 r2647Den 2464 32 17 := @join r2647Packed 2647 r2647Den 2464 16 16 8 9 r2647G154 r2647G155
private theorem r2647S2496N32 : Budget r2647Packed 2647 r2647Den 2496 32 19 := @join r2647Packed 2647 r2647Den 2496 16 16 11 8 r2647G156 r2647G157
private theorem r2647S2528N32 : Budget r2647Packed 2647 r2647Den 2528 32 25 := @join r2647Packed 2647 r2647Den 2528 16 16 8 17 r2647G158 r2647G159
private theorem r2647S2560N32 : Budget r2647Packed 2647 r2647Den 2560 32 133 := @join r2647Packed 2647 r2647Den 2560 16 16 43 90 r2647G160 r2647G161
private theorem r2647S2592N32 : Budget r2647Packed 2647 r2647Den 2592 32 302 := @join r2647Packed 2647 r2647Den 2592 16 16 119 183 r2647G162 r2647G163
private theorem r2647S2624N32 : Budget r2647Packed 2647 r2647Den 2624 32 288 := @join r2647Packed 2647 r2647Den 2624 16 16 147 141 r2647G164 r2647G165
private theorem r2647S2656N32 : Budget r2647Packed 2647 r2647Den 2656 32 215 := @join r2647Packed 2647 r2647Den 2656 16 16 80 135 r2647G166 r2647G167
private theorem r2647S2688N20 : Budget r2647Packed 2647 r2647Den 2688 20 2 := @join r2647Packed 2647 r2647Den 2688 16 4 2 0 r2647G168 r2647G169
private theorem r2647S2304N64 : Budget r2647Packed 2647 r2647Den 2304 64 4 := @join r2647Packed 2647 r2647Den 2304 32 32 2 2 r2647S2304N32 r2647S2336N32
private theorem r2647S2368N64 : Budget r2647Packed 2647 r2647Den 2368 64 48 := @join r2647Packed 2647 r2647Den 2368 32 32 22 26 r2647S2368N32 r2647S2400N32
private theorem r2647S2432N64 : Budget r2647Packed 2647 r2647Den 2432 64 37 := @join r2647Packed 2647 r2647Den 2432 32 32 20 17 r2647S2432N32 r2647S2464N32
private theorem r2647S2496N64 : Budget r2647Packed 2647 r2647Den 2496 64 44 := @join r2647Packed 2647 r2647Den 2496 32 32 19 25 r2647S2496N32 r2647S2528N32
private theorem r2647S2560N64 : Budget r2647Packed 2647 r2647Den 2560 64 435 := @join r2647Packed 2647 r2647Den 2560 32 32 133 302 r2647S2560N32 r2647S2592N32
private theorem r2647S2624N64 : Budget r2647Packed 2647 r2647Den 2624 64 503 := @join r2647Packed 2647 r2647Den 2624 32 32 288 215 r2647S2624N32 r2647S2656N32
private theorem r2647S2304N128 : Budget r2647Packed 2647 r2647Den 2304 128 52 := @join r2647Packed 2647 r2647Den 2304 64 64 4 48 r2647S2304N64 r2647S2368N64
private theorem r2647S2432N128 : Budget r2647Packed 2647 r2647Den 2432 128 81 := @join r2647Packed 2647 r2647Den 2432 64 64 37 44 r2647S2432N64 r2647S2496N64
private theorem r2647S2560N128 : Budget r2647Packed 2647 r2647Den 2560 128 938 := @join r2647Packed 2647 r2647Den 2560 64 64 435 503 r2647S2560N64 r2647S2624N64
private theorem r2647S2304N256 : Budget r2647Packed 2647 r2647Den 2304 256 133 := @join r2647Packed 2647 r2647Den 2304 128 128 52 81 r2647S2304N128 r2647S2432N128
private theorem r2647S2560N148 : Budget r2647Packed 2647 r2647Den 2560 148 940 := @join r2647Packed 2647 r2647Den 2560 128 20 938 2 r2647S2560N128 r2647S2688N20
private theorem r2647S2304N404 : Budget r2647Packed 2647 r2647Den 2304 404 1073 := @join r2647Packed 2647 r2647Den 2304 256 148 133 940 r2647S2304N256 r2647S2560N148
theorem r2647Part3 : Budget r2647Packed 2647 r2647Den 2304 404 1073 := r2647S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
