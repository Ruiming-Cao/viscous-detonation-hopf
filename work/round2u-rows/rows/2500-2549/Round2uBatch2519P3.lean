import Round2uBatch2519Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2519G144 : Budget r2519Packed 2519 r2519Den 2304 16 1 := by decide +kernel
private theorem r2519G145 : Budget r2519Packed 2519 r2519Den 2320 16 1 := by decide +kernel
private theorem r2519G146 : Budget r2519Packed 2519 r2519Den 2336 16 1 := by decide +kernel
private theorem r2519G147 : Budget r2519Packed 2519 r2519Den 2352 16 1 := by decide +kernel
private theorem r2519G148 : Budget r2519Packed 2519 r2519Den 2368 16 1 := by decide +kernel
private theorem r2519G149 : Budget r2519Packed 2519 r2519Den 2384 16 45 := by decide +kernel
private theorem r2519G150 : Budget r2519Packed 2519 r2519Den 2400 16 29 := by decide +kernel
private theorem r2519G151 : Budget r2519Packed 2519 r2519Den 2416 16 22 := by decide +kernel
private theorem r2519G152 : Budget r2519Packed 2519 r2519Den 2432 16 25 := by decide +kernel
private theorem r2519G153 : Budget r2519Packed 2519 r2519Den 2448 16 27 := by decide +kernel
private theorem r2519G154 : Budget r2519Packed 2519 r2519Den 2464 16 29 := by decide +kernel
private theorem r2519G155 : Budget r2519Packed 2519 r2519Den 2480 16 38 := by decide +kernel
private theorem r2519G156 : Budget r2519Packed 2519 r2519Den 2496 16 110 := by decide +kernel
private theorem r2519G157 : Budget r2519Packed 2519 r2519Den 2512 16 87 := by decide +kernel
private theorem r2519G158 : Budget r2519Packed 2519 r2519Den 2528 16 16 := by decide +kernel
private theorem r2519G159 : Budget r2519Packed 2519 r2519Den 2544 16 66 := by decide +kernel
private theorem r2519G160 : Budget r2519Packed 2519 r2519Den 2560 16 48 := by decide +kernel
private theorem r2519G161 : Budget r2519Packed 2519 r2519Den 2576 16 73 := by decide +kernel
private theorem r2519G162 : Budget r2519Packed 2519 r2519Den 2592 16 104 := by decide +kernel
private theorem r2519G163 : Budget r2519Packed 2519 r2519Den 2608 16 100 := by decide +kernel
private theorem r2519G164 : Budget r2519Packed 2519 r2519Den 2624 16 81 := by decide +kernel
private theorem r2519G165 : Budget r2519Packed 2519 r2519Den 2640 16 93 := by decide +kernel
private theorem r2519G166 : Budget r2519Packed 2519 r2519Den 2656 16 195 := by decide +kernel
private theorem r2519G167 : Budget r2519Packed 2519 r2519Den 2672 16 223 := by decide +kernel
private theorem r2519G168 : Budget r2519Packed 2519 r2519Den 2688 16 5 := by decide +kernel
private theorem r2519G169 : Budget r2519Packed 2519 r2519Den 2704 4 0 := by decide +kernel
private theorem r2519S2304N32 : Budget r2519Packed 2519 r2519Den 2304 32 2 := @join r2519Packed 2519 r2519Den 2304 16 16 1 1 r2519G144 r2519G145
private theorem r2519S2336N32 : Budget r2519Packed 2519 r2519Den 2336 32 2 := @join r2519Packed 2519 r2519Den 2336 16 16 1 1 r2519G146 r2519G147
private theorem r2519S2368N32 : Budget r2519Packed 2519 r2519Den 2368 32 46 := @join r2519Packed 2519 r2519Den 2368 16 16 1 45 r2519G148 r2519G149
private theorem r2519S2400N32 : Budget r2519Packed 2519 r2519Den 2400 32 51 := @join r2519Packed 2519 r2519Den 2400 16 16 29 22 r2519G150 r2519G151
private theorem r2519S2432N32 : Budget r2519Packed 2519 r2519Den 2432 32 52 := @join r2519Packed 2519 r2519Den 2432 16 16 25 27 r2519G152 r2519G153
private theorem r2519S2464N32 : Budget r2519Packed 2519 r2519Den 2464 32 67 := @join r2519Packed 2519 r2519Den 2464 16 16 29 38 r2519G154 r2519G155
private theorem r2519S2496N32 : Budget r2519Packed 2519 r2519Den 2496 32 197 := @join r2519Packed 2519 r2519Den 2496 16 16 110 87 r2519G156 r2519G157
private theorem r2519S2528N32 : Budget r2519Packed 2519 r2519Den 2528 32 82 := @join r2519Packed 2519 r2519Den 2528 16 16 16 66 r2519G158 r2519G159
private theorem r2519S2560N32 : Budget r2519Packed 2519 r2519Den 2560 32 121 := @join r2519Packed 2519 r2519Den 2560 16 16 48 73 r2519G160 r2519G161
private theorem r2519S2592N32 : Budget r2519Packed 2519 r2519Den 2592 32 204 := @join r2519Packed 2519 r2519Den 2592 16 16 104 100 r2519G162 r2519G163
private theorem r2519S2624N32 : Budget r2519Packed 2519 r2519Den 2624 32 174 := @join r2519Packed 2519 r2519Den 2624 16 16 81 93 r2519G164 r2519G165
private theorem r2519S2656N32 : Budget r2519Packed 2519 r2519Den 2656 32 418 := @join r2519Packed 2519 r2519Den 2656 16 16 195 223 r2519G166 r2519G167
private theorem r2519S2688N20 : Budget r2519Packed 2519 r2519Den 2688 20 5 := @join r2519Packed 2519 r2519Den 2688 16 4 5 0 r2519G168 r2519G169
private theorem r2519S2304N64 : Budget r2519Packed 2519 r2519Den 2304 64 4 := @join r2519Packed 2519 r2519Den 2304 32 32 2 2 r2519S2304N32 r2519S2336N32
private theorem r2519S2368N64 : Budget r2519Packed 2519 r2519Den 2368 64 97 := @join r2519Packed 2519 r2519Den 2368 32 32 46 51 r2519S2368N32 r2519S2400N32
private theorem r2519S2432N64 : Budget r2519Packed 2519 r2519Den 2432 64 119 := @join r2519Packed 2519 r2519Den 2432 32 32 52 67 r2519S2432N32 r2519S2464N32
private theorem r2519S2496N64 : Budget r2519Packed 2519 r2519Den 2496 64 279 := @join r2519Packed 2519 r2519Den 2496 32 32 197 82 r2519S2496N32 r2519S2528N32
private theorem r2519S2560N64 : Budget r2519Packed 2519 r2519Den 2560 64 325 := @join r2519Packed 2519 r2519Den 2560 32 32 121 204 r2519S2560N32 r2519S2592N32
private theorem r2519S2624N64 : Budget r2519Packed 2519 r2519Den 2624 64 592 := @join r2519Packed 2519 r2519Den 2624 32 32 174 418 r2519S2624N32 r2519S2656N32
private theorem r2519S2304N128 : Budget r2519Packed 2519 r2519Den 2304 128 101 := @join r2519Packed 2519 r2519Den 2304 64 64 4 97 r2519S2304N64 r2519S2368N64
private theorem r2519S2432N128 : Budget r2519Packed 2519 r2519Den 2432 128 398 := @join r2519Packed 2519 r2519Den 2432 64 64 119 279 r2519S2432N64 r2519S2496N64
private theorem r2519S2560N128 : Budget r2519Packed 2519 r2519Den 2560 128 917 := @join r2519Packed 2519 r2519Den 2560 64 64 325 592 r2519S2560N64 r2519S2624N64
private theorem r2519S2304N256 : Budget r2519Packed 2519 r2519Den 2304 256 499 := @join r2519Packed 2519 r2519Den 2304 128 128 101 398 r2519S2304N128 r2519S2432N128
private theorem r2519S2560N148 : Budget r2519Packed 2519 r2519Den 2560 148 922 := @join r2519Packed 2519 r2519Den 2560 128 20 917 5 r2519S2560N128 r2519S2688N20
private theorem r2519S2304N404 : Budget r2519Packed 2519 r2519Den 2304 404 1421 := @join r2519Packed 2519 r2519Den 2304 256 148 499 922 r2519S2304N256 r2519S2560N148
theorem r2519Part3 : Budget r2519Packed 2519 r2519Den 2304 404 1421 := r2519S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
