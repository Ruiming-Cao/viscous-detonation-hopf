import Round2uBatch2401Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2401G144 : Budget r2401Packed 2401 r2401Den 2304 16 1 := by decide +kernel
private theorem r2401G145 : Budget r2401Packed 2401 r2401Den 2320 16 1 := by decide +kernel
private theorem r2401G146 : Budget r2401Packed 2401 r2401Den 2336 16 1 := by decide +kernel
private theorem r2401G147 : Budget r2401Packed 2401 r2401Den 2352 16 1 := by decide +kernel
private theorem r2401G148 : Budget r2401Packed 2401 r2401Den 2368 16 2 := by decide +kernel
private theorem r2401G149 : Budget r2401Packed 2401 r2401Den 2384 16 36 := by decide +kernel
private theorem r2401G150 : Budget r2401Packed 2401 r2401Den 2400 16 38 := by decide +kernel
private theorem r2401G151 : Budget r2401Packed 2401 r2401Den 2416 16 27 := by decide +kernel
private theorem r2401G152 : Budget r2401Packed 2401 r2401Den 2432 16 31 := by decide +kernel
private theorem r2401G153 : Budget r2401Packed 2401 r2401Den 2448 16 22 := by decide +kernel
private theorem r2401G154 : Budget r2401Packed 2401 r2401Den 2464 16 19 := by decide +kernel
private theorem r2401G155 : Budget r2401Packed 2401 r2401Den 2480 16 21 := by decide +kernel
private theorem r2401G156 : Budget r2401Packed 2401 r2401Den 2496 16 17 := by decide +kernel
private theorem r2401G157 : Budget r2401Packed 2401 r2401Den 2512 16 24 := by decide +kernel
private theorem r2401G158 : Budget r2401Packed 2401 r2401Den 2528 16 29 := by decide +kernel
private theorem r2401G159 : Budget r2401Packed 2401 r2401Den 2544 16 36 := by decide +kernel
private theorem r2401G160 : Budget r2401Packed 2401 r2401Den 2560 16 44 := by decide +kernel
private theorem r2401G161 : Budget r2401Packed 2401 r2401Den 2576 16 75 := by decide +kernel
private theorem r2401G162 : Budget r2401Packed 2401 r2401Den 2592 16 56 := by decide +kernel
private theorem r2401G163 : Budget r2401Packed 2401 r2401Den 2608 16 111 := by decide +kernel
private theorem r2401G164 : Budget r2401Packed 2401 r2401Den 2624 16 70 := by decide +kernel
private theorem r2401G165 : Budget r2401Packed 2401 r2401Den 2640 16 181 := by decide +kernel
private theorem r2401G166 : Budget r2401Packed 2401 r2401Den 2656 16 186 := by decide +kernel
private theorem r2401G167 : Budget r2401Packed 2401 r2401Den 2672 16 108 := by decide +kernel
private theorem r2401G168 : Budget r2401Packed 2401 r2401Den 2688 16 5 := by decide +kernel
private theorem r2401G169 : Budget r2401Packed 2401 r2401Den 2704 4 0 := by decide +kernel
private theorem r2401S2304N32 : Budget r2401Packed 2401 r2401Den 2304 32 2 := @join r2401Packed 2401 r2401Den 2304 16 16 1 1 r2401G144 r2401G145
private theorem r2401S2336N32 : Budget r2401Packed 2401 r2401Den 2336 32 2 := @join r2401Packed 2401 r2401Den 2336 16 16 1 1 r2401G146 r2401G147
private theorem r2401S2368N32 : Budget r2401Packed 2401 r2401Den 2368 32 38 := @join r2401Packed 2401 r2401Den 2368 16 16 2 36 r2401G148 r2401G149
private theorem r2401S2400N32 : Budget r2401Packed 2401 r2401Den 2400 32 65 := @join r2401Packed 2401 r2401Den 2400 16 16 38 27 r2401G150 r2401G151
private theorem r2401S2432N32 : Budget r2401Packed 2401 r2401Den 2432 32 53 := @join r2401Packed 2401 r2401Den 2432 16 16 31 22 r2401G152 r2401G153
private theorem r2401S2464N32 : Budget r2401Packed 2401 r2401Den 2464 32 40 := @join r2401Packed 2401 r2401Den 2464 16 16 19 21 r2401G154 r2401G155
private theorem r2401S2496N32 : Budget r2401Packed 2401 r2401Den 2496 32 41 := @join r2401Packed 2401 r2401Den 2496 16 16 17 24 r2401G156 r2401G157
private theorem r2401S2528N32 : Budget r2401Packed 2401 r2401Den 2528 32 65 := @join r2401Packed 2401 r2401Den 2528 16 16 29 36 r2401G158 r2401G159
private theorem r2401S2560N32 : Budget r2401Packed 2401 r2401Den 2560 32 119 := @join r2401Packed 2401 r2401Den 2560 16 16 44 75 r2401G160 r2401G161
private theorem r2401S2592N32 : Budget r2401Packed 2401 r2401Den 2592 32 167 := @join r2401Packed 2401 r2401Den 2592 16 16 56 111 r2401G162 r2401G163
private theorem r2401S2624N32 : Budget r2401Packed 2401 r2401Den 2624 32 251 := @join r2401Packed 2401 r2401Den 2624 16 16 70 181 r2401G164 r2401G165
private theorem r2401S2656N32 : Budget r2401Packed 2401 r2401Den 2656 32 294 := @join r2401Packed 2401 r2401Den 2656 16 16 186 108 r2401G166 r2401G167
private theorem r2401S2688N20 : Budget r2401Packed 2401 r2401Den 2688 20 5 := @join r2401Packed 2401 r2401Den 2688 16 4 5 0 r2401G168 r2401G169
private theorem r2401S2304N64 : Budget r2401Packed 2401 r2401Den 2304 64 4 := @join r2401Packed 2401 r2401Den 2304 32 32 2 2 r2401S2304N32 r2401S2336N32
private theorem r2401S2368N64 : Budget r2401Packed 2401 r2401Den 2368 64 103 := @join r2401Packed 2401 r2401Den 2368 32 32 38 65 r2401S2368N32 r2401S2400N32
private theorem r2401S2432N64 : Budget r2401Packed 2401 r2401Den 2432 64 93 := @join r2401Packed 2401 r2401Den 2432 32 32 53 40 r2401S2432N32 r2401S2464N32
private theorem r2401S2496N64 : Budget r2401Packed 2401 r2401Den 2496 64 106 := @join r2401Packed 2401 r2401Den 2496 32 32 41 65 r2401S2496N32 r2401S2528N32
private theorem r2401S2560N64 : Budget r2401Packed 2401 r2401Den 2560 64 286 := @join r2401Packed 2401 r2401Den 2560 32 32 119 167 r2401S2560N32 r2401S2592N32
private theorem r2401S2624N64 : Budget r2401Packed 2401 r2401Den 2624 64 545 := @join r2401Packed 2401 r2401Den 2624 32 32 251 294 r2401S2624N32 r2401S2656N32
private theorem r2401S2304N128 : Budget r2401Packed 2401 r2401Den 2304 128 107 := @join r2401Packed 2401 r2401Den 2304 64 64 4 103 r2401S2304N64 r2401S2368N64
private theorem r2401S2432N128 : Budget r2401Packed 2401 r2401Den 2432 128 199 := @join r2401Packed 2401 r2401Den 2432 64 64 93 106 r2401S2432N64 r2401S2496N64
private theorem r2401S2560N128 : Budget r2401Packed 2401 r2401Den 2560 128 831 := @join r2401Packed 2401 r2401Den 2560 64 64 286 545 r2401S2560N64 r2401S2624N64
private theorem r2401S2304N256 : Budget r2401Packed 2401 r2401Den 2304 256 306 := @join r2401Packed 2401 r2401Den 2304 128 128 107 199 r2401S2304N128 r2401S2432N128
private theorem r2401S2560N148 : Budget r2401Packed 2401 r2401Den 2560 148 836 := @join r2401Packed 2401 r2401Den 2560 128 20 831 5 r2401S2560N128 r2401S2688N20
private theorem r2401S2304N404 : Budget r2401Packed 2401 r2401Den 2304 404 1142 := @join r2401Packed 2401 r2401Den 2304 256 148 306 836 r2401S2304N256 r2401S2560N148
theorem r2401Part3 : Budget r2401Packed 2401 r2401Den 2304 404 1142 := r2401S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
