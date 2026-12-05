import Round2uBatch2196Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2196G144 : Budget r2196Packed 2196 r2196Den 2304 16 1 := by decide +kernel
private theorem r2196G145 : Budget r2196Packed 2196 r2196Den 2320 16 1 := by decide +kernel
private theorem r2196G146 : Budget r2196Packed 2196 r2196Den 2336 16 1 := by decide +kernel
private theorem r2196G147 : Budget r2196Packed 2196 r2196Den 2352 16 1 := by decide +kernel
private theorem r2196G148 : Budget r2196Packed 2196 r2196Den 2368 16 1 := by decide +kernel
private theorem r2196G149 : Budget r2196Packed 2196 r2196Den 2384 16 1 := by decide +kernel
private theorem r2196G150 : Budget r2196Packed 2196 r2196Den 2400 16 1 := by decide +kernel
private theorem r2196G151 : Budget r2196Packed 2196 r2196Den 2416 16 1 := by decide +kernel
private theorem r2196G152 : Budget r2196Packed 2196 r2196Den 2432 16 1 := by decide +kernel
private theorem r2196G153 : Budget r2196Packed 2196 r2196Den 2448 16 1 := by decide +kernel
private theorem r2196G154 : Budget r2196Packed 2196 r2196Den 2464 16 1 := by decide +kernel
private theorem r2196G155 : Budget r2196Packed 2196 r2196Den 2480 16 1 := by decide +kernel
private theorem r2196G156 : Budget r2196Packed 2196 r2196Den 2496 16 1 := by decide +kernel
private theorem r2196G157 : Budget r2196Packed 2196 r2196Den 2512 16 1 := by decide +kernel
private theorem r2196G158 : Budget r2196Packed 2196 r2196Den 2528 16 1 := by decide +kernel
private theorem r2196G159 : Budget r2196Packed 2196 r2196Den 2544 16 1 := by decide +kernel
private theorem r2196G160 : Budget r2196Packed 2196 r2196Den 2560 16 1 := by decide +kernel
private theorem r2196G161 : Budget r2196Packed 2196 r2196Den 2576 16 1 := by decide +kernel
private theorem r2196G162 : Budget r2196Packed 2196 r2196Den 2592 16 1 := by decide +kernel
private theorem r2196G163 : Budget r2196Packed 2196 r2196Den 2608 16 1 := by decide +kernel
private theorem r2196G164 : Budget r2196Packed 2196 r2196Den 2624 16 1 := by decide +kernel
private theorem r2196G165 : Budget r2196Packed 2196 r2196Den 2640 16 1 := by decide +kernel
private theorem r2196G166 : Budget r2196Packed 2196 r2196Den 2656 16 1 := by decide +kernel
private theorem r2196G167 : Budget r2196Packed 2196 r2196Den 2672 16 1 := by decide +kernel
private theorem r2196G168 : Budget r2196Packed 2196 r2196Den 2688 16 1 := by decide +kernel
private theorem r2196G169 : Budget r2196Packed 2196 r2196Den 2704 4 0 := by decide +kernel
private theorem r2196S2304N32 : Budget r2196Packed 2196 r2196Den 2304 32 2 := @join r2196Packed 2196 r2196Den 2304 16 16 1 1 r2196G144 r2196G145
private theorem r2196S2336N32 : Budget r2196Packed 2196 r2196Den 2336 32 2 := @join r2196Packed 2196 r2196Den 2336 16 16 1 1 r2196G146 r2196G147
private theorem r2196S2368N32 : Budget r2196Packed 2196 r2196Den 2368 32 2 := @join r2196Packed 2196 r2196Den 2368 16 16 1 1 r2196G148 r2196G149
private theorem r2196S2400N32 : Budget r2196Packed 2196 r2196Den 2400 32 2 := @join r2196Packed 2196 r2196Den 2400 16 16 1 1 r2196G150 r2196G151
private theorem r2196S2432N32 : Budget r2196Packed 2196 r2196Den 2432 32 2 := @join r2196Packed 2196 r2196Den 2432 16 16 1 1 r2196G152 r2196G153
private theorem r2196S2464N32 : Budget r2196Packed 2196 r2196Den 2464 32 2 := @join r2196Packed 2196 r2196Den 2464 16 16 1 1 r2196G154 r2196G155
private theorem r2196S2496N32 : Budget r2196Packed 2196 r2196Den 2496 32 2 := @join r2196Packed 2196 r2196Den 2496 16 16 1 1 r2196G156 r2196G157
private theorem r2196S2528N32 : Budget r2196Packed 2196 r2196Den 2528 32 2 := @join r2196Packed 2196 r2196Den 2528 16 16 1 1 r2196G158 r2196G159
private theorem r2196S2560N32 : Budget r2196Packed 2196 r2196Den 2560 32 2 := @join r2196Packed 2196 r2196Den 2560 16 16 1 1 r2196G160 r2196G161
private theorem r2196S2592N32 : Budget r2196Packed 2196 r2196Den 2592 32 2 := @join r2196Packed 2196 r2196Den 2592 16 16 1 1 r2196G162 r2196G163
private theorem r2196S2624N32 : Budget r2196Packed 2196 r2196Den 2624 32 2 := @join r2196Packed 2196 r2196Den 2624 16 16 1 1 r2196G164 r2196G165
private theorem r2196S2656N32 : Budget r2196Packed 2196 r2196Den 2656 32 2 := @join r2196Packed 2196 r2196Den 2656 16 16 1 1 r2196G166 r2196G167
private theorem r2196S2688N20 : Budget r2196Packed 2196 r2196Den 2688 20 1 := @join r2196Packed 2196 r2196Den 2688 16 4 1 0 r2196G168 r2196G169
private theorem r2196S2304N64 : Budget r2196Packed 2196 r2196Den 2304 64 4 := @join r2196Packed 2196 r2196Den 2304 32 32 2 2 r2196S2304N32 r2196S2336N32
private theorem r2196S2368N64 : Budget r2196Packed 2196 r2196Den 2368 64 4 := @join r2196Packed 2196 r2196Den 2368 32 32 2 2 r2196S2368N32 r2196S2400N32
private theorem r2196S2432N64 : Budget r2196Packed 2196 r2196Den 2432 64 4 := @join r2196Packed 2196 r2196Den 2432 32 32 2 2 r2196S2432N32 r2196S2464N32
private theorem r2196S2496N64 : Budget r2196Packed 2196 r2196Den 2496 64 4 := @join r2196Packed 2196 r2196Den 2496 32 32 2 2 r2196S2496N32 r2196S2528N32
private theorem r2196S2560N64 : Budget r2196Packed 2196 r2196Den 2560 64 4 := @join r2196Packed 2196 r2196Den 2560 32 32 2 2 r2196S2560N32 r2196S2592N32
private theorem r2196S2624N64 : Budget r2196Packed 2196 r2196Den 2624 64 4 := @join r2196Packed 2196 r2196Den 2624 32 32 2 2 r2196S2624N32 r2196S2656N32
private theorem r2196S2304N128 : Budget r2196Packed 2196 r2196Den 2304 128 8 := @join r2196Packed 2196 r2196Den 2304 64 64 4 4 r2196S2304N64 r2196S2368N64
private theorem r2196S2432N128 : Budget r2196Packed 2196 r2196Den 2432 128 8 := @join r2196Packed 2196 r2196Den 2432 64 64 4 4 r2196S2432N64 r2196S2496N64
private theorem r2196S2560N128 : Budget r2196Packed 2196 r2196Den 2560 128 8 := @join r2196Packed 2196 r2196Den 2560 64 64 4 4 r2196S2560N64 r2196S2624N64
private theorem r2196S2304N256 : Budget r2196Packed 2196 r2196Den 2304 256 16 := @join r2196Packed 2196 r2196Den 2304 128 128 8 8 r2196S2304N128 r2196S2432N128
private theorem r2196S2560N148 : Budget r2196Packed 2196 r2196Den 2560 148 9 := @join r2196Packed 2196 r2196Den 2560 128 20 8 1 r2196S2560N128 r2196S2688N20
private theorem r2196S2304N404 : Budget r2196Packed 2196 r2196Den 2304 404 25 := @join r2196Packed 2196 r2196Den 2304 256 148 16 9 r2196S2304N256 r2196S2560N148
theorem r2196Part3 : Budget r2196Packed 2196 r2196Den 2304 404 25 := r2196S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
