import Round2uBatch2626Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2626G144 : Budget r2626Packed 2626 r2626Den 2304 16 1 := by decide +kernel
private theorem r2626G145 : Budget r2626Packed 2626 r2626Den 2320 16 1 := by decide +kernel
private theorem r2626G146 : Budget r2626Packed 2626 r2626Den 2336 16 1 := by decide +kernel
private theorem r2626G147 : Budget r2626Packed 2626 r2626Den 2352 16 1 := by decide +kernel
private theorem r2626G148 : Budget r2626Packed 2626 r2626Den 2368 16 2 := by decide +kernel
private theorem r2626G149 : Budget r2626Packed 2626 r2626Den 2384 16 110 := by decide +kernel
private theorem r2626G150 : Budget r2626Packed 2626 r2626Den 2400 16 80 := by decide +kernel
private theorem r2626G151 : Budget r2626Packed 2626 r2626Den 2416 16 101 := by decide +kernel
private theorem r2626G152 : Budget r2626Packed 2626 r2626Den 2432 16 55 := by decide +kernel
private theorem r2626G153 : Budget r2626Packed 2626 r2626Den 2448 16 51 := by decide +kernel
private theorem r2626G154 : Budget r2626Packed 2626 r2626Den 2464 16 33 := by decide +kernel
private theorem r2626G155 : Budget r2626Packed 2626 r2626Den 2480 16 48 := by decide +kernel
private theorem r2626G156 : Budget r2626Packed 2626 r2626Den 2496 16 85 := by decide +kernel
private theorem r2626G157 : Budget r2626Packed 2626 r2626Den 2512 16 89 := by decide +kernel
private theorem r2626G158 : Budget r2626Packed 2626 r2626Den 2528 16 121 := by decide +kernel
private theorem r2626G159 : Budget r2626Packed 2626 r2626Den 2544 16 145 := by decide +kernel
private theorem r2626G160 : Budget r2626Packed 2626 r2626Den 2560 16 88 := by decide +kernel
private theorem r2626G161 : Budget r2626Packed 2626 r2626Den 2576 16 86 := by decide +kernel
private theorem r2626G162 : Budget r2626Packed 2626 r2626Den 2592 16 261 := by decide +kernel
private theorem r2626G163 : Budget r2626Packed 2626 r2626Den 2608 16 157 := by decide +kernel
private theorem r2626G164 : Budget r2626Packed 2626 r2626Den 2624 16 177 := by decide +kernel
private theorem r2626G165 : Budget r2626Packed 2626 r2626Den 2640 16 454 := by decide +kernel
private theorem r2626G166 : Budget r2626Packed 2626 r2626Den 2656 16 417 := by decide +kernel
private theorem r2626G167 : Budget r2626Packed 2626 r2626Den 2672 16 374 := by decide +kernel
private theorem r2626G168 : Budget r2626Packed 2626 r2626Den 2688 16 10 := by decide +kernel
private theorem r2626G169 : Budget r2626Packed 2626 r2626Den 2704 4 0 := by decide +kernel
private theorem r2626S2304N32 : Budget r2626Packed 2626 r2626Den 2304 32 2 := @join r2626Packed 2626 r2626Den 2304 16 16 1 1 r2626G144 r2626G145
private theorem r2626S2336N32 : Budget r2626Packed 2626 r2626Den 2336 32 2 := @join r2626Packed 2626 r2626Den 2336 16 16 1 1 r2626G146 r2626G147
private theorem r2626S2368N32 : Budget r2626Packed 2626 r2626Den 2368 32 112 := @join r2626Packed 2626 r2626Den 2368 16 16 2 110 r2626G148 r2626G149
private theorem r2626S2400N32 : Budget r2626Packed 2626 r2626Den 2400 32 181 := @join r2626Packed 2626 r2626Den 2400 16 16 80 101 r2626G150 r2626G151
private theorem r2626S2432N32 : Budget r2626Packed 2626 r2626Den 2432 32 106 := @join r2626Packed 2626 r2626Den 2432 16 16 55 51 r2626G152 r2626G153
private theorem r2626S2464N32 : Budget r2626Packed 2626 r2626Den 2464 32 81 := @join r2626Packed 2626 r2626Den 2464 16 16 33 48 r2626G154 r2626G155
private theorem r2626S2496N32 : Budget r2626Packed 2626 r2626Den 2496 32 174 := @join r2626Packed 2626 r2626Den 2496 16 16 85 89 r2626G156 r2626G157
private theorem r2626S2528N32 : Budget r2626Packed 2626 r2626Den 2528 32 266 := @join r2626Packed 2626 r2626Den 2528 16 16 121 145 r2626G158 r2626G159
private theorem r2626S2560N32 : Budget r2626Packed 2626 r2626Den 2560 32 174 := @join r2626Packed 2626 r2626Den 2560 16 16 88 86 r2626G160 r2626G161
private theorem r2626S2592N32 : Budget r2626Packed 2626 r2626Den 2592 32 418 := @join r2626Packed 2626 r2626Den 2592 16 16 261 157 r2626G162 r2626G163
private theorem r2626S2624N32 : Budget r2626Packed 2626 r2626Den 2624 32 631 := @join r2626Packed 2626 r2626Den 2624 16 16 177 454 r2626G164 r2626G165
private theorem r2626S2656N32 : Budget r2626Packed 2626 r2626Den 2656 32 791 := @join r2626Packed 2626 r2626Den 2656 16 16 417 374 r2626G166 r2626G167
private theorem r2626S2688N20 : Budget r2626Packed 2626 r2626Den 2688 20 10 := @join r2626Packed 2626 r2626Den 2688 16 4 10 0 r2626G168 r2626G169
private theorem r2626S2304N64 : Budget r2626Packed 2626 r2626Den 2304 64 4 := @join r2626Packed 2626 r2626Den 2304 32 32 2 2 r2626S2304N32 r2626S2336N32
private theorem r2626S2368N64 : Budget r2626Packed 2626 r2626Den 2368 64 293 := @join r2626Packed 2626 r2626Den 2368 32 32 112 181 r2626S2368N32 r2626S2400N32
private theorem r2626S2432N64 : Budget r2626Packed 2626 r2626Den 2432 64 187 := @join r2626Packed 2626 r2626Den 2432 32 32 106 81 r2626S2432N32 r2626S2464N32
private theorem r2626S2496N64 : Budget r2626Packed 2626 r2626Den 2496 64 440 := @join r2626Packed 2626 r2626Den 2496 32 32 174 266 r2626S2496N32 r2626S2528N32
private theorem r2626S2560N64 : Budget r2626Packed 2626 r2626Den 2560 64 592 := @join r2626Packed 2626 r2626Den 2560 32 32 174 418 r2626S2560N32 r2626S2592N32
private theorem r2626S2624N64 : Budget r2626Packed 2626 r2626Den 2624 64 1422 := @join r2626Packed 2626 r2626Den 2624 32 32 631 791 r2626S2624N32 r2626S2656N32
private theorem r2626S2304N128 : Budget r2626Packed 2626 r2626Den 2304 128 297 := @join r2626Packed 2626 r2626Den 2304 64 64 4 293 r2626S2304N64 r2626S2368N64
private theorem r2626S2432N128 : Budget r2626Packed 2626 r2626Den 2432 128 627 := @join r2626Packed 2626 r2626Den 2432 64 64 187 440 r2626S2432N64 r2626S2496N64
private theorem r2626S2560N128 : Budget r2626Packed 2626 r2626Den 2560 128 2014 := @join r2626Packed 2626 r2626Den 2560 64 64 592 1422 r2626S2560N64 r2626S2624N64
private theorem r2626S2304N256 : Budget r2626Packed 2626 r2626Den 2304 256 924 := @join r2626Packed 2626 r2626Den 2304 128 128 297 627 r2626S2304N128 r2626S2432N128
private theorem r2626S2560N148 : Budget r2626Packed 2626 r2626Den 2560 148 2024 := @join r2626Packed 2626 r2626Den 2560 128 20 2014 10 r2626S2560N128 r2626S2688N20
private theorem r2626S2304N404 : Budget r2626Packed 2626 r2626Den 2304 404 2948 := @join r2626Packed 2626 r2626Den 2304 256 148 924 2024 r2626S2304N256 r2626S2560N148
theorem r2626Part3 : Budget r2626Packed 2626 r2626Den 2304 404 2948 := r2626S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
