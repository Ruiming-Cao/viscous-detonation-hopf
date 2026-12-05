import Round2uBatch2672Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2672G144 : Budget r2672Packed 2672 r2672Den 2304 16 1 := by decide +kernel
private theorem r2672G145 : Budget r2672Packed 2672 r2672Den 2320 16 1 := by decide +kernel
private theorem r2672G146 : Budget r2672Packed 2672 r2672Den 2336 16 1 := by decide +kernel
private theorem r2672G147 : Budget r2672Packed 2672 r2672Den 2352 16 1 := by decide +kernel
private theorem r2672G148 : Budget r2672Packed 2672 r2672Den 2368 16 1 := by decide +kernel
private theorem r2672G149 : Budget r2672Packed 2672 r2672Den 2384 16 9 := by decide +kernel
private theorem r2672G150 : Budget r2672Packed 2672 r2672Den 2400 16 5 := by decide +kernel
private theorem r2672G151 : Budget r2672Packed 2672 r2672Den 2416 16 8 := by decide +kernel
private theorem r2672G152 : Budget r2672Packed 2672 r2672Den 2432 16 8 := by decide +kernel
private theorem r2672G153 : Budget r2672Packed 2672 r2672Den 2448 16 6 := by decide +kernel
private theorem r2672G154 : Budget r2672Packed 2672 r2672Den 2464 16 4 := by decide +kernel
private theorem r2672G155 : Budget r2672Packed 2672 r2672Den 2480 16 5 := by decide +kernel
private theorem r2672G156 : Budget r2672Packed 2672 r2672Den 2496 16 6 := by decide +kernel
private theorem r2672G157 : Budget r2672Packed 2672 r2672Den 2512 16 4 := by decide +kernel
private theorem r2672G158 : Budget r2672Packed 2672 r2672Den 2528 16 6 := by decide +kernel
private theorem r2672G159 : Budget r2672Packed 2672 r2672Den 2544 16 16 := by decide +kernel
private theorem r2672G160 : Budget r2672Packed 2672 r2672Den 2560 16 9 := by decide +kernel
private theorem r2672G161 : Budget r2672Packed 2672 r2672Den 2576 16 20 := by decide +kernel
private theorem r2672G162 : Budget r2672Packed 2672 r2672Den 2592 16 11 := by decide +kernel
private theorem r2672G163 : Budget r2672Packed 2672 r2672Den 2608 16 30 := by decide +kernel
private theorem r2672G164 : Budget r2672Packed 2672 r2672Den 2624 16 46 := by decide +kernel
private theorem r2672G165 : Budget r2672Packed 2672 r2672Den 2640 16 21 := by decide +kernel
private theorem r2672G166 : Budget r2672Packed 2672 r2672Den 2656 16 61 := by decide +kernel
private theorem r2672G167 : Budget r2672Packed 2672 r2672Den 2672 16 25 := by decide +kernel
private theorem r2672G168 : Budget r2672Packed 2672 r2672Den 2688 16 2 := by decide +kernel
private theorem r2672G169 : Budget r2672Packed 2672 r2672Den 2704 4 0 := by decide +kernel
private theorem r2672S2304N32 : Budget r2672Packed 2672 r2672Den 2304 32 2 := @join r2672Packed 2672 r2672Den 2304 16 16 1 1 r2672G144 r2672G145
private theorem r2672S2336N32 : Budget r2672Packed 2672 r2672Den 2336 32 2 := @join r2672Packed 2672 r2672Den 2336 16 16 1 1 r2672G146 r2672G147
private theorem r2672S2368N32 : Budget r2672Packed 2672 r2672Den 2368 32 10 := @join r2672Packed 2672 r2672Den 2368 16 16 1 9 r2672G148 r2672G149
private theorem r2672S2400N32 : Budget r2672Packed 2672 r2672Den 2400 32 13 := @join r2672Packed 2672 r2672Den 2400 16 16 5 8 r2672G150 r2672G151
private theorem r2672S2432N32 : Budget r2672Packed 2672 r2672Den 2432 32 14 := @join r2672Packed 2672 r2672Den 2432 16 16 8 6 r2672G152 r2672G153
private theorem r2672S2464N32 : Budget r2672Packed 2672 r2672Den 2464 32 9 := @join r2672Packed 2672 r2672Den 2464 16 16 4 5 r2672G154 r2672G155
private theorem r2672S2496N32 : Budget r2672Packed 2672 r2672Den 2496 32 10 := @join r2672Packed 2672 r2672Den 2496 16 16 6 4 r2672G156 r2672G157
private theorem r2672S2528N32 : Budget r2672Packed 2672 r2672Den 2528 32 22 := @join r2672Packed 2672 r2672Den 2528 16 16 6 16 r2672G158 r2672G159
private theorem r2672S2560N32 : Budget r2672Packed 2672 r2672Den 2560 32 29 := @join r2672Packed 2672 r2672Den 2560 16 16 9 20 r2672G160 r2672G161
private theorem r2672S2592N32 : Budget r2672Packed 2672 r2672Den 2592 32 41 := @join r2672Packed 2672 r2672Den 2592 16 16 11 30 r2672G162 r2672G163
private theorem r2672S2624N32 : Budget r2672Packed 2672 r2672Den 2624 32 67 := @join r2672Packed 2672 r2672Den 2624 16 16 46 21 r2672G164 r2672G165
private theorem r2672S2656N32 : Budget r2672Packed 2672 r2672Den 2656 32 86 := @join r2672Packed 2672 r2672Den 2656 16 16 61 25 r2672G166 r2672G167
private theorem r2672S2688N20 : Budget r2672Packed 2672 r2672Den 2688 20 2 := @join r2672Packed 2672 r2672Den 2688 16 4 2 0 r2672G168 r2672G169
private theorem r2672S2304N64 : Budget r2672Packed 2672 r2672Den 2304 64 4 := @join r2672Packed 2672 r2672Den 2304 32 32 2 2 r2672S2304N32 r2672S2336N32
private theorem r2672S2368N64 : Budget r2672Packed 2672 r2672Den 2368 64 23 := @join r2672Packed 2672 r2672Den 2368 32 32 10 13 r2672S2368N32 r2672S2400N32
private theorem r2672S2432N64 : Budget r2672Packed 2672 r2672Den 2432 64 23 := @join r2672Packed 2672 r2672Den 2432 32 32 14 9 r2672S2432N32 r2672S2464N32
private theorem r2672S2496N64 : Budget r2672Packed 2672 r2672Den 2496 64 32 := @join r2672Packed 2672 r2672Den 2496 32 32 10 22 r2672S2496N32 r2672S2528N32
private theorem r2672S2560N64 : Budget r2672Packed 2672 r2672Den 2560 64 70 := @join r2672Packed 2672 r2672Den 2560 32 32 29 41 r2672S2560N32 r2672S2592N32
private theorem r2672S2624N64 : Budget r2672Packed 2672 r2672Den 2624 64 153 := @join r2672Packed 2672 r2672Den 2624 32 32 67 86 r2672S2624N32 r2672S2656N32
private theorem r2672S2304N128 : Budget r2672Packed 2672 r2672Den 2304 128 27 := @join r2672Packed 2672 r2672Den 2304 64 64 4 23 r2672S2304N64 r2672S2368N64
private theorem r2672S2432N128 : Budget r2672Packed 2672 r2672Den 2432 128 55 := @join r2672Packed 2672 r2672Den 2432 64 64 23 32 r2672S2432N64 r2672S2496N64
private theorem r2672S2560N128 : Budget r2672Packed 2672 r2672Den 2560 128 223 := @join r2672Packed 2672 r2672Den 2560 64 64 70 153 r2672S2560N64 r2672S2624N64
private theorem r2672S2304N256 : Budget r2672Packed 2672 r2672Den 2304 256 82 := @join r2672Packed 2672 r2672Den 2304 128 128 27 55 r2672S2304N128 r2672S2432N128
private theorem r2672S2560N148 : Budget r2672Packed 2672 r2672Den 2560 148 225 := @join r2672Packed 2672 r2672Den 2560 128 20 223 2 r2672S2560N128 r2672S2688N20
private theorem r2672S2304N404 : Budget r2672Packed 2672 r2672Den 2304 404 307 := @join r2672Packed 2672 r2672Den 2304 256 148 82 225 r2672S2304N256 r2672S2560N148
theorem r2672Part3 : Budget r2672Packed 2672 r2672Den 2304 404 307 := r2672S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
