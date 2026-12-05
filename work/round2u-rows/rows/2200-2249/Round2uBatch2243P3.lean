import Round2uBatch2243Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2243G144 : Budget r2243Packed 2243 r2243Den 2304 16 4 := by decide +kernel
private theorem r2243G145 : Budget r2243Packed 2243 r2243Den 2320 16 3 := by decide +kernel
private theorem r2243G146 : Budget r2243Packed 2243 r2243Den 2336 16 1 := by decide +kernel
private theorem r2243G147 : Budget r2243Packed 2243 r2243Den 2352 16 1 := by decide +kernel
private theorem r2243G148 : Budget r2243Packed 2243 r2243Den 2368 16 1 := by decide +kernel
private theorem r2243G149 : Budget r2243Packed 2243 r2243Den 2384 16 1 := by decide +kernel
private theorem r2243G150 : Budget r2243Packed 2243 r2243Den 2400 16 1 := by decide +kernel
private theorem r2243G151 : Budget r2243Packed 2243 r2243Den 2416 16 1 := by decide +kernel
private theorem r2243G152 : Budget r2243Packed 2243 r2243Den 2432 16 1 := by decide +kernel
private theorem r2243G153 : Budget r2243Packed 2243 r2243Den 2448 16 1 := by decide +kernel
private theorem r2243G154 : Budget r2243Packed 2243 r2243Den 2464 16 1 := by decide +kernel
private theorem r2243G155 : Budget r2243Packed 2243 r2243Den 2480 16 1 := by decide +kernel
private theorem r2243G156 : Budget r2243Packed 2243 r2243Den 2496 16 1 := by decide +kernel
private theorem r2243G157 : Budget r2243Packed 2243 r2243Den 2512 16 1 := by decide +kernel
private theorem r2243G158 : Budget r2243Packed 2243 r2243Den 2528 16 1 := by decide +kernel
private theorem r2243G159 : Budget r2243Packed 2243 r2243Den 2544 16 1 := by decide +kernel
private theorem r2243G160 : Budget r2243Packed 2243 r2243Den 2560 16 1 := by decide +kernel
private theorem r2243G161 : Budget r2243Packed 2243 r2243Den 2576 16 1 := by decide +kernel
private theorem r2243G162 : Budget r2243Packed 2243 r2243Den 2592 16 1 := by decide +kernel
private theorem r2243G163 : Budget r2243Packed 2243 r2243Den 2608 16 1 := by decide +kernel
private theorem r2243G164 : Budget r2243Packed 2243 r2243Den 2624 16 1 := by decide +kernel
private theorem r2243G165 : Budget r2243Packed 2243 r2243Den 2640 16 2 := by decide +kernel
private theorem r2243G166 : Budget r2243Packed 2243 r2243Den 2656 16 2 := by decide +kernel
private theorem r2243G167 : Budget r2243Packed 2243 r2243Den 2672 16 2 := by decide +kernel
private theorem r2243G168 : Budget r2243Packed 2243 r2243Den 2688 16 1 := by decide +kernel
private theorem r2243G169 : Budget r2243Packed 2243 r2243Den 2704 4 0 := by decide +kernel
private theorem r2243S2304N32 : Budget r2243Packed 2243 r2243Den 2304 32 7 := @join r2243Packed 2243 r2243Den 2304 16 16 4 3 r2243G144 r2243G145
private theorem r2243S2336N32 : Budget r2243Packed 2243 r2243Den 2336 32 2 := @join r2243Packed 2243 r2243Den 2336 16 16 1 1 r2243G146 r2243G147
private theorem r2243S2368N32 : Budget r2243Packed 2243 r2243Den 2368 32 2 := @join r2243Packed 2243 r2243Den 2368 16 16 1 1 r2243G148 r2243G149
private theorem r2243S2400N32 : Budget r2243Packed 2243 r2243Den 2400 32 2 := @join r2243Packed 2243 r2243Den 2400 16 16 1 1 r2243G150 r2243G151
private theorem r2243S2432N32 : Budget r2243Packed 2243 r2243Den 2432 32 2 := @join r2243Packed 2243 r2243Den 2432 16 16 1 1 r2243G152 r2243G153
private theorem r2243S2464N32 : Budget r2243Packed 2243 r2243Den 2464 32 2 := @join r2243Packed 2243 r2243Den 2464 16 16 1 1 r2243G154 r2243G155
private theorem r2243S2496N32 : Budget r2243Packed 2243 r2243Den 2496 32 2 := @join r2243Packed 2243 r2243Den 2496 16 16 1 1 r2243G156 r2243G157
private theorem r2243S2528N32 : Budget r2243Packed 2243 r2243Den 2528 32 2 := @join r2243Packed 2243 r2243Den 2528 16 16 1 1 r2243G158 r2243G159
private theorem r2243S2560N32 : Budget r2243Packed 2243 r2243Den 2560 32 2 := @join r2243Packed 2243 r2243Den 2560 16 16 1 1 r2243G160 r2243G161
private theorem r2243S2592N32 : Budget r2243Packed 2243 r2243Den 2592 32 2 := @join r2243Packed 2243 r2243Den 2592 16 16 1 1 r2243G162 r2243G163
private theorem r2243S2624N32 : Budget r2243Packed 2243 r2243Den 2624 32 3 := @join r2243Packed 2243 r2243Den 2624 16 16 1 2 r2243G164 r2243G165
private theorem r2243S2656N32 : Budget r2243Packed 2243 r2243Den 2656 32 4 := @join r2243Packed 2243 r2243Den 2656 16 16 2 2 r2243G166 r2243G167
private theorem r2243S2688N20 : Budget r2243Packed 2243 r2243Den 2688 20 1 := @join r2243Packed 2243 r2243Den 2688 16 4 1 0 r2243G168 r2243G169
private theorem r2243S2304N64 : Budget r2243Packed 2243 r2243Den 2304 64 9 := @join r2243Packed 2243 r2243Den 2304 32 32 7 2 r2243S2304N32 r2243S2336N32
private theorem r2243S2368N64 : Budget r2243Packed 2243 r2243Den 2368 64 4 := @join r2243Packed 2243 r2243Den 2368 32 32 2 2 r2243S2368N32 r2243S2400N32
private theorem r2243S2432N64 : Budget r2243Packed 2243 r2243Den 2432 64 4 := @join r2243Packed 2243 r2243Den 2432 32 32 2 2 r2243S2432N32 r2243S2464N32
private theorem r2243S2496N64 : Budget r2243Packed 2243 r2243Den 2496 64 4 := @join r2243Packed 2243 r2243Den 2496 32 32 2 2 r2243S2496N32 r2243S2528N32
private theorem r2243S2560N64 : Budget r2243Packed 2243 r2243Den 2560 64 4 := @join r2243Packed 2243 r2243Den 2560 32 32 2 2 r2243S2560N32 r2243S2592N32
private theorem r2243S2624N64 : Budget r2243Packed 2243 r2243Den 2624 64 7 := @join r2243Packed 2243 r2243Den 2624 32 32 3 4 r2243S2624N32 r2243S2656N32
private theorem r2243S2304N128 : Budget r2243Packed 2243 r2243Den 2304 128 13 := @join r2243Packed 2243 r2243Den 2304 64 64 9 4 r2243S2304N64 r2243S2368N64
private theorem r2243S2432N128 : Budget r2243Packed 2243 r2243Den 2432 128 8 := @join r2243Packed 2243 r2243Den 2432 64 64 4 4 r2243S2432N64 r2243S2496N64
private theorem r2243S2560N128 : Budget r2243Packed 2243 r2243Den 2560 128 11 := @join r2243Packed 2243 r2243Den 2560 64 64 4 7 r2243S2560N64 r2243S2624N64
private theorem r2243S2304N256 : Budget r2243Packed 2243 r2243Den 2304 256 21 := @join r2243Packed 2243 r2243Den 2304 128 128 13 8 r2243S2304N128 r2243S2432N128
private theorem r2243S2560N148 : Budget r2243Packed 2243 r2243Den 2560 148 12 := @join r2243Packed 2243 r2243Den 2560 128 20 11 1 r2243S2560N128 r2243S2688N20
private theorem r2243S2304N404 : Budget r2243Packed 2243 r2243Den 2304 404 33 := @join r2243Packed 2243 r2243Den 2304 256 148 21 12 r2243S2304N256 r2243S2560N148
theorem r2243Part3 : Budget r2243Packed 2243 r2243Den 2304 404 33 := r2243S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
