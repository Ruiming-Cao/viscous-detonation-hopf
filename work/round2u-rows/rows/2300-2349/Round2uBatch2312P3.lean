import Round2uBatch2312Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2312G144 : Budget r2312Packed 2312 r2312Den 2304 16 16 := by decide +kernel
private theorem r2312G145 : Budget r2312Packed 2312 r2312Den 2320 16 7 := by decide +kernel
private theorem r2312G146 : Budget r2312Packed 2312 r2312Den 2336 16 6 := by decide +kernel
private theorem r2312G147 : Budget r2312Packed 2312 r2312Den 2352 16 5 := by decide +kernel
private theorem r2312G148 : Budget r2312Packed 2312 r2312Den 2368 16 3 := by decide +kernel
private theorem r2312G149 : Budget r2312Packed 2312 r2312Den 2384 16 1 := by decide +kernel
private theorem r2312G150 : Budget r2312Packed 2312 r2312Den 2400 16 2 := by decide +kernel
private theorem r2312G151 : Budget r2312Packed 2312 r2312Den 2416 16 1 := by decide +kernel
private theorem r2312G152 : Budget r2312Packed 2312 r2312Den 2432 16 1 := by decide +kernel
private theorem r2312G153 : Budget r2312Packed 2312 r2312Den 2448 16 2 := by decide +kernel
private theorem r2312G154 : Budget r2312Packed 2312 r2312Den 2464 16 1 := by decide +kernel
private theorem r2312G155 : Budget r2312Packed 2312 r2312Den 2480 16 2 := by decide +kernel
private theorem r2312G156 : Budget r2312Packed 2312 r2312Den 2496 16 1 := by decide +kernel
private theorem r2312G157 : Budget r2312Packed 2312 r2312Den 2512 16 1 := by decide +kernel
private theorem r2312G158 : Budget r2312Packed 2312 r2312Den 2528 16 2 := by decide +kernel
private theorem r2312G159 : Budget r2312Packed 2312 r2312Den 2544 16 2 := by decide +kernel
private theorem r2312G160 : Budget r2312Packed 2312 r2312Den 2560 16 4 := by decide +kernel
private theorem r2312G161 : Budget r2312Packed 2312 r2312Den 2576 16 3 := by decide +kernel
private theorem r2312G162 : Budget r2312Packed 2312 r2312Den 2592 16 4 := by decide +kernel
private theorem r2312G163 : Budget r2312Packed 2312 r2312Den 2608 16 10 := by decide +kernel
private theorem r2312G164 : Budget r2312Packed 2312 r2312Den 2624 16 7 := by decide +kernel
private theorem r2312G165 : Budget r2312Packed 2312 r2312Den 2640 16 9 := by decide +kernel
private theorem r2312G166 : Budget r2312Packed 2312 r2312Den 2656 16 8 := by decide +kernel
private theorem r2312G167 : Budget r2312Packed 2312 r2312Den 2672 16 5 := by decide +kernel
private theorem r2312G168 : Budget r2312Packed 2312 r2312Den 2688 16 1 := by decide +kernel
private theorem r2312G169 : Budget r2312Packed 2312 r2312Den 2704 4 0 := by decide +kernel
private theorem r2312S2304N32 : Budget r2312Packed 2312 r2312Den 2304 32 23 := @join r2312Packed 2312 r2312Den 2304 16 16 16 7 r2312G144 r2312G145
private theorem r2312S2336N32 : Budget r2312Packed 2312 r2312Den 2336 32 11 := @join r2312Packed 2312 r2312Den 2336 16 16 6 5 r2312G146 r2312G147
private theorem r2312S2368N32 : Budget r2312Packed 2312 r2312Den 2368 32 4 := @join r2312Packed 2312 r2312Den 2368 16 16 3 1 r2312G148 r2312G149
private theorem r2312S2400N32 : Budget r2312Packed 2312 r2312Den 2400 32 3 := @join r2312Packed 2312 r2312Den 2400 16 16 2 1 r2312G150 r2312G151
private theorem r2312S2432N32 : Budget r2312Packed 2312 r2312Den 2432 32 3 := @join r2312Packed 2312 r2312Den 2432 16 16 1 2 r2312G152 r2312G153
private theorem r2312S2464N32 : Budget r2312Packed 2312 r2312Den 2464 32 3 := @join r2312Packed 2312 r2312Den 2464 16 16 1 2 r2312G154 r2312G155
private theorem r2312S2496N32 : Budget r2312Packed 2312 r2312Den 2496 32 2 := @join r2312Packed 2312 r2312Den 2496 16 16 1 1 r2312G156 r2312G157
private theorem r2312S2528N32 : Budget r2312Packed 2312 r2312Den 2528 32 4 := @join r2312Packed 2312 r2312Den 2528 16 16 2 2 r2312G158 r2312G159
private theorem r2312S2560N32 : Budget r2312Packed 2312 r2312Den 2560 32 7 := @join r2312Packed 2312 r2312Den 2560 16 16 4 3 r2312G160 r2312G161
private theorem r2312S2592N32 : Budget r2312Packed 2312 r2312Den 2592 32 14 := @join r2312Packed 2312 r2312Den 2592 16 16 4 10 r2312G162 r2312G163
private theorem r2312S2624N32 : Budget r2312Packed 2312 r2312Den 2624 32 16 := @join r2312Packed 2312 r2312Den 2624 16 16 7 9 r2312G164 r2312G165
private theorem r2312S2656N32 : Budget r2312Packed 2312 r2312Den 2656 32 13 := @join r2312Packed 2312 r2312Den 2656 16 16 8 5 r2312G166 r2312G167
private theorem r2312S2688N20 : Budget r2312Packed 2312 r2312Den 2688 20 1 := @join r2312Packed 2312 r2312Den 2688 16 4 1 0 r2312G168 r2312G169
private theorem r2312S2304N64 : Budget r2312Packed 2312 r2312Den 2304 64 34 := @join r2312Packed 2312 r2312Den 2304 32 32 23 11 r2312S2304N32 r2312S2336N32
private theorem r2312S2368N64 : Budget r2312Packed 2312 r2312Den 2368 64 7 := @join r2312Packed 2312 r2312Den 2368 32 32 4 3 r2312S2368N32 r2312S2400N32
private theorem r2312S2432N64 : Budget r2312Packed 2312 r2312Den 2432 64 6 := @join r2312Packed 2312 r2312Den 2432 32 32 3 3 r2312S2432N32 r2312S2464N32
private theorem r2312S2496N64 : Budget r2312Packed 2312 r2312Den 2496 64 6 := @join r2312Packed 2312 r2312Den 2496 32 32 2 4 r2312S2496N32 r2312S2528N32
private theorem r2312S2560N64 : Budget r2312Packed 2312 r2312Den 2560 64 21 := @join r2312Packed 2312 r2312Den 2560 32 32 7 14 r2312S2560N32 r2312S2592N32
private theorem r2312S2624N64 : Budget r2312Packed 2312 r2312Den 2624 64 29 := @join r2312Packed 2312 r2312Den 2624 32 32 16 13 r2312S2624N32 r2312S2656N32
private theorem r2312S2304N128 : Budget r2312Packed 2312 r2312Den 2304 128 41 := @join r2312Packed 2312 r2312Den 2304 64 64 34 7 r2312S2304N64 r2312S2368N64
private theorem r2312S2432N128 : Budget r2312Packed 2312 r2312Den 2432 128 12 := @join r2312Packed 2312 r2312Den 2432 64 64 6 6 r2312S2432N64 r2312S2496N64
private theorem r2312S2560N128 : Budget r2312Packed 2312 r2312Den 2560 128 50 := @join r2312Packed 2312 r2312Den 2560 64 64 21 29 r2312S2560N64 r2312S2624N64
private theorem r2312S2304N256 : Budget r2312Packed 2312 r2312Den 2304 256 53 := @join r2312Packed 2312 r2312Den 2304 128 128 41 12 r2312S2304N128 r2312S2432N128
private theorem r2312S2560N148 : Budget r2312Packed 2312 r2312Den 2560 148 51 := @join r2312Packed 2312 r2312Den 2560 128 20 50 1 r2312S2560N128 r2312S2688N20
private theorem r2312S2304N404 : Budget r2312Packed 2312 r2312Den 2304 404 104 := @join r2312Packed 2312 r2312Den 2304 256 148 53 51 r2312S2304N256 r2312S2560N148
theorem r2312Part3 : Budget r2312Packed 2312 r2312Den 2304 404 104 := r2312S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
