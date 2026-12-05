import Round2uBatch1671Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1671G144 : Budget r1671Packed 1671 r1671Den 2304 16 1 := by decide +kernel
private theorem r1671G145 : Budget r1671Packed 1671 r1671Den 2320 16 1 := by decide +kernel
private theorem r1671G146 : Budget r1671Packed 1671 r1671Den 2336 16 1 := by decide +kernel
private theorem r1671G147 : Budget r1671Packed 1671 r1671Den 2352 16 1 := by decide +kernel
private theorem r1671G148 : Budget r1671Packed 1671 r1671Den 2368 16 1 := by decide +kernel
private theorem r1671G149 : Budget r1671Packed 1671 r1671Den 2384 16 1 := by decide +kernel
private theorem r1671G150 : Budget r1671Packed 1671 r1671Den 2400 16 1 := by decide +kernel
private theorem r1671G151 : Budget r1671Packed 1671 r1671Den 2416 16 1 := by decide +kernel
private theorem r1671G152 : Budget r1671Packed 1671 r1671Den 2432 16 1 := by decide +kernel
private theorem r1671G153 : Budget r1671Packed 1671 r1671Den 2448 16 1 := by decide +kernel
private theorem r1671G154 : Budget r1671Packed 1671 r1671Den 2464 16 1 := by decide +kernel
private theorem r1671G155 : Budget r1671Packed 1671 r1671Den 2480 16 1 := by decide +kernel
private theorem r1671G156 : Budget r1671Packed 1671 r1671Den 2496 16 1 := by decide +kernel
private theorem r1671G157 : Budget r1671Packed 1671 r1671Den 2512 16 1 := by decide +kernel
private theorem r1671G158 : Budget r1671Packed 1671 r1671Den 2528 16 1 := by decide +kernel
private theorem r1671G159 : Budget r1671Packed 1671 r1671Den 2544 16 1 := by decide +kernel
private theorem r1671G160 : Budget r1671Packed 1671 r1671Den 2560 16 1 := by decide +kernel
private theorem r1671G161 : Budget r1671Packed 1671 r1671Den 2576 16 1 := by decide +kernel
private theorem r1671G162 : Budget r1671Packed 1671 r1671Den 2592 16 1 := by decide +kernel
private theorem r1671G163 : Budget r1671Packed 1671 r1671Den 2608 16 1 := by decide +kernel
private theorem r1671G164 : Budget r1671Packed 1671 r1671Den 2624 16 1 := by decide +kernel
private theorem r1671G165 : Budget r1671Packed 1671 r1671Den 2640 16 1 := by decide +kernel
private theorem r1671G166 : Budget r1671Packed 1671 r1671Den 2656 16 1 := by decide +kernel
private theorem r1671G167 : Budget r1671Packed 1671 r1671Den 2672 16 1 := by decide +kernel
private theorem r1671G168 : Budget r1671Packed 1671 r1671Den 2688 16 1 := by decide +kernel
private theorem r1671G169 : Budget r1671Packed 1671 r1671Den 2704 4 0 := by decide +kernel
private theorem r1671S2304N32 : Budget r1671Packed 1671 r1671Den 2304 32 2 := @join r1671Packed 1671 r1671Den 2304 16 16 1 1 r1671G144 r1671G145
private theorem r1671S2336N32 : Budget r1671Packed 1671 r1671Den 2336 32 2 := @join r1671Packed 1671 r1671Den 2336 16 16 1 1 r1671G146 r1671G147
private theorem r1671S2368N32 : Budget r1671Packed 1671 r1671Den 2368 32 2 := @join r1671Packed 1671 r1671Den 2368 16 16 1 1 r1671G148 r1671G149
private theorem r1671S2400N32 : Budget r1671Packed 1671 r1671Den 2400 32 2 := @join r1671Packed 1671 r1671Den 2400 16 16 1 1 r1671G150 r1671G151
private theorem r1671S2432N32 : Budget r1671Packed 1671 r1671Den 2432 32 2 := @join r1671Packed 1671 r1671Den 2432 16 16 1 1 r1671G152 r1671G153
private theorem r1671S2464N32 : Budget r1671Packed 1671 r1671Den 2464 32 2 := @join r1671Packed 1671 r1671Den 2464 16 16 1 1 r1671G154 r1671G155
private theorem r1671S2496N32 : Budget r1671Packed 1671 r1671Den 2496 32 2 := @join r1671Packed 1671 r1671Den 2496 16 16 1 1 r1671G156 r1671G157
private theorem r1671S2528N32 : Budget r1671Packed 1671 r1671Den 2528 32 2 := @join r1671Packed 1671 r1671Den 2528 16 16 1 1 r1671G158 r1671G159
private theorem r1671S2560N32 : Budget r1671Packed 1671 r1671Den 2560 32 2 := @join r1671Packed 1671 r1671Den 2560 16 16 1 1 r1671G160 r1671G161
private theorem r1671S2592N32 : Budget r1671Packed 1671 r1671Den 2592 32 2 := @join r1671Packed 1671 r1671Den 2592 16 16 1 1 r1671G162 r1671G163
private theorem r1671S2624N32 : Budget r1671Packed 1671 r1671Den 2624 32 2 := @join r1671Packed 1671 r1671Den 2624 16 16 1 1 r1671G164 r1671G165
private theorem r1671S2656N32 : Budget r1671Packed 1671 r1671Den 2656 32 2 := @join r1671Packed 1671 r1671Den 2656 16 16 1 1 r1671G166 r1671G167
private theorem r1671S2688N20 : Budget r1671Packed 1671 r1671Den 2688 20 1 := @join r1671Packed 1671 r1671Den 2688 16 4 1 0 r1671G168 r1671G169
private theorem r1671S2304N64 : Budget r1671Packed 1671 r1671Den 2304 64 4 := @join r1671Packed 1671 r1671Den 2304 32 32 2 2 r1671S2304N32 r1671S2336N32
private theorem r1671S2368N64 : Budget r1671Packed 1671 r1671Den 2368 64 4 := @join r1671Packed 1671 r1671Den 2368 32 32 2 2 r1671S2368N32 r1671S2400N32
private theorem r1671S2432N64 : Budget r1671Packed 1671 r1671Den 2432 64 4 := @join r1671Packed 1671 r1671Den 2432 32 32 2 2 r1671S2432N32 r1671S2464N32
private theorem r1671S2496N64 : Budget r1671Packed 1671 r1671Den 2496 64 4 := @join r1671Packed 1671 r1671Den 2496 32 32 2 2 r1671S2496N32 r1671S2528N32
private theorem r1671S2560N64 : Budget r1671Packed 1671 r1671Den 2560 64 4 := @join r1671Packed 1671 r1671Den 2560 32 32 2 2 r1671S2560N32 r1671S2592N32
private theorem r1671S2624N64 : Budget r1671Packed 1671 r1671Den 2624 64 4 := @join r1671Packed 1671 r1671Den 2624 32 32 2 2 r1671S2624N32 r1671S2656N32
private theorem r1671S2304N128 : Budget r1671Packed 1671 r1671Den 2304 128 8 := @join r1671Packed 1671 r1671Den 2304 64 64 4 4 r1671S2304N64 r1671S2368N64
private theorem r1671S2432N128 : Budget r1671Packed 1671 r1671Den 2432 128 8 := @join r1671Packed 1671 r1671Den 2432 64 64 4 4 r1671S2432N64 r1671S2496N64
private theorem r1671S2560N128 : Budget r1671Packed 1671 r1671Den 2560 128 8 := @join r1671Packed 1671 r1671Den 2560 64 64 4 4 r1671S2560N64 r1671S2624N64
private theorem r1671S2304N256 : Budget r1671Packed 1671 r1671Den 2304 256 16 := @join r1671Packed 1671 r1671Den 2304 128 128 8 8 r1671S2304N128 r1671S2432N128
private theorem r1671S2560N148 : Budget r1671Packed 1671 r1671Den 2560 148 9 := @join r1671Packed 1671 r1671Den 2560 128 20 8 1 r1671S2560N128 r1671S2688N20
private theorem r1671S2304N404 : Budget r1671Packed 1671 r1671Den 2304 404 25 := @join r1671Packed 1671 r1671Den 2304 256 148 16 9 r1671S2304N256 r1671S2560N148
theorem r1671Part3 : Budget r1671Packed 1671 r1671Den 2304 404 25 := r1671S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
