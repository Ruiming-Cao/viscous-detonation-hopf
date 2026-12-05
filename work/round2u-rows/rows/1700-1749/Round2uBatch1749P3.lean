import Round2uBatch1749Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1749G144 : Budget r1749Packed 1749 r1749Den 2304 16 1 := by decide +kernel
private theorem r1749G145 : Budget r1749Packed 1749 r1749Den 2320 16 1 := by decide +kernel
private theorem r1749G146 : Budget r1749Packed 1749 r1749Den 2336 16 1 := by decide +kernel
private theorem r1749G147 : Budget r1749Packed 1749 r1749Den 2352 16 1 := by decide +kernel
private theorem r1749G148 : Budget r1749Packed 1749 r1749Den 2368 16 1 := by decide +kernel
private theorem r1749G149 : Budget r1749Packed 1749 r1749Den 2384 16 1 := by decide +kernel
private theorem r1749G150 : Budget r1749Packed 1749 r1749Den 2400 16 1 := by decide +kernel
private theorem r1749G151 : Budget r1749Packed 1749 r1749Den 2416 16 1 := by decide +kernel
private theorem r1749G152 : Budget r1749Packed 1749 r1749Den 2432 16 1 := by decide +kernel
private theorem r1749G153 : Budget r1749Packed 1749 r1749Den 2448 16 1 := by decide +kernel
private theorem r1749G154 : Budget r1749Packed 1749 r1749Den 2464 16 1 := by decide +kernel
private theorem r1749G155 : Budget r1749Packed 1749 r1749Den 2480 16 1 := by decide +kernel
private theorem r1749G156 : Budget r1749Packed 1749 r1749Den 2496 16 1 := by decide +kernel
private theorem r1749G157 : Budget r1749Packed 1749 r1749Den 2512 16 1 := by decide +kernel
private theorem r1749G158 : Budget r1749Packed 1749 r1749Den 2528 16 1 := by decide +kernel
private theorem r1749G159 : Budget r1749Packed 1749 r1749Den 2544 16 1 := by decide +kernel
private theorem r1749G160 : Budget r1749Packed 1749 r1749Den 2560 16 1 := by decide +kernel
private theorem r1749G161 : Budget r1749Packed 1749 r1749Den 2576 16 1 := by decide +kernel
private theorem r1749G162 : Budget r1749Packed 1749 r1749Den 2592 16 1 := by decide +kernel
private theorem r1749G163 : Budget r1749Packed 1749 r1749Den 2608 16 1 := by decide +kernel
private theorem r1749G164 : Budget r1749Packed 1749 r1749Den 2624 16 1 := by decide +kernel
private theorem r1749G165 : Budget r1749Packed 1749 r1749Den 2640 16 1 := by decide +kernel
private theorem r1749G166 : Budget r1749Packed 1749 r1749Den 2656 16 1 := by decide +kernel
private theorem r1749G167 : Budget r1749Packed 1749 r1749Den 2672 16 1 := by decide +kernel
private theorem r1749G168 : Budget r1749Packed 1749 r1749Den 2688 16 1 := by decide +kernel
private theorem r1749G169 : Budget r1749Packed 1749 r1749Den 2704 4 0 := by decide +kernel
private theorem r1749S2304N32 : Budget r1749Packed 1749 r1749Den 2304 32 2 := @join r1749Packed 1749 r1749Den 2304 16 16 1 1 r1749G144 r1749G145
private theorem r1749S2336N32 : Budget r1749Packed 1749 r1749Den 2336 32 2 := @join r1749Packed 1749 r1749Den 2336 16 16 1 1 r1749G146 r1749G147
private theorem r1749S2368N32 : Budget r1749Packed 1749 r1749Den 2368 32 2 := @join r1749Packed 1749 r1749Den 2368 16 16 1 1 r1749G148 r1749G149
private theorem r1749S2400N32 : Budget r1749Packed 1749 r1749Den 2400 32 2 := @join r1749Packed 1749 r1749Den 2400 16 16 1 1 r1749G150 r1749G151
private theorem r1749S2432N32 : Budget r1749Packed 1749 r1749Den 2432 32 2 := @join r1749Packed 1749 r1749Den 2432 16 16 1 1 r1749G152 r1749G153
private theorem r1749S2464N32 : Budget r1749Packed 1749 r1749Den 2464 32 2 := @join r1749Packed 1749 r1749Den 2464 16 16 1 1 r1749G154 r1749G155
private theorem r1749S2496N32 : Budget r1749Packed 1749 r1749Den 2496 32 2 := @join r1749Packed 1749 r1749Den 2496 16 16 1 1 r1749G156 r1749G157
private theorem r1749S2528N32 : Budget r1749Packed 1749 r1749Den 2528 32 2 := @join r1749Packed 1749 r1749Den 2528 16 16 1 1 r1749G158 r1749G159
private theorem r1749S2560N32 : Budget r1749Packed 1749 r1749Den 2560 32 2 := @join r1749Packed 1749 r1749Den 2560 16 16 1 1 r1749G160 r1749G161
private theorem r1749S2592N32 : Budget r1749Packed 1749 r1749Den 2592 32 2 := @join r1749Packed 1749 r1749Den 2592 16 16 1 1 r1749G162 r1749G163
private theorem r1749S2624N32 : Budget r1749Packed 1749 r1749Den 2624 32 2 := @join r1749Packed 1749 r1749Den 2624 16 16 1 1 r1749G164 r1749G165
private theorem r1749S2656N32 : Budget r1749Packed 1749 r1749Den 2656 32 2 := @join r1749Packed 1749 r1749Den 2656 16 16 1 1 r1749G166 r1749G167
private theorem r1749S2688N20 : Budget r1749Packed 1749 r1749Den 2688 20 1 := @join r1749Packed 1749 r1749Den 2688 16 4 1 0 r1749G168 r1749G169
private theorem r1749S2304N64 : Budget r1749Packed 1749 r1749Den 2304 64 4 := @join r1749Packed 1749 r1749Den 2304 32 32 2 2 r1749S2304N32 r1749S2336N32
private theorem r1749S2368N64 : Budget r1749Packed 1749 r1749Den 2368 64 4 := @join r1749Packed 1749 r1749Den 2368 32 32 2 2 r1749S2368N32 r1749S2400N32
private theorem r1749S2432N64 : Budget r1749Packed 1749 r1749Den 2432 64 4 := @join r1749Packed 1749 r1749Den 2432 32 32 2 2 r1749S2432N32 r1749S2464N32
private theorem r1749S2496N64 : Budget r1749Packed 1749 r1749Den 2496 64 4 := @join r1749Packed 1749 r1749Den 2496 32 32 2 2 r1749S2496N32 r1749S2528N32
private theorem r1749S2560N64 : Budget r1749Packed 1749 r1749Den 2560 64 4 := @join r1749Packed 1749 r1749Den 2560 32 32 2 2 r1749S2560N32 r1749S2592N32
private theorem r1749S2624N64 : Budget r1749Packed 1749 r1749Den 2624 64 4 := @join r1749Packed 1749 r1749Den 2624 32 32 2 2 r1749S2624N32 r1749S2656N32
private theorem r1749S2304N128 : Budget r1749Packed 1749 r1749Den 2304 128 8 := @join r1749Packed 1749 r1749Den 2304 64 64 4 4 r1749S2304N64 r1749S2368N64
private theorem r1749S2432N128 : Budget r1749Packed 1749 r1749Den 2432 128 8 := @join r1749Packed 1749 r1749Den 2432 64 64 4 4 r1749S2432N64 r1749S2496N64
private theorem r1749S2560N128 : Budget r1749Packed 1749 r1749Den 2560 128 8 := @join r1749Packed 1749 r1749Den 2560 64 64 4 4 r1749S2560N64 r1749S2624N64
private theorem r1749S2304N256 : Budget r1749Packed 1749 r1749Den 2304 256 16 := @join r1749Packed 1749 r1749Den 2304 128 128 8 8 r1749S2304N128 r1749S2432N128
private theorem r1749S2560N148 : Budget r1749Packed 1749 r1749Den 2560 148 9 := @join r1749Packed 1749 r1749Den 2560 128 20 8 1 r1749S2560N128 r1749S2688N20
private theorem r1749S2304N404 : Budget r1749Packed 1749 r1749Den 2304 404 25 := @join r1749Packed 1749 r1749Den 2304 256 148 16 9 r1749S2304N256 r1749S2560N148
theorem r1749Part3 : Budget r1749Packed 1749 r1749Den 2304 404 25 := r1749S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
