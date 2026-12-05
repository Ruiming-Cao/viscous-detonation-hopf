import Round2uBatch2355Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2355G144 : Budget r2355Packed 2355 r2355Den 2304 16 1 := by decide +kernel
private theorem r2355G145 : Budget r2355Packed 2355 r2355Den 2320 16 7 := by decide +kernel
private theorem r2355G146 : Budget r2355Packed 2355 r2355Den 2336 16 32 := by decide +kernel
private theorem r2355G147 : Budget r2355Packed 2355 r2355Den 2352 16 19 := by decide +kernel
private theorem r2355G148 : Budget r2355Packed 2355 r2355Den 2368 16 8 := by decide +kernel
private theorem r2355G149 : Budget r2355Packed 2355 r2355Den 2384 16 8 := by decide +kernel
private theorem r2355G150 : Budget r2355Packed 2355 r2355Den 2400 16 7 := by decide +kernel
private theorem r2355G151 : Budget r2355Packed 2355 r2355Den 2416 16 4 := by decide +kernel
private theorem r2355G152 : Budget r2355Packed 2355 r2355Den 2432 16 5 := by decide +kernel
private theorem r2355G153 : Budget r2355Packed 2355 r2355Den 2448 16 3 := by decide +kernel
private theorem r2355G154 : Budget r2355Packed 2355 r2355Den 2464 16 4 := by decide +kernel
private theorem r2355G155 : Budget r2355Packed 2355 r2355Den 2480 16 2 := by decide +kernel
private theorem r2355G156 : Budget r2355Packed 2355 r2355Den 2496 16 3 := by decide +kernel
private theorem r2355G157 : Budget r2355Packed 2355 r2355Den 2512 16 5 := by decide +kernel
private theorem r2355G158 : Budget r2355Packed 2355 r2355Den 2528 16 5 := by decide +kernel
private theorem r2355G159 : Budget r2355Packed 2355 r2355Den 2544 16 7 := by decide +kernel
private theorem r2355G160 : Budget r2355Packed 2355 r2355Den 2560 16 12 := by decide +kernel
private theorem r2355G161 : Budget r2355Packed 2355 r2355Den 2576 16 9 := by decide +kernel
private theorem r2355G162 : Budget r2355Packed 2355 r2355Den 2592 16 14 := by decide +kernel
private theorem r2355G163 : Budget r2355Packed 2355 r2355Den 2608 16 13 := by decide +kernel
private theorem r2355G164 : Budget r2355Packed 2355 r2355Den 2624 16 28 := by decide +kernel
private theorem r2355G165 : Budget r2355Packed 2355 r2355Den 2640 16 36 := by decide +kernel
private theorem r2355G166 : Budget r2355Packed 2355 r2355Den 2656 16 29 := by decide +kernel
private theorem r2355G167 : Budget r2355Packed 2355 r2355Den 2672 16 25 := by decide +kernel
private theorem r2355G168 : Budget r2355Packed 2355 r2355Den 2688 16 1 := by decide +kernel
private theorem r2355G169 : Budget r2355Packed 2355 r2355Den 2704 4 0 := by decide +kernel
private theorem r2355S2304N32 : Budget r2355Packed 2355 r2355Den 2304 32 8 := @join r2355Packed 2355 r2355Den 2304 16 16 1 7 r2355G144 r2355G145
private theorem r2355S2336N32 : Budget r2355Packed 2355 r2355Den 2336 32 51 := @join r2355Packed 2355 r2355Den 2336 16 16 32 19 r2355G146 r2355G147
private theorem r2355S2368N32 : Budget r2355Packed 2355 r2355Den 2368 32 16 := @join r2355Packed 2355 r2355Den 2368 16 16 8 8 r2355G148 r2355G149
private theorem r2355S2400N32 : Budget r2355Packed 2355 r2355Den 2400 32 11 := @join r2355Packed 2355 r2355Den 2400 16 16 7 4 r2355G150 r2355G151
private theorem r2355S2432N32 : Budget r2355Packed 2355 r2355Den 2432 32 8 := @join r2355Packed 2355 r2355Den 2432 16 16 5 3 r2355G152 r2355G153
private theorem r2355S2464N32 : Budget r2355Packed 2355 r2355Den 2464 32 6 := @join r2355Packed 2355 r2355Den 2464 16 16 4 2 r2355G154 r2355G155
private theorem r2355S2496N32 : Budget r2355Packed 2355 r2355Den 2496 32 8 := @join r2355Packed 2355 r2355Den 2496 16 16 3 5 r2355G156 r2355G157
private theorem r2355S2528N32 : Budget r2355Packed 2355 r2355Den 2528 32 12 := @join r2355Packed 2355 r2355Den 2528 16 16 5 7 r2355G158 r2355G159
private theorem r2355S2560N32 : Budget r2355Packed 2355 r2355Den 2560 32 21 := @join r2355Packed 2355 r2355Den 2560 16 16 12 9 r2355G160 r2355G161
private theorem r2355S2592N32 : Budget r2355Packed 2355 r2355Den 2592 32 27 := @join r2355Packed 2355 r2355Den 2592 16 16 14 13 r2355G162 r2355G163
private theorem r2355S2624N32 : Budget r2355Packed 2355 r2355Den 2624 32 64 := @join r2355Packed 2355 r2355Den 2624 16 16 28 36 r2355G164 r2355G165
private theorem r2355S2656N32 : Budget r2355Packed 2355 r2355Den 2656 32 54 := @join r2355Packed 2355 r2355Den 2656 16 16 29 25 r2355G166 r2355G167
private theorem r2355S2688N20 : Budget r2355Packed 2355 r2355Den 2688 20 1 := @join r2355Packed 2355 r2355Den 2688 16 4 1 0 r2355G168 r2355G169
private theorem r2355S2304N64 : Budget r2355Packed 2355 r2355Den 2304 64 59 := @join r2355Packed 2355 r2355Den 2304 32 32 8 51 r2355S2304N32 r2355S2336N32
private theorem r2355S2368N64 : Budget r2355Packed 2355 r2355Den 2368 64 27 := @join r2355Packed 2355 r2355Den 2368 32 32 16 11 r2355S2368N32 r2355S2400N32
private theorem r2355S2432N64 : Budget r2355Packed 2355 r2355Den 2432 64 14 := @join r2355Packed 2355 r2355Den 2432 32 32 8 6 r2355S2432N32 r2355S2464N32
private theorem r2355S2496N64 : Budget r2355Packed 2355 r2355Den 2496 64 20 := @join r2355Packed 2355 r2355Den 2496 32 32 8 12 r2355S2496N32 r2355S2528N32
private theorem r2355S2560N64 : Budget r2355Packed 2355 r2355Den 2560 64 48 := @join r2355Packed 2355 r2355Den 2560 32 32 21 27 r2355S2560N32 r2355S2592N32
private theorem r2355S2624N64 : Budget r2355Packed 2355 r2355Den 2624 64 118 := @join r2355Packed 2355 r2355Den 2624 32 32 64 54 r2355S2624N32 r2355S2656N32
private theorem r2355S2304N128 : Budget r2355Packed 2355 r2355Den 2304 128 86 := @join r2355Packed 2355 r2355Den 2304 64 64 59 27 r2355S2304N64 r2355S2368N64
private theorem r2355S2432N128 : Budget r2355Packed 2355 r2355Den 2432 128 34 := @join r2355Packed 2355 r2355Den 2432 64 64 14 20 r2355S2432N64 r2355S2496N64
private theorem r2355S2560N128 : Budget r2355Packed 2355 r2355Den 2560 128 166 := @join r2355Packed 2355 r2355Den 2560 64 64 48 118 r2355S2560N64 r2355S2624N64
private theorem r2355S2304N256 : Budget r2355Packed 2355 r2355Den 2304 256 120 := @join r2355Packed 2355 r2355Den 2304 128 128 86 34 r2355S2304N128 r2355S2432N128
private theorem r2355S2560N148 : Budget r2355Packed 2355 r2355Den 2560 148 167 := @join r2355Packed 2355 r2355Den 2560 128 20 166 1 r2355S2560N128 r2355S2688N20
private theorem r2355S2304N404 : Budget r2355Packed 2355 r2355Den 2304 404 287 := @join r2355Packed 2355 r2355Den 2304 256 148 120 167 r2355S2304N256 r2355S2560N148
theorem r2355Part3 : Budget r2355Packed 2355 r2355Den 2304 404 287 := r2355S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
