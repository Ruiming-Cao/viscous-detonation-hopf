import Round2uBatch0192Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0192G144 : Budget r0192Packed 192 r0192Den 2304 16 1 := by decide +kernel
private theorem r0192G145 : Budget r0192Packed 192 r0192Den 2320 16 1 := by decide +kernel
private theorem r0192G146 : Budget r0192Packed 192 r0192Den 2336 16 1 := by decide +kernel
private theorem r0192G147 : Budget r0192Packed 192 r0192Den 2352 16 1 := by decide +kernel
private theorem r0192G148 : Budget r0192Packed 192 r0192Den 2368 16 1 := by decide +kernel
private theorem r0192G149 : Budget r0192Packed 192 r0192Den 2384 16 1 := by decide +kernel
private theorem r0192G150 : Budget r0192Packed 192 r0192Den 2400 16 1 := by decide +kernel
private theorem r0192G151 : Budget r0192Packed 192 r0192Den 2416 16 1 := by decide +kernel
private theorem r0192G152 : Budget r0192Packed 192 r0192Den 2432 16 1 := by decide +kernel
private theorem r0192G153 : Budget r0192Packed 192 r0192Den 2448 16 1 := by decide +kernel
private theorem r0192G154 : Budget r0192Packed 192 r0192Den 2464 16 1 := by decide +kernel
private theorem r0192G155 : Budget r0192Packed 192 r0192Den 2480 16 1 := by decide +kernel
private theorem r0192G156 : Budget r0192Packed 192 r0192Den 2496 16 1 := by decide +kernel
private theorem r0192G157 : Budget r0192Packed 192 r0192Den 2512 16 1 := by decide +kernel
private theorem r0192G158 : Budget r0192Packed 192 r0192Den 2528 16 1 := by decide +kernel
private theorem r0192G159 : Budget r0192Packed 192 r0192Den 2544 16 1 := by decide +kernel
private theorem r0192G160 : Budget r0192Packed 192 r0192Den 2560 16 1 := by decide +kernel
private theorem r0192G161 : Budget r0192Packed 192 r0192Den 2576 16 1 := by decide +kernel
private theorem r0192G162 : Budget r0192Packed 192 r0192Den 2592 16 1 := by decide +kernel
private theorem r0192G163 : Budget r0192Packed 192 r0192Den 2608 16 1 := by decide +kernel
private theorem r0192G164 : Budget r0192Packed 192 r0192Den 2624 16 1 := by decide +kernel
private theorem r0192G165 : Budget r0192Packed 192 r0192Den 2640 16 1 := by decide +kernel
private theorem r0192G166 : Budget r0192Packed 192 r0192Den 2656 16 1 := by decide +kernel
private theorem r0192G167 : Budget r0192Packed 192 r0192Den 2672 16 1 := by decide +kernel
private theorem r0192G168 : Budget r0192Packed 192 r0192Den 2688 16 1 := by decide +kernel
private theorem r0192G169 : Budget r0192Packed 192 r0192Den 2704 4 0 := by decide +kernel
private theorem r0192S2304N32 : Budget r0192Packed 192 r0192Den 2304 32 2 := @join r0192Packed 192 r0192Den 2304 16 16 1 1 r0192G144 r0192G145
private theorem r0192S2336N32 : Budget r0192Packed 192 r0192Den 2336 32 2 := @join r0192Packed 192 r0192Den 2336 16 16 1 1 r0192G146 r0192G147
private theorem r0192S2368N32 : Budget r0192Packed 192 r0192Den 2368 32 2 := @join r0192Packed 192 r0192Den 2368 16 16 1 1 r0192G148 r0192G149
private theorem r0192S2400N32 : Budget r0192Packed 192 r0192Den 2400 32 2 := @join r0192Packed 192 r0192Den 2400 16 16 1 1 r0192G150 r0192G151
private theorem r0192S2432N32 : Budget r0192Packed 192 r0192Den 2432 32 2 := @join r0192Packed 192 r0192Den 2432 16 16 1 1 r0192G152 r0192G153
private theorem r0192S2464N32 : Budget r0192Packed 192 r0192Den 2464 32 2 := @join r0192Packed 192 r0192Den 2464 16 16 1 1 r0192G154 r0192G155
private theorem r0192S2496N32 : Budget r0192Packed 192 r0192Den 2496 32 2 := @join r0192Packed 192 r0192Den 2496 16 16 1 1 r0192G156 r0192G157
private theorem r0192S2528N32 : Budget r0192Packed 192 r0192Den 2528 32 2 := @join r0192Packed 192 r0192Den 2528 16 16 1 1 r0192G158 r0192G159
private theorem r0192S2560N32 : Budget r0192Packed 192 r0192Den 2560 32 2 := @join r0192Packed 192 r0192Den 2560 16 16 1 1 r0192G160 r0192G161
private theorem r0192S2592N32 : Budget r0192Packed 192 r0192Den 2592 32 2 := @join r0192Packed 192 r0192Den 2592 16 16 1 1 r0192G162 r0192G163
private theorem r0192S2624N32 : Budget r0192Packed 192 r0192Den 2624 32 2 := @join r0192Packed 192 r0192Den 2624 16 16 1 1 r0192G164 r0192G165
private theorem r0192S2656N32 : Budget r0192Packed 192 r0192Den 2656 32 2 := @join r0192Packed 192 r0192Den 2656 16 16 1 1 r0192G166 r0192G167
private theorem r0192S2688N20 : Budget r0192Packed 192 r0192Den 2688 20 1 := @join r0192Packed 192 r0192Den 2688 16 4 1 0 r0192G168 r0192G169
private theorem r0192S2304N64 : Budget r0192Packed 192 r0192Den 2304 64 4 := @join r0192Packed 192 r0192Den 2304 32 32 2 2 r0192S2304N32 r0192S2336N32
private theorem r0192S2368N64 : Budget r0192Packed 192 r0192Den 2368 64 4 := @join r0192Packed 192 r0192Den 2368 32 32 2 2 r0192S2368N32 r0192S2400N32
private theorem r0192S2432N64 : Budget r0192Packed 192 r0192Den 2432 64 4 := @join r0192Packed 192 r0192Den 2432 32 32 2 2 r0192S2432N32 r0192S2464N32
private theorem r0192S2496N64 : Budget r0192Packed 192 r0192Den 2496 64 4 := @join r0192Packed 192 r0192Den 2496 32 32 2 2 r0192S2496N32 r0192S2528N32
private theorem r0192S2560N64 : Budget r0192Packed 192 r0192Den 2560 64 4 := @join r0192Packed 192 r0192Den 2560 32 32 2 2 r0192S2560N32 r0192S2592N32
private theorem r0192S2624N64 : Budget r0192Packed 192 r0192Den 2624 64 4 := @join r0192Packed 192 r0192Den 2624 32 32 2 2 r0192S2624N32 r0192S2656N32
private theorem r0192S2304N128 : Budget r0192Packed 192 r0192Den 2304 128 8 := @join r0192Packed 192 r0192Den 2304 64 64 4 4 r0192S2304N64 r0192S2368N64
private theorem r0192S2432N128 : Budget r0192Packed 192 r0192Den 2432 128 8 := @join r0192Packed 192 r0192Den 2432 64 64 4 4 r0192S2432N64 r0192S2496N64
private theorem r0192S2560N128 : Budget r0192Packed 192 r0192Den 2560 128 8 := @join r0192Packed 192 r0192Den 2560 64 64 4 4 r0192S2560N64 r0192S2624N64
private theorem r0192S2304N256 : Budget r0192Packed 192 r0192Den 2304 256 16 := @join r0192Packed 192 r0192Den 2304 128 128 8 8 r0192S2304N128 r0192S2432N128
private theorem r0192S2560N148 : Budget r0192Packed 192 r0192Den 2560 148 9 := @join r0192Packed 192 r0192Den 2560 128 20 8 1 r0192S2560N128 r0192S2688N20
private theorem r0192S2304N404 : Budget r0192Packed 192 r0192Den 2304 404 25 := @join r0192Packed 192 r0192Den 2304 256 148 16 9 r0192S2304N256 r0192S2560N148
theorem r0192Part3 : Budget r0192Packed 192 r0192Den 2304 404 25 := r0192S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
