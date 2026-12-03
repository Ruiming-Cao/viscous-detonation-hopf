import Round2uBatch0196Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0196G144 : Budget r0196Packed 196 r0196Den 2304 16 1 := by decide +kernel
private theorem r0196G145 : Budget r0196Packed 196 r0196Den 2320 16 1 := by decide +kernel
private theorem r0196G146 : Budget r0196Packed 196 r0196Den 2336 16 1 := by decide +kernel
private theorem r0196G147 : Budget r0196Packed 196 r0196Den 2352 16 1 := by decide +kernel
private theorem r0196G148 : Budget r0196Packed 196 r0196Den 2368 16 1 := by decide +kernel
private theorem r0196G149 : Budget r0196Packed 196 r0196Den 2384 16 1 := by decide +kernel
private theorem r0196G150 : Budget r0196Packed 196 r0196Den 2400 16 1 := by decide +kernel
private theorem r0196G151 : Budget r0196Packed 196 r0196Den 2416 16 1 := by decide +kernel
private theorem r0196G152 : Budget r0196Packed 196 r0196Den 2432 16 1 := by decide +kernel
private theorem r0196G153 : Budget r0196Packed 196 r0196Den 2448 16 1 := by decide +kernel
private theorem r0196G154 : Budget r0196Packed 196 r0196Den 2464 16 1 := by decide +kernel
private theorem r0196G155 : Budget r0196Packed 196 r0196Den 2480 16 1 := by decide +kernel
private theorem r0196G156 : Budget r0196Packed 196 r0196Den 2496 16 1 := by decide +kernel
private theorem r0196G157 : Budget r0196Packed 196 r0196Den 2512 16 1 := by decide +kernel
private theorem r0196G158 : Budget r0196Packed 196 r0196Den 2528 16 1 := by decide +kernel
private theorem r0196G159 : Budget r0196Packed 196 r0196Den 2544 16 1 := by decide +kernel
private theorem r0196G160 : Budget r0196Packed 196 r0196Den 2560 16 1 := by decide +kernel
private theorem r0196G161 : Budget r0196Packed 196 r0196Den 2576 16 1 := by decide +kernel
private theorem r0196G162 : Budget r0196Packed 196 r0196Den 2592 16 1 := by decide +kernel
private theorem r0196G163 : Budget r0196Packed 196 r0196Den 2608 16 1 := by decide +kernel
private theorem r0196G164 : Budget r0196Packed 196 r0196Den 2624 16 1 := by decide +kernel
private theorem r0196G165 : Budget r0196Packed 196 r0196Den 2640 16 1 := by decide +kernel
private theorem r0196G166 : Budget r0196Packed 196 r0196Den 2656 16 1 := by decide +kernel
private theorem r0196G167 : Budget r0196Packed 196 r0196Den 2672 16 1 := by decide +kernel
private theorem r0196G168 : Budget r0196Packed 196 r0196Den 2688 16 1 := by decide +kernel
private theorem r0196G169 : Budget r0196Packed 196 r0196Den 2704 4 0 := by decide +kernel
private theorem r0196S2304N32 : Budget r0196Packed 196 r0196Den 2304 32 2 := @join r0196Packed 196 r0196Den 2304 16 16 1 1 r0196G144 r0196G145
private theorem r0196S2336N32 : Budget r0196Packed 196 r0196Den 2336 32 2 := @join r0196Packed 196 r0196Den 2336 16 16 1 1 r0196G146 r0196G147
private theorem r0196S2368N32 : Budget r0196Packed 196 r0196Den 2368 32 2 := @join r0196Packed 196 r0196Den 2368 16 16 1 1 r0196G148 r0196G149
private theorem r0196S2400N32 : Budget r0196Packed 196 r0196Den 2400 32 2 := @join r0196Packed 196 r0196Den 2400 16 16 1 1 r0196G150 r0196G151
private theorem r0196S2432N32 : Budget r0196Packed 196 r0196Den 2432 32 2 := @join r0196Packed 196 r0196Den 2432 16 16 1 1 r0196G152 r0196G153
private theorem r0196S2464N32 : Budget r0196Packed 196 r0196Den 2464 32 2 := @join r0196Packed 196 r0196Den 2464 16 16 1 1 r0196G154 r0196G155
private theorem r0196S2496N32 : Budget r0196Packed 196 r0196Den 2496 32 2 := @join r0196Packed 196 r0196Den 2496 16 16 1 1 r0196G156 r0196G157
private theorem r0196S2528N32 : Budget r0196Packed 196 r0196Den 2528 32 2 := @join r0196Packed 196 r0196Den 2528 16 16 1 1 r0196G158 r0196G159
private theorem r0196S2560N32 : Budget r0196Packed 196 r0196Den 2560 32 2 := @join r0196Packed 196 r0196Den 2560 16 16 1 1 r0196G160 r0196G161
private theorem r0196S2592N32 : Budget r0196Packed 196 r0196Den 2592 32 2 := @join r0196Packed 196 r0196Den 2592 16 16 1 1 r0196G162 r0196G163
private theorem r0196S2624N32 : Budget r0196Packed 196 r0196Den 2624 32 2 := @join r0196Packed 196 r0196Den 2624 16 16 1 1 r0196G164 r0196G165
private theorem r0196S2656N32 : Budget r0196Packed 196 r0196Den 2656 32 2 := @join r0196Packed 196 r0196Den 2656 16 16 1 1 r0196G166 r0196G167
private theorem r0196S2688N20 : Budget r0196Packed 196 r0196Den 2688 20 1 := @join r0196Packed 196 r0196Den 2688 16 4 1 0 r0196G168 r0196G169
private theorem r0196S2304N64 : Budget r0196Packed 196 r0196Den 2304 64 4 := @join r0196Packed 196 r0196Den 2304 32 32 2 2 r0196S2304N32 r0196S2336N32
private theorem r0196S2368N64 : Budget r0196Packed 196 r0196Den 2368 64 4 := @join r0196Packed 196 r0196Den 2368 32 32 2 2 r0196S2368N32 r0196S2400N32
private theorem r0196S2432N64 : Budget r0196Packed 196 r0196Den 2432 64 4 := @join r0196Packed 196 r0196Den 2432 32 32 2 2 r0196S2432N32 r0196S2464N32
private theorem r0196S2496N64 : Budget r0196Packed 196 r0196Den 2496 64 4 := @join r0196Packed 196 r0196Den 2496 32 32 2 2 r0196S2496N32 r0196S2528N32
private theorem r0196S2560N64 : Budget r0196Packed 196 r0196Den 2560 64 4 := @join r0196Packed 196 r0196Den 2560 32 32 2 2 r0196S2560N32 r0196S2592N32
private theorem r0196S2624N64 : Budget r0196Packed 196 r0196Den 2624 64 4 := @join r0196Packed 196 r0196Den 2624 32 32 2 2 r0196S2624N32 r0196S2656N32
private theorem r0196S2304N128 : Budget r0196Packed 196 r0196Den 2304 128 8 := @join r0196Packed 196 r0196Den 2304 64 64 4 4 r0196S2304N64 r0196S2368N64
private theorem r0196S2432N128 : Budget r0196Packed 196 r0196Den 2432 128 8 := @join r0196Packed 196 r0196Den 2432 64 64 4 4 r0196S2432N64 r0196S2496N64
private theorem r0196S2560N128 : Budget r0196Packed 196 r0196Den 2560 128 8 := @join r0196Packed 196 r0196Den 2560 64 64 4 4 r0196S2560N64 r0196S2624N64
private theorem r0196S2304N256 : Budget r0196Packed 196 r0196Den 2304 256 16 := @join r0196Packed 196 r0196Den 2304 128 128 8 8 r0196S2304N128 r0196S2432N128
private theorem r0196S2560N148 : Budget r0196Packed 196 r0196Den 2560 148 9 := @join r0196Packed 196 r0196Den 2560 128 20 8 1 r0196S2560N128 r0196S2688N20
private theorem r0196S2304N404 : Budget r0196Packed 196 r0196Den 2304 404 25 := @join r0196Packed 196 r0196Den 2304 256 148 16 9 r0196S2304N256 r0196S2560N148
theorem r0196Part3 : Budget r0196Packed 196 r0196Den 2304 404 25 := r0196S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
