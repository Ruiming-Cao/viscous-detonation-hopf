import Round2uBatch2520Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2520G144 : Budget r2520Packed 2520 r2520Den 2304 16 1 := by decide +kernel
private theorem r2520G145 : Budget r2520Packed 2520 r2520Den 2320 16 1 := by decide +kernel
private theorem r2520G146 : Budget r2520Packed 2520 r2520Den 2336 16 1 := by decide +kernel
private theorem r2520G147 : Budget r2520Packed 2520 r2520Den 2352 16 1 := by decide +kernel
private theorem r2520G148 : Budget r2520Packed 2520 r2520Den 2368 16 1 := by decide +kernel
private theorem r2520G149 : Budget r2520Packed 2520 r2520Den 2384 16 28 := by decide +kernel
private theorem r2520G150 : Budget r2520Packed 2520 r2520Den 2400 16 50 := by decide +kernel
private theorem r2520G151 : Budget r2520Packed 2520 r2520Den 2416 16 22 := by decide +kernel
private theorem r2520G152 : Budget r2520Packed 2520 r2520Den 2432 16 25 := by decide +kernel
private theorem r2520G153 : Budget r2520Packed 2520 r2520Den 2448 16 18 := by decide +kernel
private theorem r2520G154 : Budget r2520Packed 2520 r2520Den 2464 16 10 := by decide +kernel
private theorem r2520G155 : Budget r2520Packed 2520 r2520Den 2480 16 15 := by decide +kernel
private theorem r2520G156 : Budget r2520Packed 2520 r2520Den 2496 16 19 := by decide +kernel
private theorem r2520G157 : Budget r2520Packed 2520 r2520Den 2512 16 15 := by decide +kernel
private theorem r2520G158 : Budget r2520Packed 2520 r2520Den 2528 16 30 := by decide +kernel
private theorem r2520G159 : Budget r2520Packed 2520 r2520Den 2544 16 37 := by decide +kernel
private theorem r2520G160 : Budget r2520Packed 2520 r2520Den 2560 16 46 := by decide +kernel
private theorem r2520G161 : Budget r2520Packed 2520 r2520Den 2576 16 54 := by decide +kernel
private theorem r2520G162 : Budget r2520Packed 2520 r2520Den 2592 16 57 := by decide +kernel
private theorem r2520G163 : Budget r2520Packed 2520 r2520Den 2608 16 89 := by decide +kernel
private theorem r2520G164 : Budget r2520Packed 2520 r2520Den 2624 16 49 := by decide +kernel
private theorem r2520G165 : Budget r2520Packed 2520 r2520Den 2640 16 113 := by decide +kernel
private theorem r2520G166 : Budget r2520Packed 2520 r2520Den 2656 16 163 := by decide +kernel
private theorem r2520G167 : Budget r2520Packed 2520 r2520Den 2672 16 242 := by decide +kernel
private theorem r2520G168 : Budget r2520Packed 2520 r2520Den 2688 16 5 := by decide +kernel
private theorem r2520G169 : Budget r2520Packed 2520 r2520Den 2704 4 0 := by decide +kernel
private theorem r2520S2304N32 : Budget r2520Packed 2520 r2520Den 2304 32 2 := @join r2520Packed 2520 r2520Den 2304 16 16 1 1 r2520G144 r2520G145
private theorem r2520S2336N32 : Budget r2520Packed 2520 r2520Den 2336 32 2 := @join r2520Packed 2520 r2520Den 2336 16 16 1 1 r2520G146 r2520G147
private theorem r2520S2368N32 : Budget r2520Packed 2520 r2520Den 2368 32 29 := @join r2520Packed 2520 r2520Den 2368 16 16 1 28 r2520G148 r2520G149
private theorem r2520S2400N32 : Budget r2520Packed 2520 r2520Den 2400 32 72 := @join r2520Packed 2520 r2520Den 2400 16 16 50 22 r2520G150 r2520G151
private theorem r2520S2432N32 : Budget r2520Packed 2520 r2520Den 2432 32 43 := @join r2520Packed 2520 r2520Den 2432 16 16 25 18 r2520G152 r2520G153
private theorem r2520S2464N32 : Budget r2520Packed 2520 r2520Den 2464 32 25 := @join r2520Packed 2520 r2520Den 2464 16 16 10 15 r2520G154 r2520G155
private theorem r2520S2496N32 : Budget r2520Packed 2520 r2520Den 2496 32 34 := @join r2520Packed 2520 r2520Den 2496 16 16 19 15 r2520G156 r2520G157
private theorem r2520S2528N32 : Budget r2520Packed 2520 r2520Den 2528 32 67 := @join r2520Packed 2520 r2520Den 2528 16 16 30 37 r2520G158 r2520G159
private theorem r2520S2560N32 : Budget r2520Packed 2520 r2520Den 2560 32 100 := @join r2520Packed 2520 r2520Den 2560 16 16 46 54 r2520G160 r2520G161
private theorem r2520S2592N32 : Budget r2520Packed 2520 r2520Den 2592 32 146 := @join r2520Packed 2520 r2520Den 2592 16 16 57 89 r2520G162 r2520G163
private theorem r2520S2624N32 : Budget r2520Packed 2520 r2520Den 2624 32 162 := @join r2520Packed 2520 r2520Den 2624 16 16 49 113 r2520G164 r2520G165
private theorem r2520S2656N32 : Budget r2520Packed 2520 r2520Den 2656 32 405 := @join r2520Packed 2520 r2520Den 2656 16 16 163 242 r2520G166 r2520G167
private theorem r2520S2688N20 : Budget r2520Packed 2520 r2520Den 2688 20 5 := @join r2520Packed 2520 r2520Den 2688 16 4 5 0 r2520G168 r2520G169
private theorem r2520S2304N64 : Budget r2520Packed 2520 r2520Den 2304 64 4 := @join r2520Packed 2520 r2520Den 2304 32 32 2 2 r2520S2304N32 r2520S2336N32
private theorem r2520S2368N64 : Budget r2520Packed 2520 r2520Den 2368 64 101 := @join r2520Packed 2520 r2520Den 2368 32 32 29 72 r2520S2368N32 r2520S2400N32
private theorem r2520S2432N64 : Budget r2520Packed 2520 r2520Den 2432 64 68 := @join r2520Packed 2520 r2520Den 2432 32 32 43 25 r2520S2432N32 r2520S2464N32
private theorem r2520S2496N64 : Budget r2520Packed 2520 r2520Den 2496 64 101 := @join r2520Packed 2520 r2520Den 2496 32 32 34 67 r2520S2496N32 r2520S2528N32
private theorem r2520S2560N64 : Budget r2520Packed 2520 r2520Den 2560 64 246 := @join r2520Packed 2520 r2520Den 2560 32 32 100 146 r2520S2560N32 r2520S2592N32
private theorem r2520S2624N64 : Budget r2520Packed 2520 r2520Den 2624 64 567 := @join r2520Packed 2520 r2520Den 2624 32 32 162 405 r2520S2624N32 r2520S2656N32
private theorem r2520S2304N128 : Budget r2520Packed 2520 r2520Den 2304 128 105 := @join r2520Packed 2520 r2520Den 2304 64 64 4 101 r2520S2304N64 r2520S2368N64
private theorem r2520S2432N128 : Budget r2520Packed 2520 r2520Den 2432 128 169 := @join r2520Packed 2520 r2520Den 2432 64 64 68 101 r2520S2432N64 r2520S2496N64
private theorem r2520S2560N128 : Budget r2520Packed 2520 r2520Den 2560 128 813 := @join r2520Packed 2520 r2520Den 2560 64 64 246 567 r2520S2560N64 r2520S2624N64
private theorem r2520S2304N256 : Budget r2520Packed 2520 r2520Den 2304 256 274 := @join r2520Packed 2520 r2520Den 2304 128 128 105 169 r2520S2304N128 r2520S2432N128
private theorem r2520S2560N148 : Budget r2520Packed 2520 r2520Den 2560 148 818 := @join r2520Packed 2520 r2520Den 2560 128 20 813 5 r2520S2560N128 r2520S2688N20
private theorem r2520S2304N404 : Budget r2520Packed 2520 r2520Den 2304 404 1092 := @join r2520Packed 2520 r2520Den 2304 256 148 274 818 r2520S2304N256 r2520S2560N148
theorem r2520Part3 : Budget r2520Packed 2520 r2520Den 2304 404 1092 := r2520S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
