import Round2uBatch0396Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0396G144 : Budget r0396Packed 396 r0396Den 2304 16 1 := by decide +kernel
private theorem r0396G145 : Budget r0396Packed 396 r0396Den 2320 16 1 := by decide +kernel
private theorem r0396G146 : Budget r0396Packed 396 r0396Den 2336 16 1 := by decide +kernel
private theorem r0396G147 : Budget r0396Packed 396 r0396Den 2352 16 1 := by decide +kernel
private theorem r0396G148 : Budget r0396Packed 396 r0396Den 2368 16 1 := by decide +kernel
private theorem r0396G149 : Budget r0396Packed 396 r0396Den 2384 16 1 := by decide +kernel
private theorem r0396G150 : Budget r0396Packed 396 r0396Den 2400 16 1 := by decide +kernel
private theorem r0396G151 : Budget r0396Packed 396 r0396Den 2416 16 1 := by decide +kernel
private theorem r0396G152 : Budget r0396Packed 396 r0396Den 2432 16 1 := by decide +kernel
private theorem r0396G153 : Budget r0396Packed 396 r0396Den 2448 16 1 := by decide +kernel
private theorem r0396G154 : Budget r0396Packed 396 r0396Den 2464 16 1 := by decide +kernel
private theorem r0396G155 : Budget r0396Packed 396 r0396Den 2480 16 1 := by decide +kernel
private theorem r0396G156 : Budget r0396Packed 396 r0396Den 2496 16 1 := by decide +kernel
private theorem r0396G157 : Budget r0396Packed 396 r0396Den 2512 16 1 := by decide +kernel
private theorem r0396G158 : Budget r0396Packed 396 r0396Den 2528 16 1 := by decide +kernel
private theorem r0396G159 : Budget r0396Packed 396 r0396Den 2544 16 1 := by decide +kernel
private theorem r0396G160 : Budget r0396Packed 396 r0396Den 2560 16 1 := by decide +kernel
private theorem r0396G161 : Budget r0396Packed 396 r0396Den 2576 16 1 := by decide +kernel
private theorem r0396G162 : Budget r0396Packed 396 r0396Den 2592 16 1 := by decide +kernel
private theorem r0396G163 : Budget r0396Packed 396 r0396Den 2608 16 1 := by decide +kernel
private theorem r0396G164 : Budget r0396Packed 396 r0396Den 2624 16 1 := by decide +kernel
private theorem r0396G165 : Budget r0396Packed 396 r0396Den 2640 16 1 := by decide +kernel
private theorem r0396G166 : Budget r0396Packed 396 r0396Den 2656 16 1 := by decide +kernel
private theorem r0396G167 : Budget r0396Packed 396 r0396Den 2672 16 1 := by decide +kernel
private theorem r0396G168 : Budget r0396Packed 396 r0396Den 2688 16 1 := by decide +kernel
private theorem r0396G169 : Budget r0396Packed 396 r0396Den 2704 4 0 := by decide +kernel
private theorem r0396S2304N32 : Budget r0396Packed 396 r0396Den 2304 32 2 := @join r0396Packed 396 r0396Den 2304 16 16 1 1 r0396G144 r0396G145
private theorem r0396S2336N32 : Budget r0396Packed 396 r0396Den 2336 32 2 := @join r0396Packed 396 r0396Den 2336 16 16 1 1 r0396G146 r0396G147
private theorem r0396S2368N32 : Budget r0396Packed 396 r0396Den 2368 32 2 := @join r0396Packed 396 r0396Den 2368 16 16 1 1 r0396G148 r0396G149
private theorem r0396S2400N32 : Budget r0396Packed 396 r0396Den 2400 32 2 := @join r0396Packed 396 r0396Den 2400 16 16 1 1 r0396G150 r0396G151
private theorem r0396S2432N32 : Budget r0396Packed 396 r0396Den 2432 32 2 := @join r0396Packed 396 r0396Den 2432 16 16 1 1 r0396G152 r0396G153
private theorem r0396S2464N32 : Budget r0396Packed 396 r0396Den 2464 32 2 := @join r0396Packed 396 r0396Den 2464 16 16 1 1 r0396G154 r0396G155
private theorem r0396S2496N32 : Budget r0396Packed 396 r0396Den 2496 32 2 := @join r0396Packed 396 r0396Den 2496 16 16 1 1 r0396G156 r0396G157
private theorem r0396S2528N32 : Budget r0396Packed 396 r0396Den 2528 32 2 := @join r0396Packed 396 r0396Den 2528 16 16 1 1 r0396G158 r0396G159
private theorem r0396S2560N32 : Budget r0396Packed 396 r0396Den 2560 32 2 := @join r0396Packed 396 r0396Den 2560 16 16 1 1 r0396G160 r0396G161
private theorem r0396S2592N32 : Budget r0396Packed 396 r0396Den 2592 32 2 := @join r0396Packed 396 r0396Den 2592 16 16 1 1 r0396G162 r0396G163
private theorem r0396S2624N32 : Budget r0396Packed 396 r0396Den 2624 32 2 := @join r0396Packed 396 r0396Den 2624 16 16 1 1 r0396G164 r0396G165
private theorem r0396S2656N32 : Budget r0396Packed 396 r0396Den 2656 32 2 := @join r0396Packed 396 r0396Den 2656 16 16 1 1 r0396G166 r0396G167
private theorem r0396S2688N20 : Budget r0396Packed 396 r0396Den 2688 20 1 := @join r0396Packed 396 r0396Den 2688 16 4 1 0 r0396G168 r0396G169
private theorem r0396S2304N64 : Budget r0396Packed 396 r0396Den 2304 64 4 := @join r0396Packed 396 r0396Den 2304 32 32 2 2 r0396S2304N32 r0396S2336N32
private theorem r0396S2368N64 : Budget r0396Packed 396 r0396Den 2368 64 4 := @join r0396Packed 396 r0396Den 2368 32 32 2 2 r0396S2368N32 r0396S2400N32
private theorem r0396S2432N64 : Budget r0396Packed 396 r0396Den 2432 64 4 := @join r0396Packed 396 r0396Den 2432 32 32 2 2 r0396S2432N32 r0396S2464N32
private theorem r0396S2496N64 : Budget r0396Packed 396 r0396Den 2496 64 4 := @join r0396Packed 396 r0396Den 2496 32 32 2 2 r0396S2496N32 r0396S2528N32
private theorem r0396S2560N64 : Budget r0396Packed 396 r0396Den 2560 64 4 := @join r0396Packed 396 r0396Den 2560 32 32 2 2 r0396S2560N32 r0396S2592N32
private theorem r0396S2624N64 : Budget r0396Packed 396 r0396Den 2624 64 4 := @join r0396Packed 396 r0396Den 2624 32 32 2 2 r0396S2624N32 r0396S2656N32
private theorem r0396S2304N128 : Budget r0396Packed 396 r0396Den 2304 128 8 := @join r0396Packed 396 r0396Den 2304 64 64 4 4 r0396S2304N64 r0396S2368N64
private theorem r0396S2432N128 : Budget r0396Packed 396 r0396Den 2432 128 8 := @join r0396Packed 396 r0396Den 2432 64 64 4 4 r0396S2432N64 r0396S2496N64
private theorem r0396S2560N128 : Budget r0396Packed 396 r0396Den 2560 128 8 := @join r0396Packed 396 r0396Den 2560 64 64 4 4 r0396S2560N64 r0396S2624N64
private theorem r0396S2304N256 : Budget r0396Packed 396 r0396Den 2304 256 16 := @join r0396Packed 396 r0396Den 2304 128 128 8 8 r0396S2304N128 r0396S2432N128
private theorem r0396S2560N148 : Budget r0396Packed 396 r0396Den 2560 148 9 := @join r0396Packed 396 r0396Den 2560 128 20 8 1 r0396S2560N128 r0396S2688N20
private theorem r0396S2304N404 : Budget r0396Packed 396 r0396Den 2304 404 25 := @join r0396Packed 396 r0396Den 2304 256 148 16 9 r0396S2304N256 r0396S2560N148
theorem r0396Part3 : Budget r0396Packed 396 r0396Den 2304 404 25 := r0396S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
