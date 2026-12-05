import Round2uBatch1192Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1192G144 : Budget r1192Packed 1192 r1192Den 2304 16 1 := by decide +kernel
private theorem r1192G145 : Budget r1192Packed 1192 r1192Den 2320 16 1 := by decide +kernel
private theorem r1192G146 : Budget r1192Packed 1192 r1192Den 2336 16 1 := by decide +kernel
private theorem r1192G147 : Budget r1192Packed 1192 r1192Den 2352 16 1 := by decide +kernel
private theorem r1192G148 : Budget r1192Packed 1192 r1192Den 2368 16 1 := by decide +kernel
private theorem r1192G149 : Budget r1192Packed 1192 r1192Den 2384 16 1 := by decide +kernel
private theorem r1192G150 : Budget r1192Packed 1192 r1192Den 2400 16 1 := by decide +kernel
private theorem r1192G151 : Budget r1192Packed 1192 r1192Den 2416 16 1 := by decide +kernel
private theorem r1192G152 : Budget r1192Packed 1192 r1192Den 2432 16 1 := by decide +kernel
private theorem r1192G153 : Budget r1192Packed 1192 r1192Den 2448 16 1 := by decide +kernel
private theorem r1192G154 : Budget r1192Packed 1192 r1192Den 2464 16 1 := by decide +kernel
private theorem r1192G155 : Budget r1192Packed 1192 r1192Den 2480 16 1 := by decide +kernel
private theorem r1192G156 : Budget r1192Packed 1192 r1192Den 2496 16 1 := by decide +kernel
private theorem r1192G157 : Budget r1192Packed 1192 r1192Den 2512 16 1 := by decide +kernel
private theorem r1192G158 : Budget r1192Packed 1192 r1192Den 2528 16 1 := by decide +kernel
private theorem r1192G159 : Budget r1192Packed 1192 r1192Den 2544 16 1 := by decide +kernel
private theorem r1192G160 : Budget r1192Packed 1192 r1192Den 2560 16 1 := by decide +kernel
private theorem r1192G161 : Budget r1192Packed 1192 r1192Den 2576 16 1 := by decide +kernel
private theorem r1192G162 : Budget r1192Packed 1192 r1192Den 2592 16 1 := by decide +kernel
private theorem r1192G163 : Budget r1192Packed 1192 r1192Den 2608 16 1 := by decide +kernel
private theorem r1192G164 : Budget r1192Packed 1192 r1192Den 2624 16 1 := by decide +kernel
private theorem r1192G165 : Budget r1192Packed 1192 r1192Den 2640 16 1 := by decide +kernel
private theorem r1192G166 : Budget r1192Packed 1192 r1192Den 2656 16 1 := by decide +kernel
private theorem r1192G167 : Budget r1192Packed 1192 r1192Den 2672 16 1 := by decide +kernel
private theorem r1192G168 : Budget r1192Packed 1192 r1192Den 2688 16 1 := by decide +kernel
private theorem r1192G169 : Budget r1192Packed 1192 r1192Den 2704 4 0 := by decide +kernel
private theorem r1192S2304N32 : Budget r1192Packed 1192 r1192Den 2304 32 2 := @join r1192Packed 1192 r1192Den 2304 16 16 1 1 r1192G144 r1192G145
private theorem r1192S2336N32 : Budget r1192Packed 1192 r1192Den 2336 32 2 := @join r1192Packed 1192 r1192Den 2336 16 16 1 1 r1192G146 r1192G147
private theorem r1192S2368N32 : Budget r1192Packed 1192 r1192Den 2368 32 2 := @join r1192Packed 1192 r1192Den 2368 16 16 1 1 r1192G148 r1192G149
private theorem r1192S2400N32 : Budget r1192Packed 1192 r1192Den 2400 32 2 := @join r1192Packed 1192 r1192Den 2400 16 16 1 1 r1192G150 r1192G151
private theorem r1192S2432N32 : Budget r1192Packed 1192 r1192Den 2432 32 2 := @join r1192Packed 1192 r1192Den 2432 16 16 1 1 r1192G152 r1192G153
private theorem r1192S2464N32 : Budget r1192Packed 1192 r1192Den 2464 32 2 := @join r1192Packed 1192 r1192Den 2464 16 16 1 1 r1192G154 r1192G155
private theorem r1192S2496N32 : Budget r1192Packed 1192 r1192Den 2496 32 2 := @join r1192Packed 1192 r1192Den 2496 16 16 1 1 r1192G156 r1192G157
private theorem r1192S2528N32 : Budget r1192Packed 1192 r1192Den 2528 32 2 := @join r1192Packed 1192 r1192Den 2528 16 16 1 1 r1192G158 r1192G159
private theorem r1192S2560N32 : Budget r1192Packed 1192 r1192Den 2560 32 2 := @join r1192Packed 1192 r1192Den 2560 16 16 1 1 r1192G160 r1192G161
private theorem r1192S2592N32 : Budget r1192Packed 1192 r1192Den 2592 32 2 := @join r1192Packed 1192 r1192Den 2592 16 16 1 1 r1192G162 r1192G163
private theorem r1192S2624N32 : Budget r1192Packed 1192 r1192Den 2624 32 2 := @join r1192Packed 1192 r1192Den 2624 16 16 1 1 r1192G164 r1192G165
private theorem r1192S2656N32 : Budget r1192Packed 1192 r1192Den 2656 32 2 := @join r1192Packed 1192 r1192Den 2656 16 16 1 1 r1192G166 r1192G167
private theorem r1192S2688N20 : Budget r1192Packed 1192 r1192Den 2688 20 1 := @join r1192Packed 1192 r1192Den 2688 16 4 1 0 r1192G168 r1192G169
private theorem r1192S2304N64 : Budget r1192Packed 1192 r1192Den 2304 64 4 := @join r1192Packed 1192 r1192Den 2304 32 32 2 2 r1192S2304N32 r1192S2336N32
private theorem r1192S2368N64 : Budget r1192Packed 1192 r1192Den 2368 64 4 := @join r1192Packed 1192 r1192Den 2368 32 32 2 2 r1192S2368N32 r1192S2400N32
private theorem r1192S2432N64 : Budget r1192Packed 1192 r1192Den 2432 64 4 := @join r1192Packed 1192 r1192Den 2432 32 32 2 2 r1192S2432N32 r1192S2464N32
private theorem r1192S2496N64 : Budget r1192Packed 1192 r1192Den 2496 64 4 := @join r1192Packed 1192 r1192Den 2496 32 32 2 2 r1192S2496N32 r1192S2528N32
private theorem r1192S2560N64 : Budget r1192Packed 1192 r1192Den 2560 64 4 := @join r1192Packed 1192 r1192Den 2560 32 32 2 2 r1192S2560N32 r1192S2592N32
private theorem r1192S2624N64 : Budget r1192Packed 1192 r1192Den 2624 64 4 := @join r1192Packed 1192 r1192Den 2624 32 32 2 2 r1192S2624N32 r1192S2656N32
private theorem r1192S2304N128 : Budget r1192Packed 1192 r1192Den 2304 128 8 := @join r1192Packed 1192 r1192Den 2304 64 64 4 4 r1192S2304N64 r1192S2368N64
private theorem r1192S2432N128 : Budget r1192Packed 1192 r1192Den 2432 128 8 := @join r1192Packed 1192 r1192Den 2432 64 64 4 4 r1192S2432N64 r1192S2496N64
private theorem r1192S2560N128 : Budget r1192Packed 1192 r1192Den 2560 128 8 := @join r1192Packed 1192 r1192Den 2560 64 64 4 4 r1192S2560N64 r1192S2624N64
private theorem r1192S2304N256 : Budget r1192Packed 1192 r1192Den 2304 256 16 := @join r1192Packed 1192 r1192Den 2304 128 128 8 8 r1192S2304N128 r1192S2432N128
private theorem r1192S2560N148 : Budget r1192Packed 1192 r1192Den 2560 148 9 := @join r1192Packed 1192 r1192Den 2560 128 20 8 1 r1192S2560N128 r1192S2688N20
private theorem r1192S2304N404 : Budget r1192Packed 1192 r1192Den 2304 404 25 := @join r1192Packed 1192 r1192Den 2304 256 148 16 9 r1192S2304N256 r1192S2560N148
theorem r1192Part3 : Budget r1192Packed 1192 r1192Den 2304 404 25 := r1192S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
