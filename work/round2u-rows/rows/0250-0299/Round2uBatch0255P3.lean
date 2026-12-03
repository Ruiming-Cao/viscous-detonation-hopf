import Round2uBatch0255Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0255G144 : Budget r0255Packed 255 r0255Den 2304 16 1 := by decide +kernel
private theorem r0255G145 : Budget r0255Packed 255 r0255Den 2320 16 1 := by decide +kernel
private theorem r0255G146 : Budget r0255Packed 255 r0255Den 2336 16 1 := by decide +kernel
private theorem r0255G147 : Budget r0255Packed 255 r0255Den 2352 16 1 := by decide +kernel
private theorem r0255G148 : Budget r0255Packed 255 r0255Den 2368 16 1 := by decide +kernel
private theorem r0255G149 : Budget r0255Packed 255 r0255Den 2384 16 1 := by decide +kernel
private theorem r0255G150 : Budget r0255Packed 255 r0255Den 2400 16 1 := by decide +kernel
private theorem r0255G151 : Budget r0255Packed 255 r0255Den 2416 16 1 := by decide +kernel
private theorem r0255G152 : Budget r0255Packed 255 r0255Den 2432 16 1 := by decide +kernel
private theorem r0255G153 : Budget r0255Packed 255 r0255Den 2448 16 1 := by decide +kernel
private theorem r0255G154 : Budget r0255Packed 255 r0255Den 2464 16 1 := by decide +kernel
private theorem r0255G155 : Budget r0255Packed 255 r0255Den 2480 16 1 := by decide +kernel
private theorem r0255G156 : Budget r0255Packed 255 r0255Den 2496 16 1 := by decide +kernel
private theorem r0255G157 : Budget r0255Packed 255 r0255Den 2512 16 1 := by decide +kernel
private theorem r0255G158 : Budget r0255Packed 255 r0255Den 2528 16 1 := by decide +kernel
private theorem r0255G159 : Budget r0255Packed 255 r0255Den 2544 16 1 := by decide +kernel
private theorem r0255G160 : Budget r0255Packed 255 r0255Den 2560 16 1 := by decide +kernel
private theorem r0255G161 : Budget r0255Packed 255 r0255Den 2576 16 1 := by decide +kernel
private theorem r0255G162 : Budget r0255Packed 255 r0255Den 2592 16 1 := by decide +kernel
private theorem r0255G163 : Budget r0255Packed 255 r0255Den 2608 16 1 := by decide +kernel
private theorem r0255G164 : Budget r0255Packed 255 r0255Den 2624 16 1 := by decide +kernel
private theorem r0255G165 : Budget r0255Packed 255 r0255Den 2640 16 1 := by decide +kernel
private theorem r0255G166 : Budget r0255Packed 255 r0255Den 2656 16 1 := by decide +kernel
private theorem r0255G167 : Budget r0255Packed 255 r0255Den 2672 16 1 := by decide +kernel
private theorem r0255G168 : Budget r0255Packed 255 r0255Den 2688 16 1 := by decide +kernel
private theorem r0255G169 : Budget r0255Packed 255 r0255Den 2704 4 0 := by decide +kernel
private theorem r0255S2304N32 : Budget r0255Packed 255 r0255Den 2304 32 2 := @join r0255Packed 255 r0255Den 2304 16 16 1 1 r0255G144 r0255G145
private theorem r0255S2336N32 : Budget r0255Packed 255 r0255Den 2336 32 2 := @join r0255Packed 255 r0255Den 2336 16 16 1 1 r0255G146 r0255G147
private theorem r0255S2368N32 : Budget r0255Packed 255 r0255Den 2368 32 2 := @join r0255Packed 255 r0255Den 2368 16 16 1 1 r0255G148 r0255G149
private theorem r0255S2400N32 : Budget r0255Packed 255 r0255Den 2400 32 2 := @join r0255Packed 255 r0255Den 2400 16 16 1 1 r0255G150 r0255G151
private theorem r0255S2432N32 : Budget r0255Packed 255 r0255Den 2432 32 2 := @join r0255Packed 255 r0255Den 2432 16 16 1 1 r0255G152 r0255G153
private theorem r0255S2464N32 : Budget r0255Packed 255 r0255Den 2464 32 2 := @join r0255Packed 255 r0255Den 2464 16 16 1 1 r0255G154 r0255G155
private theorem r0255S2496N32 : Budget r0255Packed 255 r0255Den 2496 32 2 := @join r0255Packed 255 r0255Den 2496 16 16 1 1 r0255G156 r0255G157
private theorem r0255S2528N32 : Budget r0255Packed 255 r0255Den 2528 32 2 := @join r0255Packed 255 r0255Den 2528 16 16 1 1 r0255G158 r0255G159
private theorem r0255S2560N32 : Budget r0255Packed 255 r0255Den 2560 32 2 := @join r0255Packed 255 r0255Den 2560 16 16 1 1 r0255G160 r0255G161
private theorem r0255S2592N32 : Budget r0255Packed 255 r0255Den 2592 32 2 := @join r0255Packed 255 r0255Den 2592 16 16 1 1 r0255G162 r0255G163
private theorem r0255S2624N32 : Budget r0255Packed 255 r0255Den 2624 32 2 := @join r0255Packed 255 r0255Den 2624 16 16 1 1 r0255G164 r0255G165
private theorem r0255S2656N32 : Budget r0255Packed 255 r0255Den 2656 32 2 := @join r0255Packed 255 r0255Den 2656 16 16 1 1 r0255G166 r0255G167
private theorem r0255S2688N20 : Budget r0255Packed 255 r0255Den 2688 20 1 := @join r0255Packed 255 r0255Den 2688 16 4 1 0 r0255G168 r0255G169
private theorem r0255S2304N64 : Budget r0255Packed 255 r0255Den 2304 64 4 := @join r0255Packed 255 r0255Den 2304 32 32 2 2 r0255S2304N32 r0255S2336N32
private theorem r0255S2368N64 : Budget r0255Packed 255 r0255Den 2368 64 4 := @join r0255Packed 255 r0255Den 2368 32 32 2 2 r0255S2368N32 r0255S2400N32
private theorem r0255S2432N64 : Budget r0255Packed 255 r0255Den 2432 64 4 := @join r0255Packed 255 r0255Den 2432 32 32 2 2 r0255S2432N32 r0255S2464N32
private theorem r0255S2496N64 : Budget r0255Packed 255 r0255Den 2496 64 4 := @join r0255Packed 255 r0255Den 2496 32 32 2 2 r0255S2496N32 r0255S2528N32
private theorem r0255S2560N64 : Budget r0255Packed 255 r0255Den 2560 64 4 := @join r0255Packed 255 r0255Den 2560 32 32 2 2 r0255S2560N32 r0255S2592N32
private theorem r0255S2624N64 : Budget r0255Packed 255 r0255Den 2624 64 4 := @join r0255Packed 255 r0255Den 2624 32 32 2 2 r0255S2624N32 r0255S2656N32
private theorem r0255S2304N128 : Budget r0255Packed 255 r0255Den 2304 128 8 := @join r0255Packed 255 r0255Den 2304 64 64 4 4 r0255S2304N64 r0255S2368N64
private theorem r0255S2432N128 : Budget r0255Packed 255 r0255Den 2432 128 8 := @join r0255Packed 255 r0255Den 2432 64 64 4 4 r0255S2432N64 r0255S2496N64
private theorem r0255S2560N128 : Budget r0255Packed 255 r0255Den 2560 128 8 := @join r0255Packed 255 r0255Den 2560 64 64 4 4 r0255S2560N64 r0255S2624N64
private theorem r0255S2304N256 : Budget r0255Packed 255 r0255Den 2304 256 16 := @join r0255Packed 255 r0255Den 2304 128 128 8 8 r0255S2304N128 r0255S2432N128
private theorem r0255S2560N148 : Budget r0255Packed 255 r0255Den 2560 148 9 := @join r0255Packed 255 r0255Den 2560 128 20 8 1 r0255S2560N128 r0255S2688N20
private theorem r0255S2304N404 : Budget r0255Packed 255 r0255Den 2304 404 25 := @join r0255Packed 255 r0255Den 2304 256 148 16 9 r0255S2304N256 r0255S2560N148
theorem r0255Part3 : Budget r0255Packed 255 r0255Den 2304 404 25 := r0255S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
