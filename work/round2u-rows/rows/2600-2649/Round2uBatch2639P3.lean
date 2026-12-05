import Round2uBatch2639Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2639G144 : Budget r2639Packed 2639 r2639Den 2304 16 1 := by decide +kernel
private theorem r2639G145 : Budget r2639Packed 2639 r2639Den 2320 16 1 := by decide +kernel
private theorem r2639G146 : Budget r2639Packed 2639 r2639Den 2336 16 1 := by decide +kernel
private theorem r2639G147 : Budget r2639Packed 2639 r2639Den 2352 16 1 := by decide +kernel
private theorem r2639G148 : Budget r2639Packed 2639 r2639Den 2368 16 1 := by decide +kernel
private theorem r2639G149 : Budget r2639Packed 2639 r2639Den 2384 16 16 := by decide +kernel
private theorem r2639G150 : Budget r2639Packed 2639 r2639Den 2400 16 17 := by decide +kernel
private theorem r2639G151 : Budget r2639Packed 2639 r2639Den 2416 16 11 := by decide +kernel
private theorem r2639G152 : Budget r2639Packed 2639 r2639Den 2432 16 9 := by decide +kernel
private theorem r2639G153 : Budget r2639Packed 2639 r2639Den 2448 16 13 := by decide +kernel
private theorem r2639G154 : Budget r2639Packed 2639 r2639Den 2464 16 8 := by decide +kernel
private theorem r2639G155 : Budget r2639Packed 2639 r2639Den 2480 16 9 := by decide +kernel
private theorem r2639G156 : Budget r2639Packed 2639 r2639Den 2496 16 7 := by decide +kernel
private theorem r2639G157 : Budget r2639Packed 2639 r2639Den 2512 16 10 := by decide +kernel
private theorem r2639G158 : Budget r2639Packed 2639 r2639Den 2528 16 12 := by decide +kernel
private theorem r2639G159 : Budget r2639Packed 2639 r2639Den 2544 16 11 := by decide +kernel
private theorem r2639G160 : Budget r2639Packed 2639 r2639Den 2560 16 75 := by decide +kernel
private theorem r2639G161 : Budget r2639Packed 2639 r2639Den 2576 16 75 := by decide +kernel
private theorem r2639G162 : Budget r2639Packed 2639 r2639Den 2592 16 117 := by decide +kernel
private theorem r2639G163 : Budget r2639Packed 2639 r2639Den 2608 16 208 := by decide +kernel
private theorem r2639G164 : Budget r2639Packed 2639 r2639Den 2624 16 313 := by decide +kernel
private theorem r2639G165 : Budget r2639Packed 2639 r2639Den 2640 16 48 := by decide +kernel
private theorem r2639G166 : Budget r2639Packed 2639 r2639Den 2656 16 63 := by decide +kernel
private theorem r2639G167 : Budget r2639Packed 2639 r2639Den 2672 16 66 := by decide +kernel
private theorem r2639G168 : Budget r2639Packed 2639 r2639Den 2688 16 2 := by decide +kernel
private theorem r2639G169 : Budget r2639Packed 2639 r2639Den 2704 4 0 := by decide +kernel
private theorem r2639S2304N32 : Budget r2639Packed 2639 r2639Den 2304 32 2 := @join r2639Packed 2639 r2639Den 2304 16 16 1 1 r2639G144 r2639G145
private theorem r2639S2336N32 : Budget r2639Packed 2639 r2639Den 2336 32 2 := @join r2639Packed 2639 r2639Den 2336 16 16 1 1 r2639G146 r2639G147
private theorem r2639S2368N32 : Budget r2639Packed 2639 r2639Den 2368 32 17 := @join r2639Packed 2639 r2639Den 2368 16 16 1 16 r2639G148 r2639G149
private theorem r2639S2400N32 : Budget r2639Packed 2639 r2639Den 2400 32 28 := @join r2639Packed 2639 r2639Den 2400 16 16 17 11 r2639G150 r2639G151
private theorem r2639S2432N32 : Budget r2639Packed 2639 r2639Den 2432 32 22 := @join r2639Packed 2639 r2639Den 2432 16 16 9 13 r2639G152 r2639G153
private theorem r2639S2464N32 : Budget r2639Packed 2639 r2639Den 2464 32 17 := @join r2639Packed 2639 r2639Den 2464 16 16 8 9 r2639G154 r2639G155
private theorem r2639S2496N32 : Budget r2639Packed 2639 r2639Den 2496 32 17 := @join r2639Packed 2639 r2639Den 2496 16 16 7 10 r2639G156 r2639G157
private theorem r2639S2528N32 : Budget r2639Packed 2639 r2639Den 2528 32 23 := @join r2639Packed 2639 r2639Den 2528 16 16 12 11 r2639G158 r2639G159
private theorem r2639S2560N32 : Budget r2639Packed 2639 r2639Den 2560 32 150 := @join r2639Packed 2639 r2639Den 2560 16 16 75 75 r2639G160 r2639G161
private theorem r2639S2592N32 : Budget r2639Packed 2639 r2639Den 2592 32 325 := @join r2639Packed 2639 r2639Den 2592 16 16 117 208 r2639G162 r2639G163
private theorem r2639S2624N32 : Budget r2639Packed 2639 r2639Den 2624 32 361 := @join r2639Packed 2639 r2639Den 2624 16 16 313 48 r2639G164 r2639G165
private theorem r2639S2656N32 : Budget r2639Packed 2639 r2639Den 2656 32 129 := @join r2639Packed 2639 r2639Den 2656 16 16 63 66 r2639G166 r2639G167
private theorem r2639S2688N20 : Budget r2639Packed 2639 r2639Den 2688 20 2 := @join r2639Packed 2639 r2639Den 2688 16 4 2 0 r2639G168 r2639G169
private theorem r2639S2304N64 : Budget r2639Packed 2639 r2639Den 2304 64 4 := @join r2639Packed 2639 r2639Den 2304 32 32 2 2 r2639S2304N32 r2639S2336N32
private theorem r2639S2368N64 : Budget r2639Packed 2639 r2639Den 2368 64 45 := @join r2639Packed 2639 r2639Den 2368 32 32 17 28 r2639S2368N32 r2639S2400N32
private theorem r2639S2432N64 : Budget r2639Packed 2639 r2639Den 2432 64 39 := @join r2639Packed 2639 r2639Den 2432 32 32 22 17 r2639S2432N32 r2639S2464N32
private theorem r2639S2496N64 : Budget r2639Packed 2639 r2639Den 2496 64 40 := @join r2639Packed 2639 r2639Den 2496 32 32 17 23 r2639S2496N32 r2639S2528N32
private theorem r2639S2560N64 : Budget r2639Packed 2639 r2639Den 2560 64 475 := @join r2639Packed 2639 r2639Den 2560 32 32 150 325 r2639S2560N32 r2639S2592N32
private theorem r2639S2624N64 : Budget r2639Packed 2639 r2639Den 2624 64 490 := @join r2639Packed 2639 r2639Den 2624 32 32 361 129 r2639S2624N32 r2639S2656N32
private theorem r2639S2304N128 : Budget r2639Packed 2639 r2639Den 2304 128 49 := @join r2639Packed 2639 r2639Den 2304 64 64 4 45 r2639S2304N64 r2639S2368N64
private theorem r2639S2432N128 : Budget r2639Packed 2639 r2639Den 2432 128 79 := @join r2639Packed 2639 r2639Den 2432 64 64 39 40 r2639S2432N64 r2639S2496N64
private theorem r2639S2560N128 : Budget r2639Packed 2639 r2639Den 2560 128 965 := @join r2639Packed 2639 r2639Den 2560 64 64 475 490 r2639S2560N64 r2639S2624N64
private theorem r2639S2304N256 : Budget r2639Packed 2639 r2639Den 2304 256 128 := @join r2639Packed 2639 r2639Den 2304 128 128 49 79 r2639S2304N128 r2639S2432N128
private theorem r2639S2560N148 : Budget r2639Packed 2639 r2639Den 2560 148 967 := @join r2639Packed 2639 r2639Den 2560 128 20 965 2 r2639S2560N128 r2639S2688N20
private theorem r2639S2304N404 : Budget r2639Packed 2639 r2639Den 2304 404 1095 := @join r2639Packed 2639 r2639Den 2304 256 148 128 967 r2639S2304N256 r2639S2560N148
theorem r2639Part3 : Budget r2639Packed 2639 r2639Den 2304 404 1095 := r2639S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
