import Round2uBatch2253Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2253G144 : Budget r2253Packed 2253 r2253Den 2304 16 6 := by decide +kernel
private theorem r2253G145 : Budget r2253Packed 2253 r2253Den 2320 16 5 := by decide +kernel
private theorem r2253G146 : Budget r2253Packed 2253 r2253Den 2336 16 3 := by decide +kernel
private theorem r2253G147 : Budget r2253Packed 2253 r2253Den 2352 16 2 := by decide +kernel
private theorem r2253G148 : Budget r2253Packed 2253 r2253Den 2368 16 2 := by decide +kernel
private theorem r2253G149 : Budget r2253Packed 2253 r2253Den 2384 16 1 := by decide +kernel
private theorem r2253G150 : Budget r2253Packed 2253 r2253Den 2400 16 1 := by decide +kernel
private theorem r2253G151 : Budget r2253Packed 2253 r2253Den 2416 16 1 := by decide +kernel
private theorem r2253G152 : Budget r2253Packed 2253 r2253Den 2432 16 1 := by decide +kernel
private theorem r2253G153 : Budget r2253Packed 2253 r2253Den 2448 16 1 := by decide +kernel
private theorem r2253G154 : Budget r2253Packed 2253 r2253Den 2464 16 1 := by decide +kernel
private theorem r2253G155 : Budget r2253Packed 2253 r2253Den 2480 16 1 := by decide +kernel
private theorem r2253G156 : Budget r2253Packed 2253 r2253Den 2496 16 1 := by decide +kernel
private theorem r2253G157 : Budget r2253Packed 2253 r2253Den 2512 16 1 := by decide +kernel
private theorem r2253G158 : Budget r2253Packed 2253 r2253Den 2528 16 1 := by decide +kernel
private theorem r2253G159 : Budget r2253Packed 2253 r2253Den 2544 16 1 := by decide +kernel
private theorem r2253G160 : Budget r2253Packed 2253 r2253Den 2560 16 2 := by decide +kernel
private theorem r2253G161 : Budget r2253Packed 2253 r2253Den 2576 16 2 := by decide +kernel
private theorem r2253G162 : Budget r2253Packed 2253 r2253Den 2592 16 2 := by decide +kernel
private theorem r2253G163 : Budget r2253Packed 2253 r2253Den 2608 16 2 := by decide +kernel
private theorem r2253G164 : Budget r2253Packed 2253 r2253Den 2624 16 4 := by decide +kernel
private theorem r2253G165 : Budget r2253Packed 2253 r2253Den 2640 16 3 := by decide +kernel
private theorem r2253G166 : Budget r2253Packed 2253 r2253Den 2656 16 4 := by decide +kernel
private theorem r2253G167 : Budget r2253Packed 2253 r2253Den 2672 16 5 := by decide +kernel
private theorem r2253G168 : Budget r2253Packed 2253 r2253Den 2688 16 1 := by decide +kernel
private theorem r2253G169 : Budget r2253Packed 2253 r2253Den 2704 4 0 := by decide +kernel
private theorem r2253S2304N32 : Budget r2253Packed 2253 r2253Den 2304 32 11 := @join r2253Packed 2253 r2253Den 2304 16 16 6 5 r2253G144 r2253G145
private theorem r2253S2336N32 : Budget r2253Packed 2253 r2253Den 2336 32 5 := @join r2253Packed 2253 r2253Den 2336 16 16 3 2 r2253G146 r2253G147
private theorem r2253S2368N32 : Budget r2253Packed 2253 r2253Den 2368 32 3 := @join r2253Packed 2253 r2253Den 2368 16 16 2 1 r2253G148 r2253G149
private theorem r2253S2400N32 : Budget r2253Packed 2253 r2253Den 2400 32 2 := @join r2253Packed 2253 r2253Den 2400 16 16 1 1 r2253G150 r2253G151
private theorem r2253S2432N32 : Budget r2253Packed 2253 r2253Den 2432 32 2 := @join r2253Packed 2253 r2253Den 2432 16 16 1 1 r2253G152 r2253G153
private theorem r2253S2464N32 : Budget r2253Packed 2253 r2253Den 2464 32 2 := @join r2253Packed 2253 r2253Den 2464 16 16 1 1 r2253G154 r2253G155
private theorem r2253S2496N32 : Budget r2253Packed 2253 r2253Den 2496 32 2 := @join r2253Packed 2253 r2253Den 2496 16 16 1 1 r2253G156 r2253G157
private theorem r2253S2528N32 : Budget r2253Packed 2253 r2253Den 2528 32 2 := @join r2253Packed 2253 r2253Den 2528 16 16 1 1 r2253G158 r2253G159
private theorem r2253S2560N32 : Budget r2253Packed 2253 r2253Den 2560 32 4 := @join r2253Packed 2253 r2253Den 2560 16 16 2 2 r2253G160 r2253G161
private theorem r2253S2592N32 : Budget r2253Packed 2253 r2253Den 2592 32 4 := @join r2253Packed 2253 r2253Den 2592 16 16 2 2 r2253G162 r2253G163
private theorem r2253S2624N32 : Budget r2253Packed 2253 r2253Den 2624 32 7 := @join r2253Packed 2253 r2253Den 2624 16 16 4 3 r2253G164 r2253G165
private theorem r2253S2656N32 : Budget r2253Packed 2253 r2253Den 2656 32 9 := @join r2253Packed 2253 r2253Den 2656 16 16 4 5 r2253G166 r2253G167
private theorem r2253S2688N20 : Budget r2253Packed 2253 r2253Den 2688 20 1 := @join r2253Packed 2253 r2253Den 2688 16 4 1 0 r2253G168 r2253G169
private theorem r2253S2304N64 : Budget r2253Packed 2253 r2253Den 2304 64 16 := @join r2253Packed 2253 r2253Den 2304 32 32 11 5 r2253S2304N32 r2253S2336N32
private theorem r2253S2368N64 : Budget r2253Packed 2253 r2253Den 2368 64 5 := @join r2253Packed 2253 r2253Den 2368 32 32 3 2 r2253S2368N32 r2253S2400N32
private theorem r2253S2432N64 : Budget r2253Packed 2253 r2253Den 2432 64 4 := @join r2253Packed 2253 r2253Den 2432 32 32 2 2 r2253S2432N32 r2253S2464N32
private theorem r2253S2496N64 : Budget r2253Packed 2253 r2253Den 2496 64 4 := @join r2253Packed 2253 r2253Den 2496 32 32 2 2 r2253S2496N32 r2253S2528N32
private theorem r2253S2560N64 : Budget r2253Packed 2253 r2253Den 2560 64 8 := @join r2253Packed 2253 r2253Den 2560 32 32 4 4 r2253S2560N32 r2253S2592N32
private theorem r2253S2624N64 : Budget r2253Packed 2253 r2253Den 2624 64 16 := @join r2253Packed 2253 r2253Den 2624 32 32 7 9 r2253S2624N32 r2253S2656N32
private theorem r2253S2304N128 : Budget r2253Packed 2253 r2253Den 2304 128 21 := @join r2253Packed 2253 r2253Den 2304 64 64 16 5 r2253S2304N64 r2253S2368N64
private theorem r2253S2432N128 : Budget r2253Packed 2253 r2253Den 2432 128 8 := @join r2253Packed 2253 r2253Den 2432 64 64 4 4 r2253S2432N64 r2253S2496N64
private theorem r2253S2560N128 : Budget r2253Packed 2253 r2253Den 2560 128 24 := @join r2253Packed 2253 r2253Den 2560 64 64 8 16 r2253S2560N64 r2253S2624N64
private theorem r2253S2304N256 : Budget r2253Packed 2253 r2253Den 2304 256 29 := @join r2253Packed 2253 r2253Den 2304 128 128 21 8 r2253S2304N128 r2253S2432N128
private theorem r2253S2560N148 : Budget r2253Packed 2253 r2253Den 2560 148 25 := @join r2253Packed 2253 r2253Den 2560 128 20 24 1 r2253S2560N128 r2253S2688N20
private theorem r2253S2304N404 : Budget r2253Packed 2253 r2253Den 2304 404 54 := @join r2253Packed 2253 r2253Den 2304 256 148 29 25 r2253S2304N256 r2253S2560N148
theorem r2253Part3 : Budget r2253Packed 2253 r2253Den 2304 404 54 := r2253S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
