import Round2uBatch2475Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2475G144 : Budget r2475Packed 2475 r2475Den 2304 16 1 := by decide +kernel
private theorem r2475G145 : Budget r2475Packed 2475 r2475Den 2320 16 1 := by decide +kernel
private theorem r2475G146 : Budget r2475Packed 2475 r2475Den 2336 16 1 := by decide +kernel
private theorem r2475G147 : Budget r2475Packed 2475 r2475Den 2352 16 1 := by decide +kernel
private theorem r2475G148 : Budget r2475Packed 2475 r2475Den 2368 16 1 := by decide +kernel
private theorem r2475G149 : Budget r2475Packed 2475 r2475Den 2384 16 99 := by decide +kernel
private theorem r2475G150 : Budget r2475Packed 2475 r2475Den 2400 16 58 := by decide +kernel
private theorem r2475G151 : Budget r2475Packed 2475 r2475Den 2416 16 34 := by decide +kernel
private theorem r2475G152 : Budget r2475Packed 2475 r2475Den 2432 16 40 := by decide +kernel
private theorem r2475G153 : Budget r2475Packed 2475 r2475Den 2448 16 44 := by decide +kernel
private theorem r2475G154 : Budget r2475Packed 2475 r2475Den 2464 16 70 := by decide +kernel
private theorem r2475G155 : Budget r2475Packed 2475 r2475Den 2480 16 25 := by decide +kernel
private theorem r2475G156 : Budget r2475Packed 2475 r2475Den 2496 16 28 := by decide +kernel
private theorem r2475G157 : Budget r2475Packed 2475 r2475Den 2512 16 28 := by decide +kernel
private theorem r2475G158 : Budget r2475Packed 2475 r2475Den 2528 16 21 := by decide +kernel
private theorem r2475G159 : Budget r2475Packed 2475 r2475Den 2544 16 55 := by decide +kernel
private theorem r2475G160 : Budget r2475Packed 2475 r2475Den 2560 16 69 := by decide +kernel
private theorem r2475G161 : Budget r2475Packed 2475 r2475Den 2576 16 80 := by decide +kernel
private theorem r2475G162 : Budget r2475Packed 2475 r2475Den 2592 16 66 := by decide +kernel
private theorem r2475G163 : Budget r2475Packed 2475 r2475Den 2608 16 148 := by decide +kernel
private theorem r2475G164 : Budget r2475Packed 2475 r2475Den 2624 16 235 := by decide +kernel
private theorem r2475G165 : Budget r2475Packed 2475 r2475Den 2640 16 224 := by decide +kernel
private theorem r2475G166 : Budget r2475Packed 2475 r2475Den 2656 16 184 := by decide +kernel
private theorem r2475G167 : Budget r2475Packed 2475 r2475Den 2672 16 238 := by decide +kernel
private theorem r2475G168 : Budget r2475Packed 2475 r2475Den 2688 16 6 := by decide +kernel
private theorem r2475G169 : Budget r2475Packed 2475 r2475Den 2704 4 0 := by decide +kernel
private theorem r2475S2304N32 : Budget r2475Packed 2475 r2475Den 2304 32 2 := @join r2475Packed 2475 r2475Den 2304 16 16 1 1 r2475G144 r2475G145
private theorem r2475S2336N32 : Budget r2475Packed 2475 r2475Den 2336 32 2 := @join r2475Packed 2475 r2475Den 2336 16 16 1 1 r2475G146 r2475G147
private theorem r2475S2368N32 : Budget r2475Packed 2475 r2475Den 2368 32 100 := @join r2475Packed 2475 r2475Den 2368 16 16 1 99 r2475G148 r2475G149
private theorem r2475S2400N32 : Budget r2475Packed 2475 r2475Den 2400 32 92 := @join r2475Packed 2475 r2475Den 2400 16 16 58 34 r2475G150 r2475G151
private theorem r2475S2432N32 : Budget r2475Packed 2475 r2475Den 2432 32 84 := @join r2475Packed 2475 r2475Den 2432 16 16 40 44 r2475G152 r2475G153
private theorem r2475S2464N32 : Budget r2475Packed 2475 r2475Den 2464 32 95 := @join r2475Packed 2475 r2475Den 2464 16 16 70 25 r2475G154 r2475G155
private theorem r2475S2496N32 : Budget r2475Packed 2475 r2475Den 2496 32 56 := @join r2475Packed 2475 r2475Den 2496 16 16 28 28 r2475G156 r2475G157
private theorem r2475S2528N32 : Budget r2475Packed 2475 r2475Den 2528 32 76 := @join r2475Packed 2475 r2475Den 2528 16 16 21 55 r2475G158 r2475G159
private theorem r2475S2560N32 : Budget r2475Packed 2475 r2475Den 2560 32 149 := @join r2475Packed 2475 r2475Den 2560 16 16 69 80 r2475G160 r2475G161
private theorem r2475S2592N32 : Budget r2475Packed 2475 r2475Den 2592 32 214 := @join r2475Packed 2475 r2475Den 2592 16 16 66 148 r2475G162 r2475G163
private theorem r2475S2624N32 : Budget r2475Packed 2475 r2475Den 2624 32 459 := @join r2475Packed 2475 r2475Den 2624 16 16 235 224 r2475G164 r2475G165
private theorem r2475S2656N32 : Budget r2475Packed 2475 r2475Den 2656 32 422 := @join r2475Packed 2475 r2475Den 2656 16 16 184 238 r2475G166 r2475G167
private theorem r2475S2688N20 : Budget r2475Packed 2475 r2475Den 2688 20 6 := @join r2475Packed 2475 r2475Den 2688 16 4 6 0 r2475G168 r2475G169
private theorem r2475S2304N64 : Budget r2475Packed 2475 r2475Den 2304 64 4 := @join r2475Packed 2475 r2475Den 2304 32 32 2 2 r2475S2304N32 r2475S2336N32
private theorem r2475S2368N64 : Budget r2475Packed 2475 r2475Den 2368 64 192 := @join r2475Packed 2475 r2475Den 2368 32 32 100 92 r2475S2368N32 r2475S2400N32
private theorem r2475S2432N64 : Budget r2475Packed 2475 r2475Den 2432 64 179 := @join r2475Packed 2475 r2475Den 2432 32 32 84 95 r2475S2432N32 r2475S2464N32
private theorem r2475S2496N64 : Budget r2475Packed 2475 r2475Den 2496 64 132 := @join r2475Packed 2475 r2475Den 2496 32 32 56 76 r2475S2496N32 r2475S2528N32
private theorem r2475S2560N64 : Budget r2475Packed 2475 r2475Den 2560 64 363 := @join r2475Packed 2475 r2475Den 2560 32 32 149 214 r2475S2560N32 r2475S2592N32
private theorem r2475S2624N64 : Budget r2475Packed 2475 r2475Den 2624 64 881 := @join r2475Packed 2475 r2475Den 2624 32 32 459 422 r2475S2624N32 r2475S2656N32
private theorem r2475S2304N128 : Budget r2475Packed 2475 r2475Den 2304 128 196 := @join r2475Packed 2475 r2475Den 2304 64 64 4 192 r2475S2304N64 r2475S2368N64
private theorem r2475S2432N128 : Budget r2475Packed 2475 r2475Den 2432 128 311 := @join r2475Packed 2475 r2475Den 2432 64 64 179 132 r2475S2432N64 r2475S2496N64
private theorem r2475S2560N128 : Budget r2475Packed 2475 r2475Den 2560 128 1244 := @join r2475Packed 2475 r2475Den 2560 64 64 363 881 r2475S2560N64 r2475S2624N64
private theorem r2475S2304N256 : Budget r2475Packed 2475 r2475Den 2304 256 507 := @join r2475Packed 2475 r2475Den 2304 128 128 196 311 r2475S2304N128 r2475S2432N128
private theorem r2475S2560N148 : Budget r2475Packed 2475 r2475Den 2560 148 1250 := @join r2475Packed 2475 r2475Den 2560 128 20 1244 6 r2475S2560N128 r2475S2688N20
private theorem r2475S2304N404 : Budget r2475Packed 2475 r2475Den 2304 404 1757 := @join r2475Packed 2475 r2475Den 2304 256 148 507 1250 r2475S2304N256 r2475S2560N148
theorem r2475Part3 : Budget r2475Packed 2475 r2475Den 2304 404 1757 := r2475S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
