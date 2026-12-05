import Round2uBatch1214Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1214G144 : Budget r1214Packed 1214 r1214Den 2304 16 1 := by decide +kernel
private theorem r1214G145 : Budget r1214Packed 1214 r1214Den 2320 16 1 := by decide +kernel
private theorem r1214G146 : Budget r1214Packed 1214 r1214Den 2336 16 1 := by decide +kernel
private theorem r1214G147 : Budget r1214Packed 1214 r1214Den 2352 16 1 := by decide +kernel
private theorem r1214G148 : Budget r1214Packed 1214 r1214Den 2368 16 1 := by decide +kernel
private theorem r1214G149 : Budget r1214Packed 1214 r1214Den 2384 16 1 := by decide +kernel
private theorem r1214G150 : Budget r1214Packed 1214 r1214Den 2400 16 1 := by decide +kernel
private theorem r1214G151 : Budget r1214Packed 1214 r1214Den 2416 16 1 := by decide +kernel
private theorem r1214G152 : Budget r1214Packed 1214 r1214Den 2432 16 1 := by decide +kernel
private theorem r1214G153 : Budget r1214Packed 1214 r1214Den 2448 16 1 := by decide +kernel
private theorem r1214G154 : Budget r1214Packed 1214 r1214Den 2464 16 1 := by decide +kernel
private theorem r1214G155 : Budget r1214Packed 1214 r1214Den 2480 16 1 := by decide +kernel
private theorem r1214G156 : Budget r1214Packed 1214 r1214Den 2496 16 1 := by decide +kernel
private theorem r1214G157 : Budget r1214Packed 1214 r1214Den 2512 16 1 := by decide +kernel
private theorem r1214G158 : Budget r1214Packed 1214 r1214Den 2528 16 1 := by decide +kernel
private theorem r1214G159 : Budget r1214Packed 1214 r1214Den 2544 16 1 := by decide +kernel
private theorem r1214G160 : Budget r1214Packed 1214 r1214Den 2560 16 1 := by decide +kernel
private theorem r1214G161 : Budget r1214Packed 1214 r1214Den 2576 16 1 := by decide +kernel
private theorem r1214G162 : Budget r1214Packed 1214 r1214Den 2592 16 1 := by decide +kernel
private theorem r1214G163 : Budget r1214Packed 1214 r1214Den 2608 16 1 := by decide +kernel
private theorem r1214G164 : Budget r1214Packed 1214 r1214Den 2624 16 1 := by decide +kernel
private theorem r1214G165 : Budget r1214Packed 1214 r1214Den 2640 16 1 := by decide +kernel
private theorem r1214G166 : Budget r1214Packed 1214 r1214Den 2656 16 1 := by decide +kernel
private theorem r1214G167 : Budget r1214Packed 1214 r1214Den 2672 16 1 := by decide +kernel
private theorem r1214G168 : Budget r1214Packed 1214 r1214Den 2688 16 1 := by decide +kernel
private theorem r1214G169 : Budget r1214Packed 1214 r1214Den 2704 4 0 := by decide +kernel
private theorem r1214S2304N32 : Budget r1214Packed 1214 r1214Den 2304 32 2 := @join r1214Packed 1214 r1214Den 2304 16 16 1 1 r1214G144 r1214G145
private theorem r1214S2336N32 : Budget r1214Packed 1214 r1214Den 2336 32 2 := @join r1214Packed 1214 r1214Den 2336 16 16 1 1 r1214G146 r1214G147
private theorem r1214S2368N32 : Budget r1214Packed 1214 r1214Den 2368 32 2 := @join r1214Packed 1214 r1214Den 2368 16 16 1 1 r1214G148 r1214G149
private theorem r1214S2400N32 : Budget r1214Packed 1214 r1214Den 2400 32 2 := @join r1214Packed 1214 r1214Den 2400 16 16 1 1 r1214G150 r1214G151
private theorem r1214S2432N32 : Budget r1214Packed 1214 r1214Den 2432 32 2 := @join r1214Packed 1214 r1214Den 2432 16 16 1 1 r1214G152 r1214G153
private theorem r1214S2464N32 : Budget r1214Packed 1214 r1214Den 2464 32 2 := @join r1214Packed 1214 r1214Den 2464 16 16 1 1 r1214G154 r1214G155
private theorem r1214S2496N32 : Budget r1214Packed 1214 r1214Den 2496 32 2 := @join r1214Packed 1214 r1214Den 2496 16 16 1 1 r1214G156 r1214G157
private theorem r1214S2528N32 : Budget r1214Packed 1214 r1214Den 2528 32 2 := @join r1214Packed 1214 r1214Den 2528 16 16 1 1 r1214G158 r1214G159
private theorem r1214S2560N32 : Budget r1214Packed 1214 r1214Den 2560 32 2 := @join r1214Packed 1214 r1214Den 2560 16 16 1 1 r1214G160 r1214G161
private theorem r1214S2592N32 : Budget r1214Packed 1214 r1214Den 2592 32 2 := @join r1214Packed 1214 r1214Den 2592 16 16 1 1 r1214G162 r1214G163
private theorem r1214S2624N32 : Budget r1214Packed 1214 r1214Den 2624 32 2 := @join r1214Packed 1214 r1214Den 2624 16 16 1 1 r1214G164 r1214G165
private theorem r1214S2656N32 : Budget r1214Packed 1214 r1214Den 2656 32 2 := @join r1214Packed 1214 r1214Den 2656 16 16 1 1 r1214G166 r1214G167
private theorem r1214S2688N20 : Budget r1214Packed 1214 r1214Den 2688 20 1 := @join r1214Packed 1214 r1214Den 2688 16 4 1 0 r1214G168 r1214G169
private theorem r1214S2304N64 : Budget r1214Packed 1214 r1214Den 2304 64 4 := @join r1214Packed 1214 r1214Den 2304 32 32 2 2 r1214S2304N32 r1214S2336N32
private theorem r1214S2368N64 : Budget r1214Packed 1214 r1214Den 2368 64 4 := @join r1214Packed 1214 r1214Den 2368 32 32 2 2 r1214S2368N32 r1214S2400N32
private theorem r1214S2432N64 : Budget r1214Packed 1214 r1214Den 2432 64 4 := @join r1214Packed 1214 r1214Den 2432 32 32 2 2 r1214S2432N32 r1214S2464N32
private theorem r1214S2496N64 : Budget r1214Packed 1214 r1214Den 2496 64 4 := @join r1214Packed 1214 r1214Den 2496 32 32 2 2 r1214S2496N32 r1214S2528N32
private theorem r1214S2560N64 : Budget r1214Packed 1214 r1214Den 2560 64 4 := @join r1214Packed 1214 r1214Den 2560 32 32 2 2 r1214S2560N32 r1214S2592N32
private theorem r1214S2624N64 : Budget r1214Packed 1214 r1214Den 2624 64 4 := @join r1214Packed 1214 r1214Den 2624 32 32 2 2 r1214S2624N32 r1214S2656N32
private theorem r1214S2304N128 : Budget r1214Packed 1214 r1214Den 2304 128 8 := @join r1214Packed 1214 r1214Den 2304 64 64 4 4 r1214S2304N64 r1214S2368N64
private theorem r1214S2432N128 : Budget r1214Packed 1214 r1214Den 2432 128 8 := @join r1214Packed 1214 r1214Den 2432 64 64 4 4 r1214S2432N64 r1214S2496N64
private theorem r1214S2560N128 : Budget r1214Packed 1214 r1214Den 2560 128 8 := @join r1214Packed 1214 r1214Den 2560 64 64 4 4 r1214S2560N64 r1214S2624N64
private theorem r1214S2304N256 : Budget r1214Packed 1214 r1214Den 2304 256 16 := @join r1214Packed 1214 r1214Den 2304 128 128 8 8 r1214S2304N128 r1214S2432N128
private theorem r1214S2560N148 : Budget r1214Packed 1214 r1214Den 2560 148 9 := @join r1214Packed 1214 r1214Den 2560 128 20 8 1 r1214S2560N128 r1214S2688N20
private theorem r1214S2304N404 : Budget r1214Packed 1214 r1214Den 2304 404 25 := @join r1214Packed 1214 r1214Den 2304 256 148 16 9 r1214S2304N256 r1214S2560N148
theorem r1214Part3 : Budget r1214Packed 1214 r1214Den 2304 404 25 := r1214S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
