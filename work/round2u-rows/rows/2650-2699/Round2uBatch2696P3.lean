import Round2uBatch2696Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2696G144 : Budget r2696Packed 2696 r2696Den 2304 16 1 := by decide +kernel
private theorem r2696G145 : Budget r2696Packed 2696 r2696Den 2320 16 1 := by decide +kernel
private theorem r2696G146 : Budget r2696Packed 2696 r2696Den 2336 16 1 := by decide +kernel
private theorem r2696G147 : Budget r2696Packed 2696 r2696Den 2352 16 1 := by decide +kernel
private theorem r2696G148 : Budget r2696Packed 2696 r2696Den 2368 16 1 := by decide +kernel
private theorem r2696G149 : Budget r2696Packed 2696 r2696Den 2384 16 1 := by decide +kernel
private theorem r2696G150 : Budget r2696Packed 2696 r2696Den 2400 16 1 := by decide +kernel
private theorem r2696G151 : Budget r2696Packed 2696 r2696Den 2416 16 1 := by decide +kernel
private theorem r2696G152 : Budget r2696Packed 2696 r2696Den 2432 16 1 := by decide +kernel
private theorem r2696G153 : Budget r2696Packed 2696 r2696Den 2448 16 1 := by decide +kernel
private theorem r2696G154 : Budget r2696Packed 2696 r2696Den 2464 16 1 := by decide +kernel
private theorem r2696G155 : Budget r2696Packed 2696 r2696Den 2480 16 1 := by decide +kernel
private theorem r2696G156 : Budget r2696Packed 2696 r2696Den 2496 16 1 := by decide +kernel
private theorem r2696G157 : Budget r2696Packed 2696 r2696Den 2512 16 1 := by decide +kernel
private theorem r2696G158 : Budget r2696Packed 2696 r2696Den 2528 16 1 := by decide +kernel
private theorem r2696G159 : Budget r2696Packed 2696 r2696Den 2544 16 1 := by decide +kernel
private theorem r2696G160 : Budget r2696Packed 2696 r2696Den 2560 16 1 := by decide +kernel
private theorem r2696G161 : Budget r2696Packed 2696 r2696Den 2576 16 1 := by decide +kernel
private theorem r2696G162 : Budget r2696Packed 2696 r2696Den 2592 16 1 := by decide +kernel
private theorem r2696G163 : Budget r2696Packed 2696 r2696Den 2608 16 1 := by decide +kernel
private theorem r2696G164 : Budget r2696Packed 2696 r2696Den 2624 16 1 := by decide +kernel
private theorem r2696G165 : Budget r2696Packed 2696 r2696Den 2640 16 1 := by decide +kernel
private theorem r2696G166 : Budget r2696Packed 2696 r2696Den 2656 16 3 := by decide +kernel
private theorem r2696G167 : Budget r2696Packed 2696 r2696Den 2672 16 2 := by decide +kernel
private theorem r2696G168 : Budget r2696Packed 2696 r2696Den 2688 16 1 := by decide +kernel
private theorem r2696G169 : Budget r2696Packed 2696 r2696Den 2704 4 0 := by decide +kernel
private theorem r2696S2304N32 : Budget r2696Packed 2696 r2696Den 2304 32 2 := @join r2696Packed 2696 r2696Den 2304 16 16 1 1 r2696G144 r2696G145
private theorem r2696S2336N32 : Budget r2696Packed 2696 r2696Den 2336 32 2 := @join r2696Packed 2696 r2696Den 2336 16 16 1 1 r2696G146 r2696G147
private theorem r2696S2368N32 : Budget r2696Packed 2696 r2696Den 2368 32 2 := @join r2696Packed 2696 r2696Den 2368 16 16 1 1 r2696G148 r2696G149
private theorem r2696S2400N32 : Budget r2696Packed 2696 r2696Den 2400 32 2 := @join r2696Packed 2696 r2696Den 2400 16 16 1 1 r2696G150 r2696G151
private theorem r2696S2432N32 : Budget r2696Packed 2696 r2696Den 2432 32 2 := @join r2696Packed 2696 r2696Den 2432 16 16 1 1 r2696G152 r2696G153
private theorem r2696S2464N32 : Budget r2696Packed 2696 r2696Den 2464 32 2 := @join r2696Packed 2696 r2696Den 2464 16 16 1 1 r2696G154 r2696G155
private theorem r2696S2496N32 : Budget r2696Packed 2696 r2696Den 2496 32 2 := @join r2696Packed 2696 r2696Den 2496 16 16 1 1 r2696G156 r2696G157
private theorem r2696S2528N32 : Budget r2696Packed 2696 r2696Den 2528 32 2 := @join r2696Packed 2696 r2696Den 2528 16 16 1 1 r2696G158 r2696G159
private theorem r2696S2560N32 : Budget r2696Packed 2696 r2696Den 2560 32 2 := @join r2696Packed 2696 r2696Den 2560 16 16 1 1 r2696G160 r2696G161
private theorem r2696S2592N32 : Budget r2696Packed 2696 r2696Den 2592 32 2 := @join r2696Packed 2696 r2696Den 2592 16 16 1 1 r2696G162 r2696G163
private theorem r2696S2624N32 : Budget r2696Packed 2696 r2696Den 2624 32 2 := @join r2696Packed 2696 r2696Den 2624 16 16 1 1 r2696G164 r2696G165
private theorem r2696S2656N32 : Budget r2696Packed 2696 r2696Den 2656 32 5 := @join r2696Packed 2696 r2696Den 2656 16 16 3 2 r2696G166 r2696G167
private theorem r2696S2688N20 : Budget r2696Packed 2696 r2696Den 2688 20 1 := @join r2696Packed 2696 r2696Den 2688 16 4 1 0 r2696G168 r2696G169
private theorem r2696S2304N64 : Budget r2696Packed 2696 r2696Den 2304 64 4 := @join r2696Packed 2696 r2696Den 2304 32 32 2 2 r2696S2304N32 r2696S2336N32
private theorem r2696S2368N64 : Budget r2696Packed 2696 r2696Den 2368 64 4 := @join r2696Packed 2696 r2696Den 2368 32 32 2 2 r2696S2368N32 r2696S2400N32
private theorem r2696S2432N64 : Budget r2696Packed 2696 r2696Den 2432 64 4 := @join r2696Packed 2696 r2696Den 2432 32 32 2 2 r2696S2432N32 r2696S2464N32
private theorem r2696S2496N64 : Budget r2696Packed 2696 r2696Den 2496 64 4 := @join r2696Packed 2696 r2696Den 2496 32 32 2 2 r2696S2496N32 r2696S2528N32
private theorem r2696S2560N64 : Budget r2696Packed 2696 r2696Den 2560 64 4 := @join r2696Packed 2696 r2696Den 2560 32 32 2 2 r2696S2560N32 r2696S2592N32
private theorem r2696S2624N64 : Budget r2696Packed 2696 r2696Den 2624 64 7 := @join r2696Packed 2696 r2696Den 2624 32 32 2 5 r2696S2624N32 r2696S2656N32
private theorem r2696S2304N128 : Budget r2696Packed 2696 r2696Den 2304 128 8 := @join r2696Packed 2696 r2696Den 2304 64 64 4 4 r2696S2304N64 r2696S2368N64
private theorem r2696S2432N128 : Budget r2696Packed 2696 r2696Den 2432 128 8 := @join r2696Packed 2696 r2696Den 2432 64 64 4 4 r2696S2432N64 r2696S2496N64
private theorem r2696S2560N128 : Budget r2696Packed 2696 r2696Den 2560 128 11 := @join r2696Packed 2696 r2696Den 2560 64 64 4 7 r2696S2560N64 r2696S2624N64
private theorem r2696S2304N256 : Budget r2696Packed 2696 r2696Den 2304 256 16 := @join r2696Packed 2696 r2696Den 2304 128 128 8 8 r2696S2304N128 r2696S2432N128
private theorem r2696S2560N148 : Budget r2696Packed 2696 r2696Den 2560 148 12 := @join r2696Packed 2696 r2696Den 2560 128 20 11 1 r2696S2560N128 r2696S2688N20
private theorem r2696S2304N404 : Budget r2696Packed 2696 r2696Den 2304 404 28 := @join r2696Packed 2696 r2696Den 2304 256 148 16 12 r2696S2304N256 r2696S2560N148
theorem r2696Part3 : Budget r2696Packed 2696 r2696Den 2304 404 28 := r2696S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
