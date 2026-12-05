import Round2uBatch2198Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2198G144 : Budget r2198Packed 2198 r2198Den 2304 16 3 := by decide +kernel
private theorem r2198G145 : Budget r2198Packed 2198 r2198Den 2320 16 3 := by decide +kernel
private theorem r2198G146 : Budget r2198Packed 2198 r2198Den 2336 16 2 := by decide +kernel
private theorem r2198G147 : Budget r2198Packed 2198 r2198Den 2352 16 1 := by decide +kernel
private theorem r2198G148 : Budget r2198Packed 2198 r2198Den 2368 16 1 := by decide +kernel
private theorem r2198G149 : Budget r2198Packed 2198 r2198Den 2384 16 1 := by decide +kernel
private theorem r2198G150 : Budget r2198Packed 2198 r2198Den 2400 16 1 := by decide +kernel
private theorem r2198G151 : Budget r2198Packed 2198 r2198Den 2416 16 1 := by decide +kernel
private theorem r2198G152 : Budget r2198Packed 2198 r2198Den 2432 16 1 := by decide +kernel
private theorem r2198G153 : Budget r2198Packed 2198 r2198Den 2448 16 1 := by decide +kernel
private theorem r2198G154 : Budget r2198Packed 2198 r2198Den 2464 16 1 := by decide +kernel
private theorem r2198G155 : Budget r2198Packed 2198 r2198Den 2480 16 1 := by decide +kernel
private theorem r2198G156 : Budget r2198Packed 2198 r2198Den 2496 16 1 := by decide +kernel
private theorem r2198G157 : Budget r2198Packed 2198 r2198Den 2512 16 1 := by decide +kernel
private theorem r2198G158 : Budget r2198Packed 2198 r2198Den 2528 16 1 := by decide +kernel
private theorem r2198G159 : Budget r2198Packed 2198 r2198Den 2544 16 1 := by decide +kernel
private theorem r2198G160 : Budget r2198Packed 2198 r2198Den 2560 16 1 := by decide +kernel
private theorem r2198G161 : Budget r2198Packed 2198 r2198Den 2576 16 1 := by decide +kernel
private theorem r2198G162 : Budget r2198Packed 2198 r2198Den 2592 16 1 := by decide +kernel
private theorem r2198G163 : Budget r2198Packed 2198 r2198Den 2608 16 1 := by decide +kernel
private theorem r2198G164 : Budget r2198Packed 2198 r2198Den 2624 16 2 := by decide +kernel
private theorem r2198G165 : Budget r2198Packed 2198 r2198Den 2640 16 2 := by decide +kernel
private theorem r2198G166 : Budget r2198Packed 2198 r2198Den 2656 16 3 := by decide +kernel
private theorem r2198G167 : Budget r2198Packed 2198 r2198Den 2672 16 2 := by decide +kernel
private theorem r2198G168 : Budget r2198Packed 2198 r2198Den 2688 16 1 := by decide +kernel
private theorem r2198G169 : Budget r2198Packed 2198 r2198Den 2704 4 0 := by decide +kernel
private theorem r2198S2304N32 : Budget r2198Packed 2198 r2198Den 2304 32 6 := @join r2198Packed 2198 r2198Den 2304 16 16 3 3 r2198G144 r2198G145
private theorem r2198S2336N32 : Budget r2198Packed 2198 r2198Den 2336 32 3 := @join r2198Packed 2198 r2198Den 2336 16 16 2 1 r2198G146 r2198G147
private theorem r2198S2368N32 : Budget r2198Packed 2198 r2198Den 2368 32 2 := @join r2198Packed 2198 r2198Den 2368 16 16 1 1 r2198G148 r2198G149
private theorem r2198S2400N32 : Budget r2198Packed 2198 r2198Den 2400 32 2 := @join r2198Packed 2198 r2198Den 2400 16 16 1 1 r2198G150 r2198G151
private theorem r2198S2432N32 : Budget r2198Packed 2198 r2198Den 2432 32 2 := @join r2198Packed 2198 r2198Den 2432 16 16 1 1 r2198G152 r2198G153
private theorem r2198S2464N32 : Budget r2198Packed 2198 r2198Den 2464 32 2 := @join r2198Packed 2198 r2198Den 2464 16 16 1 1 r2198G154 r2198G155
private theorem r2198S2496N32 : Budget r2198Packed 2198 r2198Den 2496 32 2 := @join r2198Packed 2198 r2198Den 2496 16 16 1 1 r2198G156 r2198G157
private theorem r2198S2528N32 : Budget r2198Packed 2198 r2198Den 2528 32 2 := @join r2198Packed 2198 r2198Den 2528 16 16 1 1 r2198G158 r2198G159
private theorem r2198S2560N32 : Budget r2198Packed 2198 r2198Den 2560 32 2 := @join r2198Packed 2198 r2198Den 2560 16 16 1 1 r2198G160 r2198G161
private theorem r2198S2592N32 : Budget r2198Packed 2198 r2198Den 2592 32 2 := @join r2198Packed 2198 r2198Den 2592 16 16 1 1 r2198G162 r2198G163
private theorem r2198S2624N32 : Budget r2198Packed 2198 r2198Den 2624 32 4 := @join r2198Packed 2198 r2198Den 2624 16 16 2 2 r2198G164 r2198G165
private theorem r2198S2656N32 : Budget r2198Packed 2198 r2198Den 2656 32 5 := @join r2198Packed 2198 r2198Den 2656 16 16 3 2 r2198G166 r2198G167
private theorem r2198S2688N20 : Budget r2198Packed 2198 r2198Den 2688 20 1 := @join r2198Packed 2198 r2198Den 2688 16 4 1 0 r2198G168 r2198G169
private theorem r2198S2304N64 : Budget r2198Packed 2198 r2198Den 2304 64 9 := @join r2198Packed 2198 r2198Den 2304 32 32 6 3 r2198S2304N32 r2198S2336N32
private theorem r2198S2368N64 : Budget r2198Packed 2198 r2198Den 2368 64 4 := @join r2198Packed 2198 r2198Den 2368 32 32 2 2 r2198S2368N32 r2198S2400N32
private theorem r2198S2432N64 : Budget r2198Packed 2198 r2198Den 2432 64 4 := @join r2198Packed 2198 r2198Den 2432 32 32 2 2 r2198S2432N32 r2198S2464N32
private theorem r2198S2496N64 : Budget r2198Packed 2198 r2198Den 2496 64 4 := @join r2198Packed 2198 r2198Den 2496 32 32 2 2 r2198S2496N32 r2198S2528N32
private theorem r2198S2560N64 : Budget r2198Packed 2198 r2198Den 2560 64 4 := @join r2198Packed 2198 r2198Den 2560 32 32 2 2 r2198S2560N32 r2198S2592N32
private theorem r2198S2624N64 : Budget r2198Packed 2198 r2198Den 2624 64 9 := @join r2198Packed 2198 r2198Den 2624 32 32 4 5 r2198S2624N32 r2198S2656N32
private theorem r2198S2304N128 : Budget r2198Packed 2198 r2198Den 2304 128 13 := @join r2198Packed 2198 r2198Den 2304 64 64 9 4 r2198S2304N64 r2198S2368N64
private theorem r2198S2432N128 : Budget r2198Packed 2198 r2198Den 2432 128 8 := @join r2198Packed 2198 r2198Den 2432 64 64 4 4 r2198S2432N64 r2198S2496N64
private theorem r2198S2560N128 : Budget r2198Packed 2198 r2198Den 2560 128 13 := @join r2198Packed 2198 r2198Den 2560 64 64 4 9 r2198S2560N64 r2198S2624N64
private theorem r2198S2304N256 : Budget r2198Packed 2198 r2198Den 2304 256 21 := @join r2198Packed 2198 r2198Den 2304 128 128 13 8 r2198S2304N128 r2198S2432N128
private theorem r2198S2560N148 : Budget r2198Packed 2198 r2198Den 2560 148 14 := @join r2198Packed 2198 r2198Den 2560 128 20 13 1 r2198S2560N128 r2198S2688N20
private theorem r2198S2304N404 : Budget r2198Packed 2198 r2198Den 2304 404 35 := @join r2198Packed 2198 r2198Den 2304 256 148 21 14 r2198S2304N256 r2198S2560N148
theorem r2198Part3 : Budget r2198Packed 2198 r2198Den 2304 404 35 := r2198S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
