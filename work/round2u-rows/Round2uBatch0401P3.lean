import Round2uBatch0401Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0401G144 : Budget r0401Packed 401 r0401Den 2304 16 1 := by decide +kernel
private theorem r0401G145 : Budget r0401Packed 401 r0401Den 2320 16 1 := by decide +kernel
private theorem r0401G146 : Budget r0401Packed 401 r0401Den 2336 16 1 := by decide +kernel
private theorem r0401G147 : Budget r0401Packed 401 r0401Den 2352 16 1 := by decide +kernel
private theorem r0401G148 : Budget r0401Packed 401 r0401Den 2368 16 1 := by decide +kernel
private theorem r0401G149 : Budget r0401Packed 401 r0401Den 2384 16 1 := by decide +kernel
private theorem r0401G150 : Budget r0401Packed 401 r0401Den 2400 16 1 := by decide +kernel
private theorem r0401G151 : Budget r0401Packed 401 r0401Den 2416 16 1 := by decide +kernel
private theorem r0401G152 : Budget r0401Packed 401 r0401Den 2432 16 1 := by decide +kernel
private theorem r0401G153 : Budget r0401Packed 401 r0401Den 2448 16 1 := by decide +kernel
private theorem r0401G154 : Budget r0401Packed 401 r0401Den 2464 16 1 := by decide +kernel
private theorem r0401G155 : Budget r0401Packed 401 r0401Den 2480 16 1 := by decide +kernel
private theorem r0401G156 : Budget r0401Packed 401 r0401Den 2496 16 1 := by decide +kernel
private theorem r0401G157 : Budget r0401Packed 401 r0401Den 2512 16 1 := by decide +kernel
private theorem r0401G158 : Budget r0401Packed 401 r0401Den 2528 16 1 := by decide +kernel
private theorem r0401G159 : Budget r0401Packed 401 r0401Den 2544 16 1 := by decide +kernel
private theorem r0401G160 : Budget r0401Packed 401 r0401Den 2560 16 1 := by decide +kernel
private theorem r0401G161 : Budget r0401Packed 401 r0401Den 2576 16 1 := by decide +kernel
private theorem r0401G162 : Budget r0401Packed 401 r0401Den 2592 16 1 := by decide +kernel
private theorem r0401G163 : Budget r0401Packed 401 r0401Den 2608 16 1 := by decide +kernel
private theorem r0401G164 : Budget r0401Packed 401 r0401Den 2624 16 1 := by decide +kernel
private theorem r0401G165 : Budget r0401Packed 401 r0401Den 2640 16 1 := by decide +kernel
private theorem r0401G166 : Budget r0401Packed 401 r0401Den 2656 16 1 := by decide +kernel
private theorem r0401G167 : Budget r0401Packed 401 r0401Den 2672 16 1 := by decide +kernel
private theorem r0401G168 : Budget r0401Packed 401 r0401Den 2688 16 1 := by decide +kernel
private theorem r0401G169 : Budget r0401Packed 401 r0401Den 2704 4 0 := by decide +kernel
private theorem r0401S2304N32 : Budget r0401Packed 401 r0401Den 2304 32 2 := @join r0401Packed 401 r0401Den 2304 16 16 1 1 r0401G144 r0401G145
private theorem r0401S2336N32 : Budget r0401Packed 401 r0401Den 2336 32 2 := @join r0401Packed 401 r0401Den 2336 16 16 1 1 r0401G146 r0401G147
private theorem r0401S2368N32 : Budget r0401Packed 401 r0401Den 2368 32 2 := @join r0401Packed 401 r0401Den 2368 16 16 1 1 r0401G148 r0401G149
private theorem r0401S2400N32 : Budget r0401Packed 401 r0401Den 2400 32 2 := @join r0401Packed 401 r0401Den 2400 16 16 1 1 r0401G150 r0401G151
private theorem r0401S2432N32 : Budget r0401Packed 401 r0401Den 2432 32 2 := @join r0401Packed 401 r0401Den 2432 16 16 1 1 r0401G152 r0401G153
private theorem r0401S2464N32 : Budget r0401Packed 401 r0401Den 2464 32 2 := @join r0401Packed 401 r0401Den 2464 16 16 1 1 r0401G154 r0401G155
private theorem r0401S2496N32 : Budget r0401Packed 401 r0401Den 2496 32 2 := @join r0401Packed 401 r0401Den 2496 16 16 1 1 r0401G156 r0401G157
private theorem r0401S2528N32 : Budget r0401Packed 401 r0401Den 2528 32 2 := @join r0401Packed 401 r0401Den 2528 16 16 1 1 r0401G158 r0401G159
private theorem r0401S2560N32 : Budget r0401Packed 401 r0401Den 2560 32 2 := @join r0401Packed 401 r0401Den 2560 16 16 1 1 r0401G160 r0401G161
private theorem r0401S2592N32 : Budget r0401Packed 401 r0401Den 2592 32 2 := @join r0401Packed 401 r0401Den 2592 16 16 1 1 r0401G162 r0401G163
private theorem r0401S2624N32 : Budget r0401Packed 401 r0401Den 2624 32 2 := @join r0401Packed 401 r0401Den 2624 16 16 1 1 r0401G164 r0401G165
private theorem r0401S2656N32 : Budget r0401Packed 401 r0401Den 2656 32 2 := @join r0401Packed 401 r0401Den 2656 16 16 1 1 r0401G166 r0401G167
private theorem r0401S2688N20 : Budget r0401Packed 401 r0401Den 2688 20 1 := @join r0401Packed 401 r0401Den 2688 16 4 1 0 r0401G168 r0401G169
private theorem r0401S2304N64 : Budget r0401Packed 401 r0401Den 2304 64 4 := @join r0401Packed 401 r0401Den 2304 32 32 2 2 r0401S2304N32 r0401S2336N32
private theorem r0401S2368N64 : Budget r0401Packed 401 r0401Den 2368 64 4 := @join r0401Packed 401 r0401Den 2368 32 32 2 2 r0401S2368N32 r0401S2400N32
private theorem r0401S2432N64 : Budget r0401Packed 401 r0401Den 2432 64 4 := @join r0401Packed 401 r0401Den 2432 32 32 2 2 r0401S2432N32 r0401S2464N32
private theorem r0401S2496N64 : Budget r0401Packed 401 r0401Den 2496 64 4 := @join r0401Packed 401 r0401Den 2496 32 32 2 2 r0401S2496N32 r0401S2528N32
private theorem r0401S2560N64 : Budget r0401Packed 401 r0401Den 2560 64 4 := @join r0401Packed 401 r0401Den 2560 32 32 2 2 r0401S2560N32 r0401S2592N32
private theorem r0401S2624N64 : Budget r0401Packed 401 r0401Den 2624 64 4 := @join r0401Packed 401 r0401Den 2624 32 32 2 2 r0401S2624N32 r0401S2656N32
private theorem r0401S2304N128 : Budget r0401Packed 401 r0401Den 2304 128 8 := @join r0401Packed 401 r0401Den 2304 64 64 4 4 r0401S2304N64 r0401S2368N64
private theorem r0401S2432N128 : Budget r0401Packed 401 r0401Den 2432 128 8 := @join r0401Packed 401 r0401Den 2432 64 64 4 4 r0401S2432N64 r0401S2496N64
private theorem r0401S2560N128 : Budget r0401Packed 401 r0401Den 2560 128 8 := @join r0401Packed 401 r0401Den 2560 64 64 4 4 r0401S2560N64 r0401S2624N64
private theorem r0401S2304N256 : Budget r0401Packed 401 r0401Den 2304 256 16 := @join r0401Packed 401 r0401Den 2304 128 128 8 8 r0401S2304N128 r0401S2432N128
private theorem r0401S2560N148 : Budget r0401Packed 401 r0401Den 2560 148 9 := @join r0401Packed 401 r0401Den 2560 128 20 8 1 r0401S2560N128 r0401S2688N20
private theorem r0401S2304N404 : Budget r0401Packed 401 r0401Den 2304 404 25 := @join r0401Packed 401 r0401Den 2304 256 148 16 9 r0401S2304N256 r0401S2560N148
theorem r0401Part3 : Budget r0401Packed 401 r0401Den 2304 404 25 := r0401S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
