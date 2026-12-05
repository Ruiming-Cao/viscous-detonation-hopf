import Round2uBatch2466Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2466G144 : Budget r2466Packed 2466 r2466Den 2304 16 1 := by decide +kernel
private theorem r2466G145 : Budget r2466Packed 2466 r2466Den 2320 16 1 := by decide +kernel
private theorem r2466G146 : Budget r2466Packed 2466 r2466Den 2336 16 1 := by decide +kernel
private theorem r2466G147 : Budget r2466Packed 2466 r2466Den 2352 16 1 := by decide +kernel
private theorem r2466G148 : Budget r2466Packed 2466 r2466Den 2368 16 5 := by decide +kernel
private theorem r2466G149 : Budget r2466Packed 2466 r2466Den 2384 16 136 := by decide +kernel
private theorem r2466G150 : Budget r2466Packed 2466 r2466Den 2400 16 140 := by decide +kernel
private theorem r2466G151 : Budget r2466Packed 2466 r2466Den 2416 16 113 := by decide +kernel
private theorem r2466G152 : Budget r2466Packed 2466 r2466Den 2432 16 109 := by decide +kernel
private theorem r2466G153 : Budget r2466Packed 2466 r2466Den 2448 16 121 := by decide +kernel
private theorem r2466G154 : Budget r2466Packed 2466 r2466Den 2464 16 55 := by decide +kernel
private theorem r2466G155 : Budget r2466Packed 2466 r2466Den 2480 16 70 := by decide +kernel
private theorem r2466G156 : Budget r2466Packed 2466 r2466Den 2496 16 108 := by decide +kernel
private theorem r2466G157 : Budget r2466Packed 2466 r2466Den 2512 16 80 := by decide +kernel
private theorem r2466G158 : Budget r2466Packed 2466 r2466Den 2528 16 72 := by decide +kernel
private theorem r2466G159 : Budget r2466Packed 2466 r2466Den 2544 16 139 := by decide +kernel
private theorem r2466G160 : Budget r2466Packed 2466 r2466Den 2560 16 170 := by decide +kernel
private theorem r2466G161 : Budget r2466Packed 2466 r2466Den 2576 16 240 := by decide +kernel
private theorem r2466G162 : Budget r2466Packed 2466 r2466Den 2592 16 269 := by decide +kernel
private theorem r2466G163 : Budget r2466Packed 2466 r2466Den 2608 16 333 := by decide +kernel
private theorem r2466G164 : Budget r2466Packed 2466 r2466Den 2624 16 335 := by decide +kernel
private theorem r2466G165 : Budget r2466Packed 2466 r2466Den 2640 16 1109 := by decide +kernel
private theorem r2466G166 : Budget r2466Packed 2466 r2466Den 2656 16 596 := by decide +kernel
private theorem r2466G167 : Budget r2466Packed 2466 r2466Den 2672 16 955 := by decide +kernel
private theorem r2466G168 : Budget r2466Packed 2466 r2466Den 2688 16 23 := by decide +kernel
private theorem r2466G169 : Budget r2466Packed 2466 r2466Den 2704 4 0 := by decide +kernel
private theorem r2466S2304N32 : Budget r2466Packed 2466 r2466Den 2304 32 2 := @join r2466Packed 2466 r2466Den 2304 16 16 1 1 r2466G144 r2466G145
private theorem r2466S2336N32 : Budget r2466Packed 2466 r2466Den 2336 32 2 := @join r2466Packed 2466 r2466Den 2336 16 16 1 1 r2466G146 r2466G147
private theorem r2466S2368N32 : Budget r2466Packed 2466 r2466Den 2368 32 141 := @join r2466Packed 2466 r2466Den 2368 16 16 5 136 r2466G148 r2466G149
private theorem r2466S2400N32 : Budget r2466Packed 2466 r2466Den 2400 32 253 := @join r2466Packed 2466 r2466Den 2400 16 16 140 113 r2466G150 r2466G151
private theorem r2466S2432N32 : Budget r2466Packed 2466 r2466Den 2432 32 230 := @join r2466Packed 2466 r2466Den 2432 16 16 109 121 r2466G152 r2466G153
private theorem r2466S2464N32 : Budget r2466Packed 2466 r2466Den 2464 32 125 := @join r2466Packed 2466 r2466Den 2464 16 16 55 70 r2466G154 r2466G155
private theorem r2466S2496N32 : Budget r2466Packed 2466 r2466Den 2496 32 188 := @join r2466Packed 2466 r2466Den 2496 16 16 108 80 r2466G156 r2466G157
private theorem r2466S2528N32 : Budget r2466Packed 2466 r2466Den 2528 32 211 := @join r2466Packed 2466 r2466Den 2528 16 16 72 139 r2466G158 r2466G159
private theorem r2466S2560N32 : Budget r2466Packed 2466 r2466Den 2560 32 410 := @join r2466Packed 2466 r2466Den 2560 16 16 170 240 r2466G160 r2466G161
private theorem r2466S2592N32 : Budget r2466Packed 2466 r2466Den 2592 32 602 := @join r2466Packed 2466 r2466Den 2592 16 16 269 333 r2466G162 r2466G163
private theorem r2466S2624N32 : Budget r2466Packed 2466 r2466Den 2624 32 1444 := @join r2466Packed 2466 r2466Den 2624 16 16 335 1109 r2466G164 r2466G165
private theorem r2466S2656N32 : Budget r2466Packed 2466 r2466Den 2656 32 1551 := @join r2466Packed 2466 r2466Den 2656 16 16 596 955 r2466G166 r2466G167
private theorem r2466S2688N20 : Budget r2466Packed 2466 r2466Den 2688 20 23 := @join r2466Packed 2466 r2466Den 2688 16 4 23 0 r2466G168 r2466G169
private theorem r2466S2304N64 : Budget r2466Packed 2466 r2466Den 2304 64 4 := @join r2466Packed 2466 r2466Den 2304 32 32 2 2 r2466S2304N32 r2466S2336N32
private theorem r2466S2368N64 : Budget r2466Packed 2466 r2466Den 2368 64 394 := @join r2466Packed 2466 r2466Den 2368 32 32 141 253 r2466S2368N32 r2466S2400N32
private theorem r2466S2432N64 : Budget r2466Packed 2466 r2466Den 2432 64 355 := @join r2466Packed 2466 r2466Den 2432 32 32 230 125 r2466S2432N32 r2466S2464N32
private theorem r2466S2496N64 : Budget r2466Packed 2466 r2466Den 2496 64 399 := @join r2466Packed 2466 r2466Den 2496 32 32 188 211 r2466S2496N32 r2466S2528N32
private theorem r2466S2560N64 : Budget r2466Packed 2466 r2466Den 2560 64 1012 := @join r2466Packed 2466 r2466Den 2560 32 32 410 602 r2466S2560N32 r2466S2592N32
private theorem r2466S2624N64 : Budget r2466Packed 2466 r2466Den 2624 64 2995 := @join r2466Packed 2466 r2466Den 2624 32 32 1444 1551 r2466S2624N32 r2466S2656N32
private theorem r2466S2304N128 : Budget r2466Packed 2466 r2466Den 2304 128 398 := @join r2466Packed 2466 r2466Den 2304 64 64 4 394 r2466S2304N64 r2466S2368N64
private theorem r2466S2432N128 : Budget r2466Packed 2466 r2466Den 2432 128 754 := @join r2466Packed 2466 r2466Den 2432 64 64 355 399 r2466S2432N64 r2466S2496N64
private theorem r2466S2560N128 : Budget r2466Packed 2466 r2466Den 2560 128 4007 := @join r2466Packed 2466 r2466Den 2560 64 64 1012 2995 r2466S2560N64 r2466S2624N64
private theorem r2466S2304N256 : Budget r2466Packed 2466 r2466Den 2304 256 1152 := @join r2466Packed 2466 r2466Den 2304 128 128 398 754 r2466S2304N128 r2466S2432N128
private theorem r2466S2560N148 : Budget r2466Packed 2466 r2466Den 2560 148 4030 := @join r2466Packed 2466 r2466Den 2560 128 20 4007 23 r2466S2560N128 r2466S2688N20
private theorem r2466S2304N404 : Budget r2466Packed 2466 r2466Den 2304 404 5182 := @join r2466Packed 2466 r2466Den 2304 256 148 1152 4030 r2466S2304N256 r2466S2560N148
theorem r2466Part3 : Budget r2466Packed 2466 r2466Den 2304 404 5182 := r2466S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
