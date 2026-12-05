import Round2uBatch2582Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2582G144 : Budget r2582Packed 2582 r2582Den 2304 16 1 := by decide +kernel
private theorem r2582G145 : Budget r2582Packed 2582 r2582Den 2320 16 1 := by decide +kernel
private theorem r2582G146 : Budget r2582Packed 2582 r2582Den 2336 16 1 := by decide +kernel
private theorem r2582G147 : Budget r2582Packed 2582 r2582Den 2352 16 1 := by decide +kernel
private theorem r2582G148 : Budget r2582Packed 2582 r2582Den 2368 16 5 := by decide +kernel
private theorem r2582G149 : Budget r2582Packed 2582 r2582Den 2384 16 142 := by decide +kernel
private theorem r2582G150 : Budget r2582Packed 2582 r2582Den 2400 16 228 := by decide +kernel
private theorem r2582G151 : Budget r2582Packed 2582 r2582Den 2416 16 161 := by decide +kernel
private theorem r2582G152 : Budget r2582Packed 2582 r2582Den 2432 16 111 := by decide +kernel
private theorem r2582G153 : Budget r2582Packed 2582 r2582Den 2448 16 85 := by decide +kernel
private theorem r2582G154 : Budget r2582Packed 2582 r2582Den 2464 16 62 := by decide +kernel
private theorem r2582G155 : Budget r2582Packed 2582 r2582Den 2480 16 85 := by decide +kernel
private theorem r2582G156 : Budget r2582Packed 2582 r2582Den 2496 16 94 := by decide +kernel
private theorem r2582G157 : Budget r2582Packed 2582 r2582Den 2512 16 73 := by decide +kernel
private theorem r2582G158 : Budget r2582Packed 2582 r2582Den 2528 16 112 := by decide +kernel
private theorem r2582G159 : Budget r2582Packed 2582 r2582Den 2544 16 101 := by decide +kernel
private theorem r2582G160 : Budget r2582Packed 2582 r2582Den 2560 16 124 := by decide +kernel
private theorem r2582G161 : Budget r2582Packed 2582 r2582Den 2576 16 164 := by decide +kernel
private theorem r2582G162 : Budget r2582Packed 2582 r2582Den 2592 16 269 := by decide +kernel
private theorem r2582G163 : Budget r2582Packed 2582 r2582Den 2608 16 256 := by decide +kernel
private theorem r2582G164 : Budget r2582Packed 2582 r2582Den 2624 16 387 := by decide +kernel
private theorem r2582G165 : Budget r2582Packed 2582 r2582Den 2640 16 740 := by decide +kernel
private theorem r2582G166 : Budget r2582Packed 2582 r2582Den 2656 16 547 := by decide +kernel
private theorem r2582G167 : Budget r2582Packed 2582 r2582Den 2672 16 451 := by decide +kernel
private theorem r2582G168 : Budget r2582Packed 2582 r2582Den 2688 16 11 := by decide +kernel
private theorem r2582G169 : Budget r2582Packed 2582 r2582Den 2704 4 0 := by decide +kernel
private theorem r2582S2304N32 : Budget r2582Packed 2582 r2582Den 2304 32 2 := @join r2582Packed 2582 r2582Den 2304 16 16 1 1 r2582G144 r2582G145
private theorem r2582S2336N32 : Budget r2582Packed 2582 r2582Den 2336 32 2 := @join r2582Packed 2582 r2582Den 2336 16 16 1 1 r2582G146 r2582G147
private theorem r2582S2368N32 : Budget r2582Packed 2582 r2582Den 2368 32 147 := @join r2582Packed 2582 r2582Den 2368 16 16 5 142 r2582G148 r2582G149
private theorem r2582S2400N32 : Budget r2582Packed 2582 r2582Den 2400 32 389 := @join r2582Packed 2582 r2582Den 2400 16 16 228 161 r2582G150 r2582G151
private theorem r2582S2432N32 : Budget r2582Packed 2582 r2582Den 2432 32 196 := @join r2582Packed 2582 r2582Den 2432 16 16 111 85 r2582G152 r2582G153
private theorem r2582S2464N32 : Budget r2582Packed 2582 r2582Den 2464 32 147 := @join r2582Packed 2582 r2582Den 2464 16 16 62 85 r2582G154 r2582G155
private theorem r2582S2496N32 : Budget r2582Packed 2582 r2582Den 2496 32 167 := @join r2582Packed 2582 r2582Den 2496 16 16 94 73 r2582G156 r2582G157
private theorem r2582S2528N32 : Budget r2582Packed 2582 r2582Den 2528 32 213 := @join r2582Packed 2582 r2582Den 2528 16 16 112 101 r2582G158 r2582G159
private theorem r2582S2560N32 : Budget r2582Packed 2582 r2582Den 2560 32 288 := @join r2582Packed 2582 r2582Den 2560 16 16 124 164 r2582G160 r2582G161
private theorem r2582S2592N32 : Budget r2582Packed 2582 r2582Den 2592 32 525 := @join r2582Packed 2582 r2582Den 2592 16 16 269 256 r2582G162 r2582G163
private theorem r2582S2624N32 : Budget r2582Packed 2582 r2582Den 2624 32 1127 := @join r2582Packed 2582 r2582Den 2624 16 16 387 740 r2582G164 r2582G165
private theorem r2582S2656N32 : Budget r2582Packed 2582 r2582Den 2656 32 998 := @join r2582Packed 2582 r2582Den 2656 16 16 547 451 r2582G166 r2582G167
private theorem r2582S2688N20 : Budget r2582Packed 2582 r2582Den 2688 20 11 := @join r2582Packed 2582 r2582Den 2688 16 4 11 0 r2582G168 r2582G169
private theorem r2582S2304N64 : Budget r2582Packed 2582 r2582Den 2304 64 4 := @join r2582Packed 2582 r2582Den 2304 32 32 2 2 r2582S2304N32 r2582S2336N32
private theorem r2582S2368N64 : Budget r2582Packed 2582 r2582Den 2368 64 536 := @join r2582Packed 2582 r2582Den 2368 32 32 147 389 r2582S2368N32 r2582S2400N32
private theorem r2582S2432N64 : Budget r2582Packed 2582 r2582Den 2432 64 343 := @join r2582Packed 2582 r2582Den 2432 32 32 196 147 r2582S2432N32 r2582S2464N32
private theorem r2582S2496N64 : Budget r2582Packed 2582 r2582Den 2496 64 380 := @join r2582Packed 2582 r2582Den 2496 32 32 167 213 r2582S2496N32 r2582S2528N32
private theorem r2582S2560N64 : Budget r2582Packed 2582 r2582Den 2560 64 813 := @join r2582Packed 2582 r2582Den 2560 32 32 288 525 r2582S2560N32 r2582S2592N32
private theorem r2582S2624N64 : Budget r2582Packed 2582 r2582Den 2624 64 2125 := @join r2582Packed 2582 r2582Den 2624 32 32 1127 998 r2582S2624N32 r2582S2656N32
private theorem r2582S2304N128 : Budget r2582Packed 2582 r2582Den 2304 128 540 := @join r2582Packed 2582 r2582Den 2304 64 64 4 536 r2582S2304N64 r2582S2368N64
private theorem r2582S2432N128 : Budget r2582Packed 2582 r2582Den 2432 128 723 := @join r2582Packed 2582 r2582Den 2432 64 64 343 380 r2582S2432N64 r2582S2496N64
private theorem r2582S2560N128 : Budget r2582Packed 2582 r2582Den 2560 128 2938 := @join r2582Packed 2582 r2582Den 2560 64 64 813 2125 r2582S2560N64 r2582S2624N64
private theorem r2582S2304N256 : Budget r2582Packed 2582 r2582Den 2304 256 1263 := @join r2582Packed 2582 r2582Den 2304 128 128 540 723 r2582S2304N128 r2582S2432N128
private theorem r2582S2560N148 : Budget r2582Packed 2582 r2582Den 2560 148 2949 := @join r2582Packed 2582 r2582Den 2560 128 20 2938 11 r2582S2560N128 r2582S2688N20
private theorem r2582S2304N404 : Budget r2582Packed 2582 r2582Den 2304 404 4212 := @join r2582Packed 2582 r2582Den 2304 256 148 1263 2949 r2582S2304N256 r2582S2560N148
theorem r2582Part3 : Budget r2582Packed 2582 r2582Den 2304 404 4212 := r2582S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
