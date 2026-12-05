import Round2uBatch1712Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1712G144 : Budget r1712Packed 1712 r1712Den 2304 16 1 := by decide +kernel
private theorem r1712G145 : Budget r1712Packed 1712 r1712Den 2320 16 1 := by decide +kernel
private theorem r1712G146 : Budget r1712Packed 1712 r1712Den 2336 16 1 := by decide +kernel
private theorem r1712G147 : Budget r1712Packed 1712 r1712Den 2352 16 1 := by decide +kernel
private theorem r1712G148 : Budget r1712Packed 1712 r1712Den 2368 16 1 := by decide +kernel
private theorem r1712G149 : Budget r1712Packed 1712 r1712Den 2384 16 1 := by decide +kernel
private theorem r1712G150 : Budget r1712Packed 1712 r1712Den 2400 16 1 := by decide +kernel
private theorem r1712G151 : Budget r1712Packed 1712 r1712Den 2416 16 1 := by decide +kernel
private theorem r1712G152 : Budget r1712Packed 1712 r1712Den 2432 16 1 := by decide +kernel
private theorem r1712G153 : Budget r1712Packed 1712 r1712Den 2448 16 1 := by decide +kernel
private theorem r1712G154 : Budget r1712Packed 1712 r1712Den 2464 16 1 := by decide +kernel
private theorem r1712G155 : Budget r1712Packed 1712 r1712Den 2480 16 1 := by decide +kernel
private theorem r1712G156 : Budget r1712Packed 1712 r1712Den 2496 16 1 := by decide +kernel
private theorem r1712G157 : Budget r1712Packed 1712 r1712Den 2512 16 1 := by decide +kernel
private theorem r1712G158 : Budget r1712Packed 1712 r1712Den 2528 16 1 := by decide +kernel
private theorem r1712G159 : Budget r1712Packed 1712 r1712Den 2544 16 1 := by decide +kernel
private theorem r1712G160 : Budget r1712Packed 1712 r1712Den 2560 16 1 := by decide +kernel
private theorem r1712G161 : Budget r1712Packed 1712 r1712Den 2576 16 1 := by decide +kernel
private theorem r1712G162 : Budget r1712Packed 1712 r1712Den 2592 16 1 := by decide +kernel
private theorem r1712G163 : Budget r1712Packed 1712 r1712Den 2608 16 1 := by decide +kernel
private theorem r1712G164 : Budget r1712Packed 1712 r1712Den 2624 16 1 := by decide +kernel
private theorem r1712G165 : Budget r1712Packed 1712 r1712Den 2640 16 1 := by decide +kernel
private theorem r1712G166 : Budget r1712Packed 1712 r1712Den 2656 16 1 := by decide +kernel
private theorem r1712G167 : Budget r1712Packed 1712 r1712Den 2672 16 1 := by decide +kernel
private theorem r1712G168 : Budget r1712Packed 1712 r1712Den 2688 16 1 := by decide +kernel
private theorem r1712G169 : Budget r1712Packed 1712 r1712Den 2704 4 0 := by decide +kernel
private theorem r1712S2304N32 : Budget r1712Packed 1712 r1712Den 2304 32 2 := @join r1712Packed 1712 r1712Den 2304 16 16 1 1 r1712G144 r1712G145
private theorem r1712S2336N32 : Budget r1712Packed 1712 r1712Den 2336 32 2 := @join r1712Packed 1712 r1712Den 2336 16 16 1 1 r1712G146 r1712G147
private theorem r1712S2368N32 : Budget r1712Packed 1712 r1712Den 2368 32 2 := @join r1712Packed 1712 r1712Den 2368 16 16 1 1 r1712G148 r1712G149
private theorem r1712S2400N32 : Budget r1712Packed 1712 r1712Den 2400 32 2 := @join r1712Packed 1712 r1712Den 2400 16 16 1 1 r1712G150 r1712G151
private theorem r1712S2432N32 : Budget r1712Packed 1712 r1712Den 2432 32 2 := @join r1712Packed 1712 r1712Den 2432 16 16 1 1 r1712G152 r1712G153
private theorem r1712S2464N32 : Budget r1712Packed 1712 r1712Den 2464 32 2 := @join r1712Packed 1712 r1712Den 2464 16 16 1 1 r1712G154 r1712G155
private theorem r1712S2496N32 : Budget r1712Packed 1712 r1712Den 2496 32 2 := @join r1712Packed 1712 r1712Den 2496 16 16 1 1 r1712G156 r1712G157
private theorem r1712S2528N32 : Budget r1712Packed 1712 r1712Den 2528 32 2 := @join r1712Packed 1712 r1712Den 2528 16 16 1 1 r1712G158 r1712G159
private theorem r1712S2560N32 : Budget r1712Packed 1712 r1712Den 2560 32 2 := @join r1712Packed 1712 r1712Den 2560 16 16 1 1 r1712G160 r1712G161
private theorem r1712S2592N32 : Budget r1712Packed 1712 r1712Den 2592 32 2 := @join r1712Packed 1712 r1712Den 2592 16 16 1 1 r1712G162 r1712G163
private theorem r1712S2624N32 : Budget r1712Packed 1712 r1712Den 2624 32 2 := @join r1712Packed 1712 r1712Den 2624 16 16 1 1 r1712G164 r1712G165
private theorem r1712S2656N32 : Budget r1712Packed 1712 r1712Den 2656 32 2 := @join r1712Packed 1712 r1712Den 2656 16 16 1 1 r1712G166 r1712G167
private theorem r1712S2688N20 : Budget r1712Packed 1712 r1712Den 2688 20 1 := @join r1712Packed 1712 r1712Den 2688 16 4 1 0 r1712G168 r1712G169
private theorem r1712S2304N64 : Budget r1712Packed 1712 r1712Den 2304 64 4 := @join r1712Packed 1712 r1712Den 2304 32 32 2 2 r1712S2304N32 r1712S2336N32
private theorem r1712S2368N64 : Budget r1712Packed 1712 r1712Den 2368 64 4 := @join r1712Packed 1712 r1712Den 2368 32 32 2 2 r1712S2368N32 r1712S2400N32
private theorem r1712S2432N64 : Budget r1712Packed 1712 r1712Den 2432 64 4 := @join r1712Packed 1712 r1712Den 2432 32 32 2 2 r1712S2432N32 r1712S2464N32
private theorem r1712S2496N64 : Budget r1712Packed 1712 r1712Den 2496 64 4 := @join r1712Packed 1712 r1712Den 2496 32 32 2 2 r1712S2496N32 r1712S2528N32
private theorem r1712S2560N64 : Budget r1712Packed 1712 r1712Den 2560 64 4 := @join r1712Packed 1712 r1712Den 2560 32 32 2 2 r1712S2560N32 r1712S2592N32
private theorem r1712S2624N64 : Budget r1712Packed 1712 r1712Den 2624 64 4 := @join r1712Packed 1712 r1712Den 2624 32 32 2 2 r1712S2624N32 r1712S2656N32
private theorem r1712S2304N128 : Budget r1712Packed 1712 r1712Den 2304 128 8 := @join r1712Packed 1712 r1712Den 2304 64 64 4 4 r1712S2304N64 r1712S2368N64
private theorem r1712S2432N128 : Budget r1712Packed 1712 r1712Den 2432 128 8 := @join r1712Packed 1712 r1712Den 2432 64 64 4 4 r1712S2432N64 r1712S2496N64
private theorem r1712S2560N128 : Budget r1712Packed 1712 r1712Den 2560 128 8 := @join r1712Packed 1712 r1712Den 2560 64 64 4 4 r1712S2560N64 r1712S2624N64
private theorem r1712S2304N256 : Budget r1712Packed 1712 r1712Den 2304 256 16 := @join r1712Packed 1712 r1712Den 2304 128 128 8 8 r1712S2304N128 r1712S2432N128
private theorem r1712S2560N148 : Budget r1712Packed 1712 r1712Den 2560 148 9 := @join r1712Packed 1712 r1712Den 2560 128 20 8 1 r1712S2560N128 r1712S2688N20
private theorem r1712S2304N404 : Budget r1712Packed 1712 r1712Den 2304 404 25 := @join r1712Packed 1712 r1712Den 2304 256 148 16 9 r1712S2304N256 r1712S2560N148
theorem r1712Part3 : Budget r1712Packed 1712 r1712Den 2304 404 25 := r1712S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
