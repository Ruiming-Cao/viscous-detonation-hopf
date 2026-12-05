import Round2uBatch1691Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1691G144 : Budget r1691Packed 1691 r1691Den 2304 16 1 := by decide +kernel
private theorem r1691G145 : Budget r1691Packed 1691 r1691Den 2320 16 1 := by decide +kernel
private theorem r1691G146 : Budget r1691Packed 1691 r1691Den 2336 16 1 := by decide +kernel
private theorem r1691G147 : Budget r1691Packed 1691 r1691Den 2352 16 1 := by decide +kernel
private theorem r1691G148 : Budget r1691Packed 1691 r1691Den 2368 16 1 := by decide +kernel
private theorem r1691G149 : Budget r1691Packed 1691 r1691Den 2384 16 1 := by decide +kernel
private theorem r1691G150 : Budget r1691Packed 1691 r1691Den 2400 16 1 := by decide +kernel
private theorem r1691G151 : Budget r1691Packed 1691 r1691Den 2416 16 1 := by decide +kernel
private theorem r1691G152 : Budget r1691Packed 1691 r1691Den 2432 16 1 := by decide +kernel
private theorem r1691G153 : Budget r1691Packed 1691 r1691Den 2448 16 1 := by decide +kernel
private theorem r1691G154 : Budget r1691Packed 1691 r1691Den 2464 16 1 := by decide +kernel
private theorem r1691G155 : Budget r1691Packed 1691 r1691Den 2480 16 1 := by decide +kernel
private theorem r1691G156 : Budget r1691Packed 1691 r1691Den 2496 16 1 := by decide +kernel
private theorem r1691G157 : Budget r1691Packed 1691 r1691Den 2512 16 1 := by decide +kernel
private theorem r1691G158 : Budget r1691Packed 1691 r1691Den 2528 16 1 := by decide +kernel
private theorem r1691G159 : Budget r1691Packed 1691 r1691Den 2544 16 1 := by decide +kernel
private theorem r1691G160 : Budget r1691Packed 1691 r1691Den 2560 16 1 := by decide +kernel
private theorem r1691G161 : Budget r1691Packed 1691 r1691Den 2576 16 1 := by decide +kernel
private theorem r1691G162 : Budget r1691Packed 1691 r1691Den 2592 16 1 := by decide +kernel
private theorem r1691G163 : Budget r1691Packed 1691 r1691Den 2608 16 1 := by decide +kernel
private theorem r1691G164 : Budget r1691Packed 1691 r1691Den 2624 16 1 := by decide +kernel
private theorem r1691G165 : Budget r1691Packed 1691 r1691Den 2640 16 1 := by decide +kernel
private theorem r1691G166 : Budget r1691Packed 1691 r1691Den 2656 16 1 := by decide +kernel
private theorem r1691G167 : Budget r1691Packed 1691 r1691Den 2672 16 1 := by decide +kernel
private theorem r1691G168 : Budget r1691Packed 1691 r1691Den 2688 16 1 := by decide +kernel
private theorem r1691G169 : Budget r1691Packed 1691 r1691Den 2704 4 0 := by decide +kernel
private theorem r1691S2304N32 : Budget r1691Packed 1691 r1691Den 2304 32 2 := @join r1691Packed 1691 r1691Den 2304 16 16 1 1 r1691G144 r1691G145
private theorem r1691S2336N32 : Budget r1691Packed 1691 r1691Den 2336 32 2 := @join r1691Packed 1691 r1691Den 2336 16 16 1 1 r1691G146 r1691G147
private theorem r1691S2368N32 : Budget r1691Packed 1691 r1691Den 2368 32 2 := @join r1691Packed 1691 r1691Den 2368 16 16 1 1 r1691G148 r1691G149
private theorem r1691S2400N32 : Budget r1691Packed 1691 r1691Den 2400 32 2 := @join r1691Packed 1691 r1691Den 2400 16 16 1 1 r1691G150 r1691G151
private theorem r1691S2432N32 : Budget r1691Packed 1691 r1691Den 2432 32 2 := @join r1691Packed 1691 r1691Den 2432 16 16 1 1 r1691G152 r1691G153
private theorem r1691S2464N32 : Budget r1691Packed 1691 r1691Den 2464 32 2 := @join r1691Packed 1691 r1691Den 2464 16 16 1 1 r1691G154 r1691G155
private theorem r1691S2496N32 : Budget r1691Packed 1691 r1691Den 2496 32 2 := @join r1691Packed 1691 r1691Den 2496 16 16 1 1 r1691G156 r1691G157
private theorem r1691S2528N32 : Budget r1691Packed 1691 r1691Den 2528 32 2 := @join r1691Packed 1691 r1691Den 2528 16 16 1 1 r1691G158 r1691G159
private theorem r1691S2560N32 : Budget r1691Packed 1691 r1691Den 2560 32 2 := @join r1691Packed 1691 r1691Den 2560 16 16 1 1 r1691G160 r1691G161
private theorem r1691S2592N32 : Budget r1691Packed 1691 r1691Den 2592 32 2 := @join r1691Packed 1691 r1691Den 2592 16 16 1 1 r1691G162 r1691G163
private theorem r1691S2624N32 : Budget r1691Packed 1691 r1691Den 2624 32 2 := @join r1691Packed 1691 r1691Den 2624 16 16 1 1 r1691G164 r1691G165
private theorem r1691S2656N32 : Budget r1691Packed 1691 r1691Den 2656 32 2 := @join r1691Packed 1691 r1691Den 2656 16 16 1 1 r1691G166 r1691G167
private theorem r1691S2688N20 : Budget r1691Packed 1691 r1691Den 2688 20 1 := @join r1691Packed 1691 r1691Den 2688 16 4 1 0 r1691G168 r1691G169
private theorem r1691S2304N64 : Budget r1691Packed 1691 r1691Den 2304 64 4 := @join r1691Packed 1691 r1691Den 2304 32 32 2 2 r1691S2304N32 r1691S2336N32
private theorem r1691S2368N64 : Budget r1691Packed 1691 r1691Den 2368 64 4 := @join r1691Packed 1691 r1691Den 2368 32 32 2 2 r1691S2368N32 r1691S2400N32
private theorem r1691S2432N64 : Budget r1691Packed 1691 r1691Den 2432 64 4 := @join r1691Packed 1691 r1691Den 2432 32 32 2 2 r1691S2432N32 r1691S2464N32
private theorem r1691S2496N64 : Budget r1691Packed 1691 r1691Den 2496 64 4 := @join r1691Packed 1691 r1691Den 2496 32 32 2 2 r1691S2496N32 r1691S2528N32
private theorem r1691S2560N64 : Budget r1691Packed 1691 r1691Den 2560 64 4 := @join r1691Packed 1691 r1691Den 2560 32 32 2 2 r1691S2560N32 r1691S2592N32
private theorem r1691S2624N64 : Budget r1691Packed 1691 r1691Den 2624 64 4 := @join r1691Packed 1691 r1691Den 2624 32 32 2 2 r1691S2624N32 r1691S2656N32
private theorem r1691S2304N128 : Budget r1691Packed 1691 r1691Den 2304 128 8 := @join r1691Packed 1691 r1691Den 2304 64 64 4 4 r1691S2304N64 r1691S2368N64
private theorem r1691S2432N128 : Budget r1691Packed 1691 r1691Den 2432 128 8 := @join r1691Packed 1691 r1691Den 2432 64 64 4 4 r1691S2432N64 r1691S2496N64
private theorem r1691S2560N128 : Budget r1691Packed 1691 r1691Den 2560 128 8 := @join r1691Packed 1691 r1691Den 2560 64 64 4 4 r1691S2560N64 r1691S2624N64
private theorem r1691S2304N256 : Budget r1691Packed 1691 r1691Den 2304 256 16 := @join r1691Packed 1691 r1691Den 2304 128 128 8 8 r1691S2304N128 r1691S2432N128
private theorem r1691S2560N148 : Budget r1691Packed 1691 r1691Den 2560 148 9 := @join r1691Packed 1691 r1691Den 2560 128 20 8 1 r1691S2560N128 r1691S2688N20
private theorem r1691S2304N404 : Budget r1691Packed 1691 r1691Den 2304 404 25 := @join r1691Packed 1691 r1691Den 2304 256 148 16 9 r1691S2304N256 r1691S2560N148
theorem r1691Part3 : Budget r1691Packed 1691 r1691Den 2304 404 25 := r1691S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
