import Round2uBatch2255Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2255G144 : Budget r2255Packed 2255 r2255Den 2304 16 4 := by decide +kernel
private theorem r2255G145 : Budget r2255Packed 2255 r2255Den 2320 16 3 := by decide +kernel
private theorem r2255G146 : Budget r2255Packed 2255 r2255Den 2336 16 1 := by decide +kernel
private theorem r2255G147 : Budget r2255Packed 2255 r2255Den 2352 16 1 := by decide +kernel
private theorem r2255G148 : Budget r2255Packed 2255 r2255Den 2368 16 1 := by decide +kernel
private theorem r2255G149 : Budget r2255Packed 2255 r2255Den 2384 16 1 := by decide +kernel
private theorem r2255G150 : Budget r2255Packed 2255 r2255Den 2400 16 1 := by decide +kernel
private theorem r2255G151 : Budget r2255Packed 2255 r2255Den 2416 16 1 := by decide +kernel
private theorem r2255G152 : Budget r2255Packed 2255 r2255Den 2432 16 1 := by decide +kernel
private theorem r2255G153 : Budget r2255Packed 2255 r2255Den 2448 16 1 := by decide +kernel
private theorem r2255G154 : Budget r2255Packed 2255 r2255Den 2464 16 1 := by decide +kernel
private theorem r2255G155 : Budget r2255Packed 2255 r2255Den 2480 16 1 := by decide +kernel
private theorem r2255G156 : Budget r2255Packed 2255 r2255Den 2496 16 1 := by decide +kernel
private theorem r2255G157 : Budget r2255Packed 2255 r2255Den 2512 16 1 := by decide +kernel
private theorem r2255G158 : Budget r2255Packed 2255 r2255Den 2528 16 1 := by decide +kernel
private theorem r2255G159 : Budget r2255Packed 2255 r2255Den 2544 16 1 := by decide +kernel
private theorem r2255G160 : Budget r2255Packed 2255 r2255Den 2560 16 1 := by decide +kernel
private theorem r2255G161 : Budget r2255Packed 2255 r2255Den 2576 16 1 := by decide +kernel
private theorem r2255G162 : Budget r2255Packed 2255 r2255Den 2592 16 1 := by decide +kernel
private theorem r2255G163 : Budget r2255Packed 2255 r2255Den 2608 16 1 := by decide +kernel
private theorem r2255G164 : Budget r2255Packed 2255 r2255Den 2624 16 2 := by decide +kernel
private theorem r2255G165 : Budget r2255Packed 2255 r2255Den 2640 16 3 := by decide +kernel
private theorem r2255G166 : Budget r2255Packed 2255 r2255Den 2656 16 2 := by decide +kernel
private theorem r2255G167 : Budget r2255Packed 2255 r2255Den 2672 16 2 := by decide +kernel
private theorem r2255G168 : Budget r2255Packed 2255 r2255Den 2688 16 1 := by decide +kernel
private theorem r2255G169 : Budget r2255Packed 2255 r2255Den 2704 4 0 := by decide +kernel
private theorem r2255S2304N32 : Budget r2255Packed 2255 r2255Den 2304 32 7 := @join r2255Packed 2255 r2255Den 2304 16 16 4 3 r2255G144 r2255G145
private theorem r2255S2336N32 : Budget r2255Packed 2255 r2255Den 2336 32 2 := @join r2255Packed 2255 r2255Den 2336 16 16 1 1 r2255G146 r2255G147
private theorem r2255S2368N32 : Budget r2255Packed 2255 r2255Den 2368 32 2 := @join r2255Packed 2255 r2255Den 2368 16 16 1 1 r2255G148 r2255G149
private theorem r2255S2400N32 : Budget r2255Packed 2255 r2255Den 2400 32 2 := @join r2255Packed 2255 r2255Den 2400 16 16 1 1 r2255G150 r2255G151
private theorem r2255S2432N32 : Budget r2255Packed 2255 r2255Den 2432 32 2 := @join r2255Packed 2255 r2255Den 2432 16 16 1 1 r2255G152 r2255G153
private theorem r2255S2464N32 : Budget r2255Packed 2255 r2255Den 2464 32 2 := @join r2255Packed 2255 r2255Den 2464 16 16 1 1 r2255G154 r2255G155
private theorem r2255S2496N32 : Budget r2255Packed 2255 r2255Den 2496 32 2 := @join r2255Packed 2255 r2255Den 2496 16 16 1 1 r2255G156 r2255G157
private theorem r2255S2528N32 : Budget r2255Packed 2255 r2255Den 2528 32 2 := @join r2255Packed 2255 r2255Den 2528 16 16 1 1 r2255G158 r2255G159
private theorem r2255S2560N32 : Budget r2255Packed 2255 r2255Den 2560 32 2 := @join r2255Packed 2255 r2255Den 2560 16 16 1 1 r2255G160 r2255G161
private theorem r2255S2592N32 : Budget r2255Packed 2255 r2255Den 2592 32 2 := @join r2255Packed 2255 r2255Den 2592 16 16 1 1 r2255G162 r2255G163
private theorem r2255S2624N32 : Budget r2255Packed 2255 r2255Den 2624 32 5 := @join r2255Packed 2255 r2255Den 2624 16 16 2 3 r2255G164 r2255G165
private theorem r2255S2656N32 : Budget r2255Packed 2255 r2255Den 2656 32 4 := @join r2255Packed 2255 r2255Den 2656 16 16 2 2 r2255G166 r2255G167
private theorem r2255S2688N20 : Budget r2255Packed 2255 r2255Den 2688 20 1 := @join r2255Packed 2255 r2255Den 2688 16 4 1 0 r2255G168 r2255G169
private theorem r2255S2304N64 : Budget r2255Packed 2255 r2255Den 2304 64 9 := @join r2255Packed 2255 r2255Den 2304 32 32 7 2 r2255S2304N32 r2255S2336N32
private theorem r2255S2368N64 : Budget r2255Packed 2255 r2255Den 2368 64 4 := @join r2255Packed 2255 r2255Den 2368 32 32 2 2 r2255S2368N32 r2255S2400N32
private theorem r2255S2432N64 : Budget r2255Packed 2255 r2255Den 2432 64 4 := @join r2255Packed 2255 r2255Den 2432 32 32 2 2 r2255S2432N32 r2255S2464N32
private theorem r2255S2496N64 : Budget r2255Packed 2255 r2255Den 2496 64 4 := @join r2255Packed 2255 r2255Den 2496 32 32 2 2 r2255S2496N32 r2255S2528N32
private theorem r2255S2560N64 : Budget r2255Packed 2255 r2255Den 2560 64 4 := @join r2255Packed 2255 r2255Den 2560 32 32 2 2 r2255S2560N32 r2255S2592N32
private theorem r2255S2624N64 : Budget r2255Packed 2255 r2255Den 2624 64 9 := @join r2255Packed 2255 r2255Den 2624 32 32 5 4 r2255S2624N32 r2255S2656N32
private theorem r2255S2304N128 : Budget r2255Packed 2255 r2255Den 2304 128 13 := @join r2255Packed 2255 r2255Den 2304 64 64 9 4 r2255S2304N64 r2255S2368N64
private theorem r2255S2432N128 : Budget r2255Packed 2255 r2255Den 2432 128 8 := @join r2255Packed 2255 r2255Den 2432 64 64 4 4 r2255S2432N64 r2255S2496N64
private theorem r2255S2560N128 : Budget r2255Packed 2255 r2255Den 2560 128 13 := @join r2255Packed 2255 r2255Den 2560 64 64 4 9 r2255S2560N64 r2255S2624N64
private theorem r2255S2304N256 : Budget r2255Packed 2255 r2255Den 2304 256 21 := @join r2255Packed 2255 r2255Den 2304 128 128 13 8 r2255S2304N128 r2255S2432N128
private theorem r2255S2560N148 : Budget r2255Packed 2255 r2255Den 2560 148 14 := @join r2255Packed 2255 r2255Den 2560 128 20 13 1 r2255S2560N128 r2255S2688N20
private theorem r2255S2304N404 : Budget r2255Packed 2255 r2255Den 2304 404 35 := @join r2255Packed 2255 r2255Den 2304 256 148 21 14 r2255S2304N256 r2255S2560N148
theorem r2255Part3 : Budget r2255Packed 2255 r2255Den 2304 404 35 := r2255S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
