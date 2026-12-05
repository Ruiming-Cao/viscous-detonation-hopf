import Round2uBatch2232Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2232G144 : Budget r2232Packed 2232 r2232Den 2304 16 2 := by decide +kernel
private theorem r2232G145 : Budget r2232Packed 2232 r2232Den 2320 16 1 := by decide +kernel
private theorem r2232G146 : Budget r2232Packed 2232 r2232Den 2336 16 1 := by decide +kernel
private theorem r2232G147 : Budget r2232Packed 2232 r2232Den 2352 16 1 := by decide +kernel
private theorem r2232G148 : Budget r2232Packed 2232 r2232Den 2368 16 1 := by decide +kernel
private theorem r2232G149 : Budget r2232Packed 2232 r2232Den 2384 16 1 := by decide +kernel
private theorem r2232G150 : Budget r2232Packed 2232 r2232Den 2400 16 1 := by decide +kernel
private theorem r2232G151 : Budget r2232Packed 2232 r2232Den 2416 16 1 := by decide +kernel
private theorem r2232G152 : Budget r2232Packed 2232 r2232Den 2432 16 1 := by decide +kernel
private theorem r2232G153 : Budget r2232Packed 2232 r2232Den 2448 16 1 := by decide +kernel
private theorem r2232G154 : Budget r2232Packed 2232 r2232Den 2464 16 1 := by decide +kernel
private theorem r2232G155 : Budget r2232Packed 2232 r2232Den 2480 16 1 := by decide +kernel
private theorem r2232G156 : Budget r2232Packed 2232 r2232Den 2496 16 1 := by decide +kernel
private theorem r2232G157 : Budget r2232Packed 2232 r2232Den 2512 16 1 := by decide +kernel
private theorem r2232G158 : Budget r2232Packed 2232 r2232Den 2528 16 1 := by decide +kernel
private theorem r2232G159 : Budget r2232Packed 2232 r2232Den 2544 16 1 := by decide +kernel
private theorem r2232G160 : Budget r2232Packed 2232 r2232Den 2560 16 1 := by decide +kernel
private theorem r2232G161 : Budget r2232Packed 2232 r2232Den 2576 16 1 := by decide +kernel
private theorem r2232G162 : Budget r2232Packed 2232 r2232Den 2592 16 1 := by decide +kernel
private theorem r2232G163 : Budget r2232Packed 2232 r2232Den 2608 16 1 := by decide +kernel
private theorem r2232G164 : Budget r2232Packed 2232 r2232Den 2624 16 1 := by decide +kernel
private theorem r2232G165 : Budget r2232Packed 2232 r2232Den 2640 16 1 := by decide +kernel
private theorem r2232G166 : Budget r2232Packed 2232 r2232Den 2656 16 2 := by decide +kernel
private theorem r2232G167 : Budget r2232Packed 2232 r2232Den 2672 16 1 := by decide +kernel
private theorem r2232G168 : Budget r2232Packed 2232 r2232Den 2688 16 1 := by decide +kernel
private theorem r2232G169 : Budget r2232Packed 2232 r2232Den 2704 4 0 := by decide +kernel
private theorem r2232S2304N32 : Budget r2232Packed 2232 r2232Den 2304 32 3 := @join r2232Packed 2232 r2232Den 2304 16 16 2 1 r2232G144 r2232G145
private theorem r2232S2336N32 : Budget r2232Packed 2232 r2232Den 2336 32 2 := @join r2232Packed 2232 r2232Den 2336 16 16 1 1 r2232G146 r2232G147
private theorem r2232S2368N32 : Budget r2232Packed 2232 r2232Den 2368 32 2 := @join r2232Packed 2232 r2232Den 2368 16 16 1 1 r2232G148 r2232G149
private theorem r2232S2400N32 : Budget r2232Packed 2232 r2232Den 2400 32 2 := @join r2232Packed 2232 r2232Den 2400 16 16 1 1 r2232G150 r2232G151
private theorem r2232S2432N32 : Budget r2232Packed 2232 r2232Den 2432 32 2 := @join r2232Packed 2232 r2232Den 2432 16 16 1 1 r2232G152 r2232G153
private theorem r2232S2464N32 : Budget r2232Packed 2232 r2232Den 2464 32 2 := @join r2232Packed 2232 r2232Den 2464 16 16 1 1 r2232G154 r2232G155
private theorem r2232S2496N32 : Budget r2232Packed 2232 r2232Den 2496 32 2 := @join r2232Packed 2232 r2232Den 2496 16 16 1 1 r2232G156 r2232G157
private theorem r2232S2528N32 : Budget r2232Packed 2232 r2232Den 2528 32 2 := @join r2232Packed 2232 r2232Den 2528 16 16 1 1 r2232G158 r2232G159
private theorem r2232S2560N32 : Budget r2232Packed 2232 r2232Den 2560 32 2 := @join r2232Packed 2232 r2232Den 2560 16 16 1 1 r2232G160 r2232G161
private theorem r2232S2592N32 : Budget r2232Packed 2232 r2232Den 2592 32 2 := @join r2232Packed 2232 r2232Den 2592 16 16 1 1 r2232G162 r2232G163
private theorem r2232S2624N32 : Budget r2232Packed 2232 r2232Den 2624 32 2 := @join r2232Packed 2232 r2232Den 2624 16 16 1 1 r2232G164 r2232G165
private theorem r2232S2656N32 : Budget r2232Packed 2232 r2232Den 2656 32 3 := @join r2232Packed 2232 r2232Den 2656 16 16 2 1 r2232G166 r2232G167
private theorem r2232S2688N20 : Budget r2232Packed 2232 r2232Den 2688 20 1 := @join r2232Packed 2232 r2232Den 2688 16 4 1 0 r2232G168 r2232G169
private theorem r2232S2304N64 : Budget r2232Packed 2232 r2232Den 2304 64 5 := @join r2232Packed 2232 r2232Den 2304 32 32 3 2 r2232S2304N32 r2232S2336N32
private theorem r2232S2368N64 : Budget r2232Packed 2232 r2232Den 2368 64 4 := @join r2232Packed 2232 r2232Den 2368 32 32 2 2 r2232S2368N32 r2232S2400N32
private theorem r2232S2432N64 : Budget r2232Packed 2232 r2232Den 2432 64 4 := @join r2232Packed 2232 r2232Den 2432 32 32 2 2 r2232S2432N32 r2232S2464N32
private theorem r2232S2496N64 : Budget r2232Packed 2232 r2232Den 2496 64 4 := @join r2232Packed 2232 r2232Den 2496 32 32 2 2 r2232S2496N32 r2232S2528N32
private theorem r2232S2560N64 : Budget r2232Packed 2232 r2232Den 2560 64 4 := @join r2232Packed 2232 r2232Den 2560 32 32 2 2 r2232S2560N32 r2232S2592N32
private theorem r2232S2624N64 : Budget r2232Packed 2232 r2232Den 2624 64 5 := @join r2232Packed 2232 r2232Den 2624 32 32 2 3 r2232S2624N32 r2232S2656N32
private theorem r2232S2304N128 : Budget r2232Packed 2232 r2232Den 2304 128 9 := @join r2232Packed 2232 r2232Den 2304 64 64 5 4 r2232S2304N64 r2232S2368N64
private theorem r2232S2432N128 : Budget r2232Packed 2232 r2232Den 2432 128 8 := @join r2232Packed 2232 r2232Den 2432 64 64 4 4 r2232S2432N64 r2232S2496N64
private theorem r2232S2560N128 : Budget r2232Packed 2232 r2232Den 2560 128 9 := @join r2232Packed 2232 r2232Den 2560 64 64 4 5 r2232S2560N64 r2232S2624N64
private theorem r2232S2304N256 : Budget r2232Packed 2232 r2232Den 2304 256 17 := @join r2232Packed 2232 r2232Den 2304 128 128 9 8 r2232S2304N128 r2232S2432N128
private theorem r2232S2560N148 : Budget r2232Packed 2232 r2232Den 2560 148 10 := @join r2232Packed 2232 r2232Den 2560 128 20 9 1 r2232S2560N128 r2232S2688N20
private theorem r2232S2304N404 : Budget r2232Packed 2232 r2232Den 2304 404 27 := @join r2232Packed 2232 r2232Den 2304 256 148 17 10 r2232S2304N256 r2232S2560N148
theorem r2232Part3 : Budget r2232Packed 2232 r2232Den 2304 404 27 := r2232S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
