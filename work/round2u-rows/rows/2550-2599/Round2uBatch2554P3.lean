import Round2uBatch2554Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2554G144 : Budget r2554Packed 2554 r2554Den 2304 16 1 := by decide +kernel
private theorem r2554G145 : Budget r2554Packed 2554 r2554Den 2320 16 1 := by decide +kernel
private theorem r2554G146 : Budget r2554Packed 2554 r2554Den 2336 16 1 := by decide +kernel
private theorem r2554G147 : Budget r2554Packed 2554 r2554Den 2352 16 1 := by decide +kernel
private theorem r2554G148 : Budget r2554Packed 2554 r2554Den 2368 16 5 := by decide +kernel
private theorem r2554G149 : Budget r2554Packed 2554 r2554Den 2384 16 137 := by decide +kernel
private theorem r2554G150 : Budget r2554Packed 2554 r2554Den 2400 16 112 := by decide +kernel
private theorem r2554G151 : Budget r2554Packed 2554 r2554Den 2416 16 108 := by decide +kernel
private theorem r2554G152 : Budget r2554Packed 2554 r2554Den 2432 16 90 := by decide +kernel
private theorem r2554G153 : Budget r2554Packed 2554 r2554Den 2448 16 83 := by decide +kernel
private theorem r2554G154 : Budget r2554Packed 2554 r2554Den 2464 16 56 := by decide +kernel
private theorem r2554G155 : Budget r2554Packed 2554 r2554Den 2480 16 116 := by decide +kernel
private theorem r2554G156 : Budget r2554Packed 2554 r2554Den 2496 16 91 := by decide +kernel
private theorem r2554G157 : Budget r2554Packed 2554 r2554Den 2512 16 133 := by decide +kernel
private theorem r2554G158 : Budget r2554Packed 2554 r2554Den 2528 16 198 := by decide +kernel
private theorem r2554G159 : Budget r2554Packed 2554 r2554Den 2544 16 180 := by decide +kernel
private theorem r2554G160 : Budget r2554Packed 2554 r2554Den 2560 16 201 := by decide +kernel
private theorem r2554G161 : Budget r2554Packed 2554 r2554Den 2576 16 196 := by decide +kernel
private theorem r2554G162 : Budget r2554Packed 2554 r2554Den 2592 16 349 := by decide +kernel
private theorem r2554G163 : Budget r2554Packed 2554 r2554Den 2608 16 358 := by decide +kernel
private theorem r2554G164 : Budget r2554Packed 2554 r2554Den 2624 16 316 := by decide +kernel
private theorem r2554G165 : Budget r2554Packed 2554 r2554Den 2640 16 522 := by decide +kernel
private theorem r2554G166 : Budget r2554Packed 2554 r2554Den 2656 16 1128 := by decide +kernel
private theorem r2554G167 : Budget r2554Packed 2554 r2554Den 2672 16 938 := by decide +kernel
private theorem r2554G168 : Budget r2554Packed 2554 r2554Den 2688 16 21 := by decide +kernel
private theorem r2554G169 : Budget r2554Packed 2554 r2554Den 2704 4 0 := by decide +kernel
private theorem r2554S2304N32 : Budget r2554Packed 2554 r2554Den 2304 32 2 := @join r2554Packed 2554 r2554Den 2304 16 16 1 1 r2554G144 r2554G145
private theorem r2554S2336N32 : Budget r2554Packed 2554 r2554Den 2336 32 2 := @join r2554Packed 2554 r2554Den 2336 16 16 1 1 r2554G146 r2554G147
private theorem r2554S2368N32 : Budget r2554Packed 2554 r2554Den 2368 32 142 := @join r2554Packed 2554 r2554Den 2368 16 16 5 137 r2554G148 r2554G149
private theorem r2554S2400N32 : Budget r2554Packed 2554 r2554Den 2400 32 220 := @join r2554Packed 2554 r2554Den 2400 16 16 112 108 r2554G150 r2554G151
private theorem r2554S2432N32 : Budget r2554Packed 2554 r2554Den 2432 32 173 := @join r2554Packed 2554 r2554Den 2432 16 16 90 83 r2554G152 r2554G153
private theorem r2554S2464N32 : Budget r2554Packed 2554 r2554Den 2464 32 172 := @join r2554Packed 2554 r2554Den 2464 16 16 56 116 r2554G154 r2554G155
private theorem r2554S2496N32 : Budget r2554Packed 2554 r2554Den 2496 32 224 := @join r2554Packed 2554 r2554Den 2496 16 16 91 133 r2554G156 r2554G157
private theorem r2554S2528N32 : Budget r2554Packed 2554 r2554Den 2528 32 378 := @join r2554Packed 2554 r2554Den 2528 16 16 198 180 r2554G158 r2554G159
private theorem r2554S2560N32 : Budget r2554Packed 2554 r2554Den 2560 32 397 := @join r2554Packed 2554 r2554Den 2560 16 16 201 196 r2554G160 r2554G161
private theorem r2554S2592N32 : Budget r2554Packed 2554 r2554Den 2592 32 707 := @join r2554Packed 2554 r2554Den 2592 16 16 349 358 r2554G162 r2554G163
private theorem r2554S2624N32 : Budget r2554Packed 2554 r2554Den 2624 32 838 := @join r2554Packed 2554 r2554Den 2624 16 16 316 522 r2554G164 r2554G165
private theorem r2554S2656N32 : Budget r2554Packed 2554 r2554Den 2656 32 2066 := @join r2554Packed 2554 r2554Den 2656 16 16 1128 938 r2554G166 r2554G167
private theorem r2554S2688N20 : Budget r2554Packed 2554 r2554Den 2688 20 21 := @join r2554Packed 2554 r2554Den 2688 16 4 21 0 r2554G168 r2554G169
private theorem r2554S2304N64 : Budget r2554Packed 2554 r2554Den 2304 64 4 := @join r2554Packed 2554 r2554Den 2304 32 32 2 2 r2554S2304N32 r2554S2336N32
private theorem r2554S2368N64 : Budget r2554Packed 2554 r2554Den 2368 64 362 := @join r2554Packed 2554 r2554Den 2368 32 32 142 220 r2554S2368N32 r2554S2400N32
private theorem r2554S2432N64 : Budget r2554Packed 2554 r2554Den 2432 64 345 := @join r2554Packed 2554 r2554Den 2432 32 32 173 172 r2554S2432N32 r2554S2464N32
private theorem r2554S2496N64 : Budget r2554Packed 2554 r2554Den 2496 64 602 := @join r2554Packed 2554 r2554Den 2496 32 32 224 378 r2554S2496N32 r2554S2528N32
private theorem r2554S2560N64 : Budget r2554Packed 2554 r2554Den 2560 64 1104 := @join r2554Packed 2554 r2554Den 2560 32 32 397 707 r2554S2560N32 r2554S2592N32
private theorem r2554S2624N64 : Budget r2554Packed 2554 r2554Den 2624 64 2904 := @join r2554Packed 2554 r2554Den 2624 32 32 838 2066 r2554S2624N32 r2554S2656N32
private theorem r2554S2304N128 : Budget r2554Packed 2554 r2554Den 2304 128 366 := @join r2554Packed 2554 r2554Den 2304 64 64 4 362 r2554S2304N64 r2554S2368N64
private theorem r2554S2432N128 : Budget r2554Packed 2554 r2554Den 2432 128 947 := @join r2554Packed 2554 r2554Den 2432 64 64 345 602 r2554S2432N64 r2554S2496N64
private theorem r2554S2560N128 : Budget r2554Packed 2554 r2554Den 2560 128 4008 := @join r2554Packed 2554 r2554Den 2560 64 64 1104 2904 r2554S2560N64 r2554S2624N64
private theorem r2554S2304N256 : Budget r2554Packed 2554 r2554Den 2304 256 1313 := @join r2554Packed 2554 r2554Den 2304 128 128 366 947 r2554S2304N128 r2554S2432N128
private theorem r2554S2560N148 : Budget r2554Packed 2554 r2554Den 2560 148 4029 := @join r2554Packed 2554 r2554Den 2560 128 20 4008 21 r2554S2560N128 r2554S2688N20
private theorem r2554S2304N404 : Budget r2554Packed 2554 r2554Den 2304 404 5342 := @join r2554Packed 2554 r2554Den 2304 256 148 1313 4029 r2554S2304N256 r2554S2560N148
theorem r2554Part3 : Budget r2554Packed 2554 r2554Den 2304 404 5342 := r2554S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
