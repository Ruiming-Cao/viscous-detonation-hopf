import Round2uBatch2214Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2214G144 : Budget r2214Packed 2214 r2214Den 2304 16 2 := by decide +kernel
private theorem r2214G145 : Budget r2214Packed 2214 r2214Den 2320 16 3 := by decide +kernel
private theorem r2214G146 : Budget r2214Packed 2214 r2214Den 2336 16 2 := by decide +kernel
private theorem r2214G147 : Budget r2214Packed 2214 r2214Den 2352 16 1 := by decide +kernel
private theorem r2214G148 : Budget r2214Packed 2214 r2214Den 2368 16 1 := by decide +kernel
private theorem r2214G149 : Budget r2214Packed 2214 r2214Den 2384 16 1 := by decide +kernel
private theorem r2214G150 : Budget r2214Packed 2214 r2214Den 2400 16 1 := by decide +kernel
private theorem r2214G151 : Budget r2214Packed 2214 r2214Den 2416 16 1 := by decide +kernel
private theorem r2214G152 : Budget r2214Packed 2214 r2214Den 2432 16 1 := by decide +kernel
private theorem r2214G153 : Budget r2214Packed 2214 r2214Den 2448 16 1 := by decide +kernel
private theorem r2214G154 : Budget r2214Packed 2214 r2214Den 2464 16 1 := by decide +kernel
private theorem r2214G155 : Budget r2214Packed 2214 r2214Den 2480 16 1 := by decide +kernel
private theorem r2214G156 : Budget r2214Packed 2214 r2214Den 2496 16 1 := by decide +kernel
private theorem r2214G157 : Budget r2214Packed 2214 r2214Den 2512 16 1 := by decide +kernel
private theorem r2214G158 : Budget r2214Packed 2214 r2214Den 2528 16 1 := by decide +kernel
private theorem r2214G159 : Budget r2214Packed 2214 r2214Den 2544 16 1 := by decide +kernel
private theorem r2214G160 : Budget r2214Packed 2214 r2214Den 2560 16 1 := by decide +kernel
private theorem r2214G161 : Budget r2214Packed 2214 r2214Den 2576 16 1 := by decide +kernel
private theorem r2214G162 : Budget r2214Packed 2214 r2214Den 2592 16 1 := by decide +kernel
private theorem r2214G163 : Budget r2214Packed 2214 r2214Den 2608 16 1 := by decide +kernel
private theorem r2214G164 : Budget r2214Packed 2214 r2214Den 2624 16 2 := by decide +kernel
private theorem r2214G165 : Budget r2214Packed 2214 r2214Den 2640 16 2 := by decide +kernel
private theorem r2214G166 : Budget r2214Packed 2214 r2214Den 2656 16 3 := by decide +kernel
private theorem r2214G167 : Budget r2214Packed 2214 r2214Den 2672 16 3 := by decide +kernel
private theorem r2214G168 : Budget r2214Packed 2214 r2214Den 2688 16 1 := by decide +kernel
private theorem r2214G169 : Budget r2214Packed 2214 r2214Den 2704 4 0 := by decide +kernel
private theorem r2214S2304N32 : Budget r2214Packed 2214 r2214Den 2304 32 5 := @join r2214Packed 2214 r2214Den 2304 16 16 2 3 r2214G144 r2214G145
private theorem r2214S2336N32 : Budget r2214Packed 2214 r2214Den 2336 32 3 := @join r2214Packed 2214 r2214Den 2336 16 16 2 1 r2214G146 r2214G147
private theorem r2214S2368N32 : Budget r2214Packed 2214 r2214Den 2368 32 2 := @join r2214Packed 2214 r2214Den 2368 16 16 1 1 r2214G148 r2214G149
private theorem r2214S2400N32 : Budget r2214Packed 2214 r2214Den 2400 32 2 := @join r2214Packed 2214 r2214Den 2400 16 16 1 1 r2214G150 r2214G151
private theorem r2214S2432N32 : Budget r2214Packed 2214 r2214Den 2432 32 2 := @join r2214Packed 2214 r2214Den 2432 16 16 1 1 r2214G152 r2214G153
private theorem r2214S2464N32 : Budget r2214Packed 2214 r2214Den 2464 32 2 := @join r2214Packed 2214 r2214Den 2464 16 16 1 1 r2214G154 r2214G155
private theorem r2214S2496N32 : Budget r2214Packed 2214 r2214Den 2496 32 2 := @join r2214Packed 2214 r2214Den 2496 16 16 1 1 r2214G156 r2214G157
private theorem r2214S2528N32 : Budget r2214Packed 2214 r2214Den 2528 32 2 := @join r2214Packed 2214 r2214Den 2528 16 16 1 1 r2214G158 r2214G159
private theorem r2214S2560N32 : Budget r2214Packed 2214 r2214Den 2560 32 2 := @join r2214Packed 2214 r2214Den 2560 16 16 1 1 r2214G160 r2214G161
private theorem r2214S2592N32 : Budget r2214Packed 2214 r2214Den 2592 32 2 := @join r2214Packed 2214 r2214Den 2592 16 16 1 1 r2214G162 r2214G163
private theorem r2214S2624N32 : Budget r2214Packed 2214 r2214Den 2624 32 4 := @join r2214Packed 2214 r2214Den 2624 16 16 2 2 r2214G164 r2214G165
private theorem r2214S2656N32 : Budget r2214Packed 2214 r2214Den 2656 32 6 := @join r2214Packed 2214 r2214Den 2656 16 16 3 3 r2214G166 r2214G167
private theorem r2214S2688N20 : Budget r2214Packed 2214 r2214Den 2688 20 1 := @join r2214Packed 2214 r2214Den 2688 16 4 1 0 r2214G168 r2214G169
private theorem r2214S2304N64 : Budget r2214Packed 2214 r2214Den 2304 64 8 := @join r2214Packed 2214 r2214Den 2304 32 32 5 3 r2214S2304N32 r2214S2336N32
private theorem r2214S2368N64 : Budget r2214Packed 2214 r2214Den 2368 64 4 := @join r2214Packed 2214 r2214Den 2368 32 32 2 2 r2214S2368N32 r2214S2400N32
private theorem r2214S2432N64 : Budget r2214Packed 2214 r2214Den 2432 64 4 := @join r2214Packed 2214 r2214Den 2432 32 32 2 2 r2214S2432N32 r2214S2464N32
private theorem r2214S2496N64 : Budget r2214Packed 2214 r2214Den 2496 64 4 := @join r2214Packed 2214 r2214Den 2496 32 32 2 2 r2214S2496N32 r2214S2528N32
private theorem r2214S2560N64 : Budget r2214Packed 2214 r2214Den 2560 64 4 := @join r2214Packed 2214 r2214Den 2560 32 32 2 2 r2214S2560N32 r2214S2592N32
private theorem r2214S2624N64 : Budget r2214Packed 2214 r2214Den 2624 64 10 := @join r2214Packed 2214 r2214Den 2624 32 32 4 6 r2214S2624N32 r2214S2656N32
private theorem r2214S2304N128 : Budget r2214Packed 2214 r2214Den 2304 128 12 := @join r2214Packed 2214 r2214Den 2304 64 64 8 4 r2214S2304N64 r2214S2368N64
private theorem r2214S2432N128 : Budget r2214Packed 2214 r2214Den 2432 128 8 := @join r2214Packed 2214 r2214Den 2432 64 64 4 4 r2214S2432N64 r2214S2496N64
private theorem r2214S2560N128 : Budget r2214Packed 2214 r2214Den 2560 128 14 := @join r2214Packed 2214 r2214Den 2560 64 64 4 10 r2214S2560N64 r2214S2624N64
private theorem r2214S2304N256 : Budget r2214Packed 2214 r2214Den 2304 256 20 := @join r2214Packed 2214 r2214Den 2304 128 128 12 8 r2214S2304N128 r2214S2432N128
private theorem r2214S2560N148 : Budget r2214Packed 2214 r2214Den 2560 148 15 := @join r2214Packed 2214 r2214Den 2560 128 20 14 1 r2214S2560N128 r2214S2688N20
private theorem r2214S2304N404 : Budget r2214Packed 2214 r2214Den 2304 404 35 := @join r2214Packed 2214 r2214Den 2304 256 148 20 15 r2214S2304N256 r2214S2560N148
theorem r2214Part3 : Budget r2214Packed 2214 r2214Den 2304 404 35 := r2214S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
