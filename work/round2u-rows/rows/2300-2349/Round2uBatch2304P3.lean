import Round2uBatch2304Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2304G144 : Budget r2304Packed 2304 r2304Den 2304 16 10 := by decide +kernel
private theorem r2304G145 : Budget r2304Packed 2304 r2304Den 2320 16 7 := by decide +kernel
private theorem r2304G146 : Budget r2304Packed 2304 r2304Den 2336 16 6 := by decide +kernel
private theorem r2304G147 : Budget r2304Packed 2304 r2304Den 2352 16 5 := by decide +kernel
private theorem r2304G148 : Budget r2304Packed 2304 r2304Den 2368 16 3 := by decide +kernel
private theorem r2304G149 : Budget r2304Packed 2304 r2304Den 2384 16 3 := by decide +kernel
private theorem r2304G150 : Budget r2304Packed 2304 r2304Den 2400 16 2 := by decide +kernel
private theorem r2304G151 : Budget r2304Packed 2304 r2304Den 2416 16 2 := by decide +kernel
private theorem r2304G152 : Budget r2304Packed 2304 r2304Den 2432 16 1 := by decide +kernel
private theorem r2304G153 : Budget r2304Packed 2304 r2304Den 2448 16 1 := by decide +kernel
private theorem r2304G154 : Budget r2304Packed 2304 r2304Den 2464 16 1 := by decide +kernel
private theorem r2304G155 : Budget r2304Packed 2304 r2304Den 2480 16 1 := by decide +kernel
private theorem r2304G156 : Budget r2304Packed 2304 r2304Den 2496 16 1 := by decide +kernel
private theorem r2304G157 : Budget r2304Packed 2304 r2304Den 2512 16 1 := by decide +kernel
private theorem r2304G158 : Budget r2304Packed 2304 r2304Den 2528 16 1 := by decide +kernel
private theorem r2304G159 : Budget r2304Packed 2304 r2304Den 2544 16 1 := by decide +kernel
private theorem r2304G160 : Budget r2304Packed 2304 r2304Den 2560 16 3 := by decide +kernel
private theorem r2304G161 : Budget r2304Packed 2304 r2304Den 2576 16 3 := by decide +kernel
private theorem r2304G162 : Budget r2304Packed 2304 r2304Den 2592 16 4 := by decide +kernel
private theorem r2304G163 : Budget r2304Packed 2304 r2304Den 2608 16 4 := by decide +kernel
private theorem r2304G164 : Budget r2304Packed 2304 r2304Den 2624 16 5 := by decide +kernel
private theorem r2304G165 : Budget r2304Packed 2304 r2304Den 2640 16 8 := by decide +kernel
private theorem r2304G166 : Budget r2304Packed 2304 r2304Den 2656 16 6 := by decide +kernel
private theorem r2304G167 : Budget r2304Packed 2304 r2304Den 2672 16 7 := by decide +kernel
private theorem r2304G168 : Budget r2304Packed 2304 r2304Den 2688 16 1 := by decide +kernel
private theorem r2304G169 : Budget r2304Packed 2304 r2304Den 2704 4 0 := by decide +kernel
private theorem r2304S2304N32 : Budget r2304Packed 2304 r2304Den 2304 32 17 := @join r2304Packed 2304 r2304Den 2304 16 16 10 7 r2304G144 r2304G145
private theorem r2304S2336N32 : Budget r2304Packed 2304 r2304Den 2336 32 11 := @join r2304Packed 2304 r2304Den 2336 16 16 6 5 r2304G146 r2304G147
private theorem r2304S2368N32 : Budget r2304Packed 2304 r2304Den 2368 32 6 := @join r2304Packed 2304 r2304Den 2368 16 16 3 3 r2304G148 r2304G149
private theorem r2304S2400N32 : Budget r2304Packed 2304 r2304Den 2400 32 4 := @join r2304Packed 2304 r2304Den 2400 16 16 2 2 r2304G150 r2304G151
private theorem r2304S2432N32 : Budget r2304Packed 2304 r2304Den 2432 32 2 := @join r2304Packed 2304 r2304Den 2432 16 16 1 1 r2304G152 r2304G153
private theorem r2304S2464N32 : Budget r2304Packed 2304 r2304Den 2464 32 2 := @join r2304Packed 2304 r2304Den 2464 16 16 1 1 r2304G154 r2304G155
private theorem r2304S2496N32 : Budget r2304Packed 2304 r2304Den 2496 32 2 := @join r2304Packed 2304 r2304Den 2496 16 16 1 1 r2304G156 r2304G157
private theorem r2304S2528N32 : Budget r2304Packed 2304 r2304Den 2528 32 2 := @join r2304Packed 2304 r2304Den 2528 16 16 1 1 r2304G158 r2304G159
private theorem r2304S2560N32 : Budget r2304Packed 2304 r2304Den 2560 32 6 := @join r2304Packed 2304 r2304Den 2560 16 16 3 3 r2304G160 r2304G161
private theorem r2304S2592N32 : Budget r2304Packed 2304 r2304Den 2592 32 8 := @join r2304Packed 2304 r2304Den 2592 16 16 4 4 r2304G162 r2304G163
private theorem r2304S2624N32 : Budget r2304Packed 2304 r2304Den 2624 32 13 := @join r2304Packed 2304 r2304Den 2624 16 16 5 8 r2304G164 r2304G165
private theorem r2304S2656N32 : Budget r2304Packed 2304 r2304Den 2656 32 13 := @join r2304Packed 2304 r2304Den 2656 16 16 6 7 r2304G166 r2304G167
private theorem r2304S2688N20 : Budget r2304Packed 2304 r2304Den 2688 20 1 := @join r2304Packed 2304 r2304Den 2688 16 4 1 0 r2304G168 r2304G169
private theorem r2304S2304N64 : Budget r2304Packed 2304 r2304Den 2304 64 28 := @join r2304Packed 2304 r2304Den 2304 32 32 17 11 r2304S2304N32 r2304S2336N32
private theorem r2304S2368N64 : Budget r2304Packed 2304 r2304Den 2368 64 10 := @join r2304Packed 2304 r2304Den 2368 32 32 6 4 r2304S2368N32 r2304S2400N32
private theorem r2304S2432N64 : Budget r2304Packed 2304 r2304Den 2432 64 4 := @join r2304Packed 2304 r2304Den 2432 32 32 2 2 r2304S2432N32 r2304S2464N32
private theorem r2304S2496N64 : Budget r2304Packed 2304 r2304Den 2496 64 4 := @join r2304Packed 2304 r2304Den 2496 32 32 2 2 r2304S2496N32 r2304S2528N32
private theorem r2304S2560N64 : Budget r2304Packed 2304 r2304Den 2560 64 14 := @join r2304Packed 2304 r2304Den 2560 32 32 6 8 r2304S2560N32 r2304S2592N32
private theorem r2304S2624N64 : Budget r2304Packed 2304 r2304Den 2624 64 26 := @join r2304Packed 2304 r2304Den 2624 32 32 13 13 r2304S2624N32 r2304S2656N32
private theorem r2304S2304N128 : Budget r2304Packed 2304 r2304Den 2304 128 38 := @join r2304Packed 2304 r2304Den 2304 64 64 28 10 r2304S2304N64 r2304S2368N64
private theorem r2304S2432N128 : Budget r2304Packed 2304 r2304Den 2432 128 8 := @join r2304Packed 2304 r2304Den 2432 64 64 4 4 r2304S2432N64 r2304S2496N64
private theorem r2304S2560N128 : Budget r2304Packed 2304 r2304Den 2560 128 40 := @join r2304Packed 2304 r2304Den 2560 64 64 14 26 r2304S2560N64 r2304S2624N64
private theorem r2304S2304N256 : Budget r2304Packed 2304 r2304Den 2304 256 46 := @join r2304Packed 2304 r2304Den 2304 128 128 38 8 r2304S2304N128 r2304S2432N128
private theorem r2304S2560N148 : Budget r2304Packed 2304 r2304Den 2560 148 41 := @join r2304Packed 2304 r2304Den 2560 128 20 40 1 r2304S2560N128 r2304S2688N20
private theorem r2304S2304N404 : Budget r2304Packed 2304 r2304Den 2304 404 87 := @join r2304Packed 2304 r2304Den 2304 256 148 46 41 r2304S2304N256 r2304S2560N148
theorem r2304Part3 : Budget r2304Packed 2304 r2304Den 2304 404 87 := r2304S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
