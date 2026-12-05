import Round2uBatch2667Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2667G144 : Budget r2667Packed 2667 r2667Den 2304 16 1 := by decide +kernel
private theorem r2667G145 : Budget r2667Packed 2667 r2667Den 2320 16 1 := by decide +kernel
private theorem r2667G146 : Budget r2667Packed 2667 r2667Den 2336 16 1 := by decide +kernel
private theorem r2667G147 : Budget r2667Packed 2667 r2667Den 2352 16 1 := by decide +kernel
private theorem r2667G148 : Budget r2667Packed 2667 r2667Den 2368 16 1 := by decide +kernel
private theorem r2667G149 : Budget r2667Packed 2667 r2667Den 2384 16 14 := by decide +kernel
private theorem r2667G150 : Budget r2667Packed 2667 r2667Den 2400 16 20 := by decide +kernel
private theorem r2667G151 : Budget r2667Packed 2667 r2667Den 2416 16 13 := by decide +kernel
private theorem r2667G152 : Budget r2667Packed 2667 r2667Den 2432 16 7 := by decide +kernel
private theorem r2667G153 : Budget r2667Packed 2667 r2667Den 2448 16 9 := by decide +kernel
private theorem r2667G154 : Budget r2667Packed 2667 r2667Den 2464 16 8 := by decide +kernel
private theorem r2667G155 : Budget r2667Packed 2667 r2667Den 2480 16 6 := by decide +kernel
private theorem r2667G156 : Budget r2667Packed 2667 r2667Den 2496 16 13 := by decide +kernel
private theorem r2667G157 : Budget r2667Packed 2667 r2667Den 2512 16 12 := by decide +kernel
private theorem r2667G158 : Budget r2667Packed 2667 r2667Den 2528 16 14 := by decide +kernel
private theorem r2667G159 : Budget r2667Packed 2667 r2667Den 2544 16 17 := by decide +kernel
private theorem r2667G160 : Budget r2667Packed 2667 r2667Den 2560 16 14 := by decide +kernel
private theorem r2667G161 : Budget r2667Packed 2667 r2667Den 2576 16 26 := by decide +kernel
private theorem r2667G162 : Budget r2667Packed 2667 r2667Den 2592 16 46 := by decide +kernel
private theorem r2667G163 : Budget r2667Packed 2667 r2667Den 2608 16 74 := by decide +kernel
private theorem r2667G164 : Budget r2667Packed 2667 r2667Den 2624 16 139 := by decide +kernel
private theorem r2667G165 : Budget r2667Packed 2667 r2667Den 2640 16 256 := by decide +kernel
private theorem r2667G166 : Budget r2667Packed 2667 r2667Den 2656 16 341 := by decide +kernel
private theorem r2667G167 : Budget r2667Packed 2667 r2667Den 2672 16 43 := by decide +kernel
private theorem r2667G168 : Budget r2667Packed 2667 r2667Den 2688 16 3 := by decide +kernel
private theorem r2667G169 : Budget r2667Packed 2667 r2667Den 2704 4 0 := by decide +kernel
private theorem r2667S2304N32 : Budget r2667Packed 2667 r2667Den 2304 32 2 := @join r2667Packed 2667 r2667Den 2304 16 16 1 1 r2667G144 r2667G145
private theorem r2667S2336N32 : Budget r2667Packed 2667 r2667Den 2336 32 2 := @join r2667Packed 2667 r2667Den 2336 16 16 1 1 r2667G146 r2667G147
private theorem r2667S2368N32 : Budget r2667Packed 2667 r2667Den 2368 32 15 := @join r2667Packed 2667 r2667Den 2368 16 16 1 14 r2667G148 r2667G149
private theorem r2667S2400N32 : Budget r2667Packed 2667 r2667Den 2400 32 33 := @join r2667Packed 2667 r2667Den 2400 16 16 20 13 r2667G150 r2667G151
private theorem r2667S2432N32 : Budget r2667Packed 2667 r2667Den 2432 32 16 := @join r2667Packed 2667 r2667Den 2432 16 16 7 9 r2667G152 r2667G153
private theorem r2667S2464N32 : Budget r2667Packed 2667 r2667Den 2464 32 14 := @join r2667Packed 2667 r2667Den 2464 16 16 8 6 r2667G154 r2667G155
private theorem r2667S2496N32 : Budget r2667Packed 2667 r2667Den 2496 32 25 := @join r2667Packed 2667 r2667Den 2496 16 16 13 12 r2667G156 r2667G157
private theorem r2667S2528N32 : Budget r2667Packed 2667 r2667Den 2528 32 31 := @join r2667Packed 2667 r2667Den 2528 16 16 14 17 r2667G158 r2667G159
private theorem r2667S2560N32 : Budget r2667Packed 2667 r2667Den 2560 32 40 := @join r2667Packed 2667 r2667Den 2560 16 16 14 26 r2667G160 r2667G161
private theorem r2667S2592N32 : Budget r2667Packed 2667 r2667Den 2592 32 120 := @join r2667Packed 2667 r2667Den 2592 16 16 46 74 r2667G162 r2667G163
private theorem r2667S2624N32 : Budget r2667Packed 2667 r2667Den 2624 32 395 := @join r2667Packed 2667 r2667Den 2624 16 16 139 256 r2667G164 r2667G165
private theorem r2667S2656N32 : Budget r2667Packed 2667 r2667Den 2656 32 384 := @join r2667Packed 2667 r2667Den 2656 16 16 341 43 r2667G166 r2667G167
private theorem r2667S2688N20 : Budget r2667Packed 2667 r2667Den 2688 20 3 := @join r2667Packed 2667 r2667Den 2688 16 4 3 0 r2667G168 r2667G169
private theorem r2667S2304N64 : Budget r2667Packed 2667 r2667Den 2304 64 4 := @join r2667Packed 2667 r2667Den 2304 32 32 2 2 r2667S2304N32 r2667S2336N32
private theorem r2667S2368N64 : Budget r2667Packed 2667 r2667Den 2368 64 48 := @join r2667Packed 2667 r2667Den 2368 32 32 15 33 r2667S2368N32 r2667S2400N32
private theorem r2667S2432N64 : Budget r2667Packed 2667 r2667Den 2432 64 30 := @join r2667Packed 2667 r2667Den 2432 32 32 16 14 r2667S2432N32 r2667S2464N32
private theorem r2667S2496N64 : Budget r2667Packed 2667 r2667Den 2496 64 56 := @join r2667Packed 2667 r2667Den 2496 32 32 25 31 r2667S2496N32 r2667S2528N32
private theorem r2667S2560N64 : Budget r2667Packed 2667 r2667Den 2560 64 160 := @join r2667Packed 2667 r2667Den 2560 32 32 40 120 r2667S2560N32 r2667S2592N32
private theorem r2667S2624N64 : Budget r2667Packed 2667 r2667Den 2624 64 779 := @join r2667Packed 2667 r2667Den 2624 32 32 395 384 r2667S2624N32 r2667S2656N32
private theorem r2667S2304N128 : Budget r2667Packed 2667 r2667Den 2304 128 52 := @join r2667Packed 2667 r2667Den 2304 64 64 4 48 r2667S2304N64 r2667S2368N64
private theorem r2667S2432N128 : Budget r2667Packed 2667 r2667Den 2432 128 86 := @join r2667Packed 2667 r2667Den 2432 64 64 30 56 r2667S2432N64 r2667S2496N64
private theorem r2667S2560N128 : Budget r2667Packed 2667 r2667Den 2560 128 939 := @join r2667Packed 2667 r2667Den 2560 64 64 160 779 r2667S2560N64 r2667S2624N64
private theorem r2667S2304N256 : Budget r2667Packed 2667 r2667Den 2304 256 138 := @join r2667Packed 2667 r2667Den 2304 128 128 52 86 r2667S2304N128 r2667S2432N128
private theorem r2667S2560N148 : Budget r2667Packed 2667 r2667Den 2560 148 942 := @join r2667Packed 2667 r2667Den 2560 128 20 939 3 r2667S2560N128 r2667S2688N20
private theorem r2667S2304N404 : Budget r2667Packed 2667 r2667Den 2304 404 1080 := @join r2667Packed 2667 r2667Den 2304 256 148 138 942 r2667S2304N256 r2667S2560N148
theorem r2667Part3 : Budget r2667Packed 2667 r2667Den 2304 404 1080 := r2667S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
