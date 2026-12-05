import Round2uBatch2276Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2276G144 : Budget r2276Packed 2276 r2276Den 2304 16 7 := by decide +kernel
private theorem r2276G145 : Budget r2276Packed 2276 r2276Den 2320 16 5 := by decide +kernel
private theorem r2276G146 : Budget r2276Packed 2276 r2276Den 2336 16 2 := by decide +kernel
private theorem r2276G147 : Budget r2276Packed 2276 r2276Den 2352 16 2 := by decide +kernel
private theorem r2276G148 : Budget r2276Packed 2276 r2276Den 2368 16 1 := by decide +kernel
private theorem r2276G149 : Budget r2276Packed 2276 r2276Den 2384 16 1 := by decide +kernel
private theorem r2276G150 : Budget r2276Packed 2276 r2276Den 2400 16 1 := by decide +kernel
private theorem r2276G151 : Budget r2276Packed 2276 r2276Den 2416 16 1 := by decide +kernel
private theorem r2276G152 : Budget r2276Packed 2276 r2276Den 2432 16 1 := by decide +kernel
private theorem r2276G153 : Budget r2276Packed 2276 r2276Den 2448 16 1 := by decide +kernel
private theorem r2276G154 : Budget r2276Packed 2276 r2276Den 2464 16 1 := by decide +kernel
private theorem r2276G155 : Budget r2276Packed 2276 r2276Den 2480 16 1 := by decide +kernel
private theorem r2276G156 : Budget r2276Packed 2276 r2276Den 2496 16 1 := by decide +kernel
private theorem r2276G157 : Budget r2276Packed 2276 r2276Den 2512 16 1 := by decide +kernel
private theorem r2276G158 : Budget r2276Packed 2276 r2276Den 2528 16 1 := by decide +kernel
private theorem r2276G159 : Budget r2276Packed 2276 r2276Den 2544 16 1 := by decide +kernel
private theorem r2276G160 : Budget r2276Packed 2276 r2276Den 2560 16 1 := by decide +kernel
private theorem r2276G161 : Budget r2276Packed 2276 r2276Den 2576 16 2 := by decide +kernel
private theorem r2276G162 : Budget r2276Packed 2276 r2276Den 2592 16 2 := by decide +kernel
private theorem r2276G163 : Budget r2276Packed 2276 r2276Den 2608 16 2 := by decide +kernel
private theorem r2276G164 : Budget r2276Packed 2276 r2276Den 2624 16 2 := by decide +kernel
private theorem r2276G165 : Budget r2276Packed 2276 r2276Den 2640 16 3 := by decide +kernel
private theorem r2276G166 : Budget r2276Packed 2276 r2276Den 2656 16 3 := by decide +kernel
private theorem r2276G167 : Budget r2276Packed 2276 r2276Den 2672 16 4 := by decide +kernel
private theorem r2276G168 : Budget r2276Packed 2276 r2276Den 2688 16 1 := by decide +kernel
private theorem r2276G169 : Budget r2276Packed 2276 r2276Den 2704 4 0 := by decide +kernel
private theorem r2276S2304N32 : Budget r2276Packed 2276 r2276Den 2304 32 12 := @join r2276Packed 2276 r2276Den 2304 16 16 7 5 r2276G144 r2276G145
private theorem r2276S2336N32 : Budget r2276Packed 2276 r2276Den 2336 32 4 := @join r2276Packed 2276 r2276Den 2336 16 16 2 2 r2276G146 r2276G147
private theorem r2276S2368N32 : Budget r2276Packed 2276 r2276Den 2368 32 2 := @join r2276Packed 2276 r2276Den 2368 16 16 1 1 r2276G148 r2276G149
private theorem r2276S2400N32 : Budget r2276Packed 2276 r2276Den 2400 32 2 := @join r2276Packed 2276 r2276Den 2400 16 16 1 1 r2276G150 r2276G151
private theorem r2276S2432N32 : Budget r2276Packed 2276 r2276Den 2432 32 2 := @join r2276Packed 2276 r2276Den 2432 16 16 1 1 r2276G152 r2276G153
private theorem r2276S2464N32 : Budget r2276Packed 2276 r2276Den 2464 32 2 := @join r2276Packed 2276 r2276Den 2464 16 16 1 1 r2276G154 r2276G155
private theorem r2276S2496N32 : Budget r2276Packed 2276 r2276Den 2496 32 2 := @join r2276Packed 2276 r2276Den 2496 16 16 1 1 r2276G156 r2276G157
private theorem r2276S2528N32 : Budget r2276Packed 2276 r2276Den 2528 32 2 := @join r2276Packed 2276 r2276Den 2528 16 16 1 1 r2276G158 r2276G159
private theorem r2276S2560N32 : Budget r2276Packed 2276 r2276Den 2560 32 3 := @join r2276Packed 2276 r2276Den 2560 16 16 1 2 r2276G160 r2276G161
private theorem r2276S2592N32 : Budget r2276Packed 2276 r2276Den 2592 32 4 := @join r2276Packed 2276 r2276Den 2592 16 16 2 2 r2276G162 r2276G163
private theorem r2276S2624N32 : Budget r2276Packed 2276 r2276Den 2624 32 5 := @join r2276Packed 2276 r2276Den 2624 16 16 2 3 r2276G164 r2276G165
private theorem r2276S2656N32 : Budget r2276Packed 2276 r2276Den 2656 32 7 := @join r2276Packed 2276 r2276Den 2656 16 16 3 4 r2276G166 r2276G167
private theorem r2276S2688N20 : Budget r2276Packed 2276 r2276Den 2688 20 1 := @join r2276Packed 2276 r2276Den 2688 16 4 1 0 r2276G168 r2276G169
private theorem r2276S2304N64 : Budget r2276Packed 2276 r2276Den 2304 64 16 := @join r2276Packed 2276 r2276Den 2304 32 32 12 4 r2276S2304N32 r2276S2336N32
private theorem r2276S2368N64 : Budget r2276Packed 2276 r2276Den 2368 64 4 := @join r2276Packed 2276 r2276Den 2368 32 32 2 2 r2276S2368N32 r2276S2400N32
private theorem r2276S2432N64 : Budget r2276Packed 2276 r2276Den 2432 64 4 := @join r2276Packed 2276 r2276Den 2432 32 32 2 2 r2276S2432N32 r2276S2464N32
private theorem r2276S2496N64 : Budget r2276Packed 2276 r2276Den 2496 64 4 := @join r2276Packed 2276 r2276Den 2496 32 32 2 2 r2276S2496N32 r2276S2528N32
private theorem r2276S2560N64 : Budget r2276Packed 2276 r2276Den 2560 64 7 := @join r2276Packed 2276 r2276Den 2560 32 32 3 4 r2276S2560N32 r2276S2592N32
private theorem r2276S2624N64 : Budget r2276Packed 2276 r2276Den 2624 64 12 := @join r2276Packed 2276 r2276Den 2624 32 32 5 7 r2276S2624N32 r2276S2656N32
private theorem r2276S2304N128 : Budget r2276Packed 2276 r2276Den 2304 128 20 := @join r2276Packed 2276 r2276Den 2304 64 64 16 4 r2276S2304N64 r2276S2368N64
private theorem r2276S2432N128 : Budget r2276Packed 2276 r2276Den 2432 128 8 := @join r2276Packed 2276 r2276Den 2432 64 64 4 4 r2276S2432N64 r2276S2496N64
private theorem r2276S2560N128 : Budget r2276Packed 2276 r2276Den 2560 128 19 := @join r2276Packed 2276 r2276Den 2560 64 64 7 12 r2276S2560N64 r2276S2624N64
private theorem r2276S2304N256 : Budget r2276Packed 2276 r2276Den 2304 256 28 := @join r2276Packed 2276 r2276Den 2304 128 128 20 8 r2276S2304N128 r2276S2432N128
private theorem r2276S2560N148 : Budget r2276Packed 2276 r2276Den 2560 148 20 := @join r2276Packed 2276 r2276Den 2560 128 20 19 1 r2276S2560N128 r2276S2688N20
private theorem r2276S2304N404 : Budget r2276Packed 2276 r2276Den 2304 404 48 := @join r2276Packed 2276 r2276Den 2304 256 148 28 20 r2276S2304N256 r2276S2560N148
theorem r2276Part3 : Budget r2276Packed 2276 r2276Den 2304 404 48 := r2276S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
