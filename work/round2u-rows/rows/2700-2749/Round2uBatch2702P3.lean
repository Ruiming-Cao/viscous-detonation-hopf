import Round2uBatch2702Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2702G144 : Budget r2702Packed 2702 r2702Den 2304 16 1 := by decide +kernel
private theorem r2702G145 : Budget r2702Packed 2702 r2702Den 2320 16 1 := by decide +kernel
private theorem r2702G146 : Budget r2702Packed 2702 r2702Den 2336 16 1 := by decide +kernel
private theorem r2702G147 : Budget r2702Packed 2702 r2702Den 2352 16 1 := by decide +kernel
private theorem r2702G148 : Budget r2702Packed 2702 r2702Den 2368 16 1 := by decide +kernel
private theorem r2702G149 : Budget r2702Packed 2702 r2702Den 2384 16 1 := by decide +kernel
private theorem r2702G150 : Budget r2702Packed 2702 r2702Den 2400 16 1 := by decide +kernel
private theorem r2702G151 : Budget r2702Packed 2702 r2702Den 2416 16 1 := by decide +kernel
private theorem r2702G152 : Budget r2702Packed 2702 r2702Den 2432 16 1 := by decide +kernel
private theorem r2702G153 : Budget r2702Packed 2702 r2702Den 2448 16 1 := by decide +kernel
private theorem r2702G154 : Budget r2702Packed 2702 r2702Den 2464 16 1 := by decide +kernel
private theorem r2702G155 : Budget r2702Packed 2702 r2702Den 2480 16 1 := by decide +kernel
private theorem r2702G156 : Budget r2702Packed 2702 r2702Den 2496 16 1 := by decide +kernel
private theorem r2702G157 : Budget r2702Packed 2702 r2702Den 2512 16 1 := by decide +kernel
private theorem r2702G158 : Budget r2702Packed 2702 r2702Den 2528 16 1 := by decide +kernel
private theorem r2702G159 : Budget r2702Packed 2702 r2702Den 2544 16 1 := by decide +kernel
private theorem r2702G160 : Budget r2702Packed 2702 r2702Den 2560 16 1 := by decide +kernel
private theorem r2702G161 : Budget r2702Packed 2702 r2702Den 2576 16 1 := by decide +kernel
private theorem r2702G162 : Budget r2702Packed 2702 r2702Den 2592 16 1 := by decide +kernel
private theorem r2702G163 : Budget r2702Packed 2702 r2702Den 2608 16 1 := by decide +kernel
private theorem r2702G164 : Budget r2702Packed 2702 r2702Den 2624 16 1 := by decide +kernel
private theorem r2702G165 : Budget r2702Packed 2702 r2702Den 2640 16 1 := by decide +kernel
private theorem r2702G166 : Budget r2702Packed 2702 r2702Den 2656 16 1 := by decide +kernel
private theorem r2702G167 : Budget r2702Packed 2702 r2702Den 2672 16 1 := by decide +kernel
private theorem r2702G168 : Budget r2702Packed 2702 r2702Den 2688 16 2 := by decide +kernel
private theorem r2702G169 : Budget r2702Packed 2702 r2702Den 2704 4 0 := by decide +kernel
private theorem r2702S2304N32 : Budget r2702Packed 2702 r2702Den 2304 32 2 := @join r2702Packed 2702 r2702Den 2304 16 16 1 1 r2702G144 r2702G145
private theorem r2702S2336N32 : Budget r2702Packed 2702 r2702Den 2336 32 2 := @join r2702Packed 2702 r2702Den 2336 16 16 1 1 r2702G146 r2702G147
private theorem r2702S2368N32 : Budget r2702Packed 2702 r2702Den 2368 32 2 := @join r2702Packed 2702 r2702Den 2368 16 16 1 1 r2702G148 r2702G149
private theorem r2702S2400N32 : Budget r2702Packed 2702 r2702Den 2400 32 2 := @join r2702Packed 2702 r2702Den 2400 16 16 1 1 r2702G150 r2702G151
private theorem r2702S2432N32 : Budget r2702Packed 2702 r2702Den 2432 32 2 := @join r2702Packed 2702 r2702Den 2432 16 16 1 1 r2702G152 r2702G153
private theorem r2702S2464N32 : Budget r2702Packed 2702 r2702Den 2464 32 2 := @join r2702Packed 2702 r2702Den 2464 16 16 1 1 r2702G154 r2702G155
private theorem r2702S2496N32 : Budget r2702Packed 2702 r2702Den 2496 32 2 := @join r2702Packed 2702 r2702Den 2496 16 16 1 1 r2702G156 r2702G157
private theorem r2702S2528N32 : Budget r2702Packed 2702 r2702Den 2528 32 2 := @join r2702Packed 2702 r2702Den 2528 16 16 1 1 r2702G158 r2702G159
private theorem r2702S2560N32 : Budget r2702Packed 2702 r2702Den 2560 32 2 := @join r2702Packed 2702 r2702Den 2560 16 16 1 1 r2702G160 r2702G161
private theorem r2702S2592N32 : Budget r2702Packed 2702 r2702Den 2592 32 2 := @join r2702Packed 2702 r2702Den 2592 16 16 1 1 r2702G162 r2702G163
private theorem r2702S2624N32 : Budget r2702Packed 2702 r2702Den 2624 32 2 := @join r2702Packed 2702 r2702Den 2624 16 16 1 1 r2702G164 r2702G165
private theorem r2702S2656N32 : Budget r2702Packed 2702 r2702Den 2656 32 2 := @join r2702Packed 2702 r2702Den 2656 16 16 1 1 r2702G166 r2702G167
private theorem r2702S2688N20 : Budget r2702Packed 2702 r2702Den 2688 20 2 := @join r2702Packed 2702 r2702Den 2688 16 4 2 0 r2702G168 r2702G169
private theorem r2702S2304N64 : Budget r2702Packed 2702 r2702Den 2304 64 4 := @join r2702Packed 2702 r2702Den 2304 32 32 2 2 r2702S2304N32 r2702S2336N32
private theorem r2702S2368N64 : Budget r2702Packed 2702 r2702Den 2368 64 4 := @join r2702Packed 2702 r2702Den 2368 32 32 2 2 r2702S2368N32 r2702S2400N32
private theorem r2702S2432N64 : Budget r2702Packed 2702 r2702Den 2432 64 4 := @join r2702Packed 2702 r2702Den 2432 32 32 2 2 r2702S2432N32 r2702S2464N32
private theorem r2702S2496N64 : Budget r2702Packed 2702 r2702Den 2496 64 4 := @join r2702Packed 2702 r2702Den 2496 32 32 2 2 r2702S2496N32 r2702S2528N32
private theorem r2702S2560N64 : Budget r2702Packed 2702 r2702Den 2560 64 4 := @join r2702Packed 2702 r2702Den 2560 32 32 2 2 r2702S2560N32 r2702S2592N32
private theorem r2702S2624N64 : Budget r2702Packed 2702 r2702Den 2624 64 4 := @join r2702Packed 2702 r2702Den 2624 32 32 2 2 r2702S2624N32 r2702S2656N32
private theorem r2702S2304N128 : Budget r2702Packed 2702 r2702Den 2304 128 8 := @join r2702Packed 2702 r2702Den 2304 64 64 4 4 r2702S2304N64 r2702S2368N64
private theorem r2702S2432N128 : Budget r2702Packed 2702 r2702Den 2432 128 8 := @join r2702Packed 2702 r2702Den 2432 64 64 4 4 r2702S2432N64 r2702S2496N64
private theorem r2702S2560N128 : Budget r2702Packed 2702 r2702Den 2560 128 8 := @join r2702Packed 2702 r2702Den 2560 64 64 4 4 r2702S2560N64 r2702S2624N64
private theorem r2702S2304N256 : Budget r2702Packed 2702 r2702Den 2304 256 16 := @join r2702Packed 2702 r2702Den 2304 128 128 8 8 r2702S2304N128 r2702S2432N128
private theorem r2702S2560N148 : Budget r2702Packed 2702 r2702Den 2560 148 10 := @join r2702Packed 2702 r2702Den 2560 128 20 8 2 r2702S2560N128 r2702S2688N20
private theorem r2702S2304N404 : Budget r2702Packed 2702 r2702Den 2304 404 26 := @join r2702Packed 2702 r2702Den 2304 256 148 16 10 r2702S2304N256 r2702S2560N148
theorem r2702Part3 : Budget r2702Packed 2702 r2702Den 2304 404 26 := r2702S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
