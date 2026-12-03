import Round2uBatch0388Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0388G144 : Budget r0388Packed 388 r0388Den 2304 16 1 := by decide +kernel
private theorem r0388G145 : Budget r0388Packed 388 r0388Den 2320 16 1 := by decide +kernel
private theorem r0388G146 : Budget r0388Packed 388 r0388Den 2336 16 1 := by decide +kernel
private theorem r0388G147 : Budget r0388Packed 388 r0388Den 2352 16 1 := by decide +kernel
private theorem r0388G148 : Budget r0388Packed 388 r0388Den 2368 16 1 := by decide +kernel
private theorem r0388G149 : Budget r0388Packed 388 r0388Den 2384 16 1 := by decide +kernel
private theorem r0388G150 : Budget r0388Packed 388 r0388Den 2400 16 1 := by decide +kernel
private theorem r0388G151 : Budget r0388Packed 388 r0388Den 2416 16 1 := by decide +kernel
private theorem r0388G152 : Budget r0388Packed 388 r0388Den 2432 16 1 := by decide +kernel
private theorem r0388G153 : Budget r0388Packed 388 r0388Den 2448 16 1 := by decide +kernel
private theorem r0388G154 : Budget r0388Packed 388 r0388Den 2464 16 1 := by decide +kernel
private theorem r0388G155 : Budget r0388Packed 388 r0388Den 2480 16 1 := by decide +kernel
private theorem r0388G156 : Budget r0388Packed 388 r0388Den 2496 16 1 := by decide +kernel
private theorem r0388G157 : Budget r0388Packed 388 r0388Den 2512 16 1 := by decide +kernel
private theorem r0388G158 : Budget r0388Packed 388 r0388Den 2528 16 1 := by decide +kernel
private theorem r0388G159 : Budget r0388Packed 388 r0388Den 2544 16 1 := by decide +kernel
private theorem r0388G160 : Budget r0388Packed 388 r0388Den 2560 16 1 := by decide +kernel
private theorem r0388G161 : Budget r0388Packed 388 r0388Den 2576 16 1 := by decide +kernel
private theorem r0388G162 : Budget r0388Packed 388 r0388Den 2592 16 1 := by decide +kernel
private theorem r0388G163 : Budget r0388Packed 388 r0388Den 2608 16 1 := by decide +kernel
private theorem r0388G164 : Budget r0388Packed 388 r0388Den 2624 16 1 := by decide +kernel
private theorem r0388G165 : Budget r0388Packed 388 r0388Den 2640 16 1 := by decide +kernel
private theorem r0388G166 : Budget r0388Packed 388 r0388Den 2656 16 1 := by decide +kernel
private theorem r0388G167 : Budget r0388Packed 388 r0388Den 2672 16 1 := by decide +kernel
private theorem r0388G168 : Budget r0388Packed 388 r0388Den 2688 16 1 := by decide +kernel
private theorem r0388G169 : Budget r0388Packed 388 r0388Den 2704 4 0 := by decide +kernel
private theorem r0388S2304N32 : Budget r0388Packed 388 r0388Den 2304 32 2 := @join r0388Packed 388 r0388Den 2304 16 16 1 1 r0388G144 r0388G145
private theorem r0388S2336N32 : Budget r0388Packed 388 r0388Den 2336 32 2 := @join r0388Packed 388 r0388Den 2336 16 16 1 1 r0388G146 r0388G147
private theorem r0388S2368N32 : Budget r0388Packed 388 r0388Den 2368 32 2 := @join r0388Packed 388 r0388Den 2368 16 16 1 1 r0388G148 r0388G149
private theorem r0388S2400N32 : Budget r0388Packed 388 r0388Den 2400 32 2 := @join r0388Packed 388 r0388Den 2400 16 16 1 1 r0388G150 r0388G151
private theorem r0388S2432N32 : Budget r0388Packed 388 r0388Den 2432 32 2 := @join r0388Packed 388 r0388Den 2432 16 16 1 1 r0388G152 r0388G153
private theorem r0388S2464N32 : Budget r0388Packed 388 r0388Den 2464 32 2 := @join r0388Packed 388 r0388Den 2464 16 16 1 1 r0388G154 r0388G155
private theorem r0388S2496N32 : Budget r0388Packed 388 r0388Den 2496 32 2 := @join r0388Packed 388 r0388Den 2496 16 16 1 1 r0388G156 r0388G157
private theorem r0388S2528N32 : Budget r0388Packed 388 r0388Den 2528 32 2 := @join r0388Packed 388 r0388Den 2528 16 16 1 1 r0388G158 r0388G159
private theorem r0388S2560N32 : Budget r0388Packed 388 r0388Den 2560 32 2 := @join r0388Packed 388 r0388Den 2560 16 16 1 1 r0388G160 r0388G161
private theorem r0388S2592N32 : Budget r0388Packed 388 r0388Den 2592 32 2 := @join r0388Packed 388 r0388Den 2592 16 16 1 1 r0388G162 r0388G163
private theorem r0388S2624N32 : Budget r0388Packed 388 r0388Den 2624 32 2 := @join r0388Packed 388 r0388Den 2624 16 16 1 1 r0388G164 r0388G165
private theorem r0388S2656N32 : Budget r0388Packed 388 r0388Den 2656 32 2 := @join r0388Packed 388 r0388Den 2656 16 16 1 1 r0388G166 r0388G167
private theorem r0388S2688N20 : Budget r0388Packed 388 r0388Den 2688 20 1 := @join r0388Packed 388 r0388Den 2688 16 4 1 0 r0388G168 r0388G169
private theorem r0388S2304N64 : Budget r0388Packed 388 r0388Den 2304 64 4 := @join r0388Packed 388 r0388Den 2304 32 32 2 2 r0388S2304N32 r0388S2336N32
private theorem r0388S2368N64 : Budget r0388Packed 388 r0388Den 2368 64 4 := @join r0388Packed 388 r0388Den 2368 32 32 2 2 r0388S2368N32 r0388S2400N32
private theorem r0388S2432N64 : Budget r0388Packed 388 r0388Den 2432 64 4 := @join r0388Packed 388 r0388Den 2432 32 32 2 2 r0388S2432N32 r0388S2464N32
private theorem r0388S2496N64 : Budget r0388Packed 388 r0388Den 2496 64 4 := @join r0388Packed 388 r0388Den 2496 32 32 2 2 r0388S2496N32 r0388S2528N32
private theorem r0388S2560N64 : Budget r0388Packed 388 r0388Den 2560 64 4 := @join r0388Packed 388 r0388Den 2560 32 32 2 2 r0388S2560N32 r0388S2592N32
private theorem r0388S2624N64 : Budget r0388Packed 388 r0388Den 2624 64 4 := @join r0388Packed 388 r0388Den 2624 32 32 2 2 r0388S2624N32 r0388S2656N32
private theorem r0388S2304N128 : Budget r0388Packed 388 r0388Den 2304 128 8 := @join r0388Packed 388 r0388Den 2304 64 64 4 4 r0388S2304N64 r0388S2368N64
private theorem r0388S2432N128 : Budget r0388Packed 388 r0388Den 2432 128 8 := @join r0388Packed 388 r0388Den 2432 64 64 4 4 r0388S2432N64 r0388S2496N64
private theorem r0388S2560N128 : Budget r0388Packed 388 r0388Den 2560 128 8 := @join r0388Packed 388 r0388Den 2560 64 64 4 4 r0388S2560N64 r0388S2624N64
private theorem r0388S2304N256 : Budget r0388Packed 388 r0388Den 2304 256 16 := @join r0388Packed 388 r0388Den 2304 128 128 8 8 r0388S2304N128 r0388S2432N128
private theorem r0388S2560N148 : Budget r0388Packed 388 r0388Den 2560 148 9 := @join r0388Packed 388 r0388Den 2560 128 20 8 1 r0388S2560N128 r0388S2688N20
private theorem r0388S2304N404 : Budget r0388Packed 388 r0388Den 2304 404 25 := @join r0388Packed 388 r0388Den 2304 256 148 16 9 r0388S2304N256 r0388S2560N148
theorem r0388Part3 : Budget r0388Packed 388 r0388Den 2304 404 25 := r0388S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
