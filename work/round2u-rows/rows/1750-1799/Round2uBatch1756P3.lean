import Round2uBatch1756Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1756G144 : Budget r1756Packed 1756 r1756Den 2304 16 1 := by decide +kernel
private theorem r1756G145 : Budget r1756Packed 1756 r1756Den 2320 16 1 := by decide +kernel
private theorem r1756G146 : Budget r1756Packed 1756 r1756Den 2336 16 1 := by decide +kernel
private theorem r1756G147 : Budget r1756Packed 1756 r1756Den 2352 16 1 := by decide +kernel
private theorem r1756G148 : Budget r1756Packed 1756 r1756Den 2368 16 1 := by decide +kernel
private theorem r1756G149 : Budget r1756Packed 1756 r1756Den 2384 16 1 := by decide +kernel
private theorem r1756G150 : Budget r1756Packed 1756 r1756Den 2400 16 1 := by decide +kernel
private theorem r1756G151 : Budget r1756Packed 1756 r1756Den 2416 16 1 := by decide +kernel
private theorem r1756G152 : Budget r1756Packed 1756 r1756Den 2432 16 1 := by decide +kernel
private theorem r1756G153 : Budget r1756Packed 1756 r1756Den 2448 16 1 := by decide +kernel
private theorem r1756G154 : Budget r1756Packed 1756 r1756Den 2464 16 1 := by decide +kernel
private theorem r1756G155 : Budget r1756Packed 1756 r1756Den 2480 16 1 := by decide +kernel
private theorem r1756G156 : Budget r1756Packed 1756 r1756Den 2496 16 1 := by decide +kernel
private theorem r1756G157 : Budget r1756Packed 1756 r1756Den 2512 16 1 := by decide +kernel
private theorem r1756G158 : Budget r1756Packed 1756 r1756Den 2528 16 1 := by decide +kernel
private theorem r1756G159 : Budget r1756Packed 1756 r1756Den 2544 16 1 := by decide +kernel
private theorem r1756G160 : Budget r1756Packed 1756 r1756Den 2560 16 1 := by decide +kernel
private theorem r1756G161 : Budget r1756Packed 1756 r1756Den 2576 16 1 := by decide +kernel
private theorem r1756G162 : Budget r1756Packed 1756 r1756Den 2592 16 1 := by decide +kernel
private theorem r1756G163 : Budget r1756Packed 1756 r1756Den 2608 16 1 := by decide +kernel
private theorem r1756G164 : Budget r1756Packed 1756 r1756Den 2624 16 1 := by decide +kernel
private theorem r1756G165 : Budget r1756Packed 1756 r1756Den 2640 16 1 := by decide +kernel
private theorem r1756G166 : Budget r1756Packed 1756 r1756Den 2656 16 1 := by decide +kernel
private theorem r1756G167 : Budget r1756Packed 1756 r1756Den 2672 16 1 := by decide +kernel
private theorem r1756G168 : Budget r1756Packed 1756 r1756Den 2688 16 1 := by decide +kernel
private theorem r1756G169 : Budget r1756Packed 1756 r1756Den 2704 4 0 := by decide +kernel
private theorem r1756S2304N32 : Budget r1756Packed 1756 r1756Den 2304 32 2 := @join r1756Packed 1756 r1756Den 2304 16 16 1 1 r1756G144 r1756G145
private theorem r1756S2336N32 : Budget r1756Packed 1756 r1756Den 2336 32 2 := @join r1756Packed 1756 r1756Den 2336 16 16 1 1 r1756G146 r1756G147
private theorem r1756S2368N32 : Budget r1756Packed 1756 r1756Den 2368 32 2 := @join r1756Packed 1756 r1756Den 2368 16 16 1 1 r1756G148 r1756G149
private theorem r1756S2400N32 : Budget r1756Packed 1756 r1756Den 2400 32 2 := @join r1756Packed 1756 r1756Den 2400 16 16 1 1 r1756G150 r1756G151
private theorem r1756S2432N32 : Budget r1756Packed 1756 r1756Den 2432 32 2 := @join r1756Packed 1756 r1756Den 2432 16 16 1 1 r1756G152 r1756G153
private theorem r1756S2464N32 : Budget r1756Packed 1756 r1756Den 2464 32 2 := @join r1756Packed 1756 r1756Den 2464 16 16 1 1 r1756G154 r1756G155
private theorem r1756S2496N32 : Budget r1756Packed 1756 r1756Den 2496 32 2 := @join r1756Packed 1756 r1756Den 2496 16 16 1 1 r1756G156 r1756G157
private theorem r1756S2528N32 : Budget r1756Packed 1756 r1756Den 2528 32 2 := @join r1756Packed 1756 r1756Den 2528 16 16 1 1 r1756G158 r1756G159
private theorem r1756S2560N32 : Budget r1756Packed 1756 r1756Den 2560 32 2 := @join r1756Packed 1756 r1756Den 2560 16 16 1 1 r1756G160 r1756G161
private theorem r1756S2592N32 : Budget r1756Packed 1756 r1756Den 2592 32 2 := @join r1756Packed 1756 r1756Den 2592 16 16 1 1 r1756G162 r1756G163
private theorem r1756S2624N32 : Budget r1756Packed 1756 r1756Den 2624 32 2 := @join r1756Packed 1756 r1756Den 2624 16 16 1 1 r1756G164 r1756G165
private theorem r1756S2656N32 : Budget r1756Packed 1756 r1756Den 2656 32 2 := @join r1756Packed 1756 r1756Den 2656 16 16 1 1 r1756G166 r1756G167
private theorem r1756S2688N20 : Budget r1756Packed 1756 r1756Den 2688 20 1 := @join r1756Packed 1756 r1756Den 2688 16 4 1 0 r1756G168 r1756G169
private theorem r1756S2304N64 : Budget r1756Packed 1756 r1756Den 2304 64 4 := @join r1756Packed 1756 r1756Den 2304 32 32 2 2 r1756S2304N32 r1756S2336N32
private theorem r1756S2368N64 : Budget r1756Packed 1756 r1756Den 2368 64 4 := @join r1756Packed 1756 r1756Den 2368 32 32 2 2 r1756S2368N32 r1756S2400N32
private theorem r1756S2432N64 : Budget r1756Packed 1756 r1756Den 2432 64 4 := @join r1756Packed 1756 r1756Den 2432 32 32 2 2 r1756S2432N32 r1756S2464N32
private theorem r1756S2496N64 : Budget r1756Packed 1756 r1756Den 2496 64 4 := @join r1756Packed 1756 r1756Den 2496 32 32 2 2 r1756S2496N32 r1756S2528N32
private theorem r1756S2560N64 : Budget r1756Packed 1756 r1756Den 2560 64 4 := @join r1756Packed 1756 r1756Den 2560 32 32 2 2 r1756S2560N32 r1756S2592N32
private theorem r1756S2624N64 : Budget r1756Packed 1756 r1756Den 2624 64 4 := @join r1756Packed 1756 r1756Den 2624 32 32 2 2 r1756S2624N32 r1756S2656N32
private theorem r1756S2304N128 : Budget r1756Packed 1756 r1756Den 2304 128 8 := @join r1756Packed 1756 r1756Den 2304 64 64 4 4 r1756S2304N64 r1756S2368N64
private theorem r1756S2432N128 : Budget r1756Packed 1756 r1756Den 2432 128 8 := @join r1756Packed 1756 r1756Den 2432 64 64 4 4 r1756S2432N64 r1756S2496N64
private theorem r1756S2560N128 : Budget r1756Packed 1756 r1756Den 2560 128 8 := @join r1756Packed 1756 r1756Den 2560 64 64 4 4 r1756S2560N64 r1756S2624N64
private theorem r1756S2304N256 : Budget r1756Packed 1756 r1756Den 2304 256 16 := @join r1756Packed 1756 r1756Den 2304 128 128 8 8 r1756S2304N128 r1756S2432N128
private theorem r1756S2560N148 : Budget r1756Packed 1756 r1756Den 2560 148 9 := @join r1756Packed 1756 r1756Den 2560 128 20 8 1 r1756S2560N128 r1756S2688N20
private theorem r1756S2304N404 : Budget r1756Packed 1756 r1756Den 2304 404 25 := @join r1756Packed 1756 r1756Den 2304 256 148 16 9 r1756S2304N256 r1756S2560N148
theorem r1756Part3 : Budget r1756Packed 1756 r1756Den 2304 404 25 := r1756S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
