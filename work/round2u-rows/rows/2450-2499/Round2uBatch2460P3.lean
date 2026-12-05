import Round2uBatch2460Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2460G144 : Budget r2460Packed 2460 r2460Den 2304 16 1 := by decide +kernel
private theorem r2460G145 : Budget r2460Packed 2460 r2460Den 2320 16 1 := by decide +kernel
private theorem r2460G146 : Budget r2460Packed 2460 r2460Den 2336 16 1 := by decide +kernel
private theorem r2460G147 : Budget r2460Packed 2460 r2460Den 2352 16 1 := by decide +kernel
private theorem r2460G148 : Budget r2460Packed 2460 r2460Den 2368 16 2 := by decide +kernel
private theorem r2460G149 : Budget r2460Packed 2460 r2460Den 2384 16 43 := by decide +kernel
private theorem r2460G150 : Budget r2460Packed 2460 r2460Den 2400 16 25 := by decide +kernel
private theorem r2460G151 : Budget r2460Packed 2460 r2460Den 2416 16 32 := by decide +kernel
private theorem r2460G152 : Budget r2460Packed 2460 r2460Den 2432 16 18 := by decide +kernel
private theorem r2460G153 : Budget r2460Packed 2460 r2460Den 2448 16 29 := by decide +kernel
private theorem r2460G154 : Budget r2460Packed 2460 r2460Den 2464 16 18 := by decide +kernel
private theorem r2460G155 : Budget r2460Packed 2460 r2460Den 2480 16 15 := by decide +kernel
private theorem r2460G156 : Budget r2460Packed 2460 r2460Den 2496 16 17 := by decide +kernel
private theorem r2460G157 : Budget r2460Packed 2460 r2460Den 2512 16 19 := by decide +kernel
private theorem r2460G158 : Budget r2460Packed 2460 r2460Den 2528 16 12 := by decide +kernel
private theorem r2460G159 : Budget r2460Packed 2460 r2460Den 2544 16 39 := by decide +kernel
private theorem r2460G160 : Budget r2460Packed 2460 r2460Den 2560 16 26 := by decide +kernel
private theorem r2460G161 : Budget r2460Packed 2460 r2460Den 2576 16 28 := by decide +kernel
private theorem r2460G162 : Budget r2460Packed 2460 r2460Den 2592 16 87 := by decide +kernel
private theorem r2460G163 : Budget r2460Packed 2460 r2460Den 2608 16 67 := by decide +kernel
private theorem r2460G164 : Budget r2460Packed 2460 r2460Den 2624 16 86 := by decide +kernel
private theorem r2460G165 : Budget r2460Packed 2460 r2460Den 2640 16 100 := by decide +kernel
private theorem r2460G166 : Budget r2460Packed 2460 r2460Den 2656 16 234 := by decide +kernel
private theorem r2460G167 : Budget r2460Packed 2460 r2460Den 2672 16 275 := by decide +kernel
private theorem r2460G168 : Budget r2460Packed 2460 r2460Den 2688 16 4 := by decide +kernel
private theorem r2460G169 : Budget r2460Packed 2460 r2460Den 2704 4 0 := by decide +kernel
private theorem r2460S2304N32 : Budget r2460Packed 2460 r2460Den 2304 32 2 := @join r2460Packed 2460 r2460Den 2304 16 16 1 1 r2460G144 r2460G145
private theorem r2460S2336N32 : Budget r2460Packed 2460 r2460Den 2336 32 2 := @join r2460Packed 2460 r2460Den 2336 16 16 1 1 r2460G146 r2460G147
private theorem r2460S2368N32 : Budget r2460Packed 2460 r2460Den 2368 32 45 := @join r2460Packed 2460 r2460Den 2368 16 16 2 43 r2460G148 r2460G149
private theorem r2460S2400N32 : Budget r2460Packed 2460 r2460Den 2400 32 57 := @join r2460Packed 2460 r2460Den 2400 16 16 25 32 r2460G150 r2460G151
private theorem r2460S2432N32 : Budget r2460Packed 2460 r2460Den 2432 32 47 := @join r2460Packed 2460 r2460Den 2432 16 16 18 29 r2460G152 r2460G153
private theorem r2460S2464N32 : Budget r2460Packed 2460 r2460Den 2464 32 33 := @join r2460Packed 2460 r2460Den 2464 16 16 18 15 r2460G154 r2460G155
private theorem r2460S2496N32 : Budget r2460Packed 2460 r2460Den 2496 32 36 := @join r2460Packed 2460 r2460Den 2496 16 16 17 19 r2460G156 r2460G157
private theorem r2460S2528N32 : Budget r2460Packed 2460 r2460Den 2528 32 51 := @join r2460Packed 2460 r2460Den 2528 16 16 12 39 r2460G158 r2460G159
private theorem r2460S2560N32 : Budget r2460Packed 2460 r2460Den 2560 32 54 := @join r2460Packed 2460 r2460Den 2560 16 16 26 28 r2460G160 r2460G161
private theorem r2460S2592N32 : Budget r2460Packed 2460 r2460Den 2592 32 154 := @join r2460Packed 2460 r2460Den 2592 16 16 87 67 r2460G162 r2460G163
private theorem r2460S2624N32 : Budget r2460Packed 2460 r2460Den 2624 32 186 := @join r2460Packed 2460 r2460Den 2624 16 16 86 100 r2460G164 r2460G165
private theorem r2460S2656N32 : Budget r2460Packed 2460 r2460Den 2656 32 509 := @join r2460Packed 2460 r2460Den 2656 16 16 234 275 r2460G166 r2460G167
private theorem r2460S2688N20 : Budget r2460Packed 2460 r2460Den 2688 20 4 := @join r2460Packed 2460 r2460Den 2688 16 4 4 0 r2460G168 r2460G169
private theorem r2460S2304N64 : Budget r2460Packed 2460 r2460Den 2304 64 4 := @join r2460Packed 2460 r2460Den 2304 32 32 2 2 r2460S2304N32 r2460S2336N32
private theorem r2460S2368N64 : Budget r2460Packed 2460 r2460Den 2368 64 102 := @join r2460Packed 2460 r2460Den 2368 32 32 45 57 r2460S2368N32 r2460S2400N32
private theorem r2460S2432N64 : Budget r2460Packed 2460 r2460Den 2432 64 80 := @join r2460Packed 2460 r2460Den 2432 32 32 47 33 r2460S2432N32 r2460S2464N32
private theorem r2460S2496N64 : Budget r2460Packed 2460 r2460Den 2496 64 87 := @join r2460Packed 2460 r2460Den 2496 32 32 36 51 r2460S2496N32 r2460S2528N32
private theorem r2460S2560N64 : Budget r2460Packed 2460 r2460Den 2560 64 208 := @join r2460Packed 2460 r2460Den 2560 32 32 54 154 r2460S2560N32 r2460S2592N32
private theorem r2460S2624N64 : Budget r2460Packed 2460 r2460Den 2624 64 695 := @join r2460Packed 2460 r2460Den 2624 32 32 186 509 r2460S2624N32 r2460S2656N32
private theorem r2460S2304N128 : Budget r2460Packed 2460 r2460Den 2304 128 106 := @join r2460Packed 2460 r2460Den 2304 64 64 4 102 r2460S2304N64 r2460S2368N64
private theorem r2460S2432N128 : Budget r2460Packed 2460 r2460Den 2432 128 167 := @join r2460Packed 2460 r2460Den 2432 64 64 80 87 r2460S2432N64 r2460S2496N64
private theorem r2460S2560N128 : Budget r2460Packed 2460 r2460Den 2560 128 903 := @join r2460Packed 2460 r2460Den 2560 64 64 208 695 r2460S2560N64 r2460S2624N64
private theorem r2460S2304N256 : Budget r2460Packed 2460 r2460Den 2304 256 273 := @join r2460Packed 2460 r2460Den 2304 128 128 106 167 r2460S2304N128 r2460S2432N128
private theorem r2460S2560N148 : Budget r2460Packed 2460 r2460Den 2560 148 907 := @join r2460Packed 2460 r2460Den 2560 128 20 903 4 r2460S2560N128 r2460S2688N20
private theorem r2460S2304N404 : Budget r2460Packed 2460 r2460Den 2304 404 1180 := @join r2460Packed 2460 r2460Den 2304 256 148 273 907 r2460S2304N256 r2460S2560N148
theorem r2460Part3 : Budget r2460Packed 2460 r2460Den 2304 404 1180 := r2460S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
