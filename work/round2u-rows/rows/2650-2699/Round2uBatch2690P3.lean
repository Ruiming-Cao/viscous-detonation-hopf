import Round2uBatch2690Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2690G144 : Budget r2690Packed 2690 r2690Den 2304 16 1 := by decide +kernel
private theorem r2690G145 : Budget r2690Packed 2690 r2690Den 2320 16 1 := by decide +kernel
private theorem r2690G146 : Budget r2690Packed 2690 r2690Den 2336 16 1 := by decide +kernel
private theorem r2690G147 : Budget r2690Packed 2690 r2690Den 2352 16 1 := by decide +kernel
private theorem r2690G148 : Budget r2690Packed 2690 r2690Den 2368 16 2 := by decide +kernel
private theorem r2690G149 : Budget r2690Packed 2690 r2690Den 2384 16 74 := by decide +kernel
private theorem r2690G150 : Budget r2690Packed 2690 r2690Den 2400 16 47 := by decide +kernel
private theorem r2690G151 : Budget r2690Packed 2690 r2690Den 2416 16 42 := by decide +kernel
private theorem r2690G152 : Budget r2690Packed 2690 r2690Den 2432 16 48 := by decide +kernel
private theorem r2690G153 : Budget r2690Packed 2690 r2690Den 2448 16 26 := by decide +kernel
private theorem r2690G154 : Budget r2690Packed 2690 r2690Den 2464 16 36 := by decide +kernel
private theorem r2690G155 : Budget r2690Packed 2690 r2690Den 2480 16 38 := by decide +kernel
private theorem r2690G156 : Budget r2690Packed 2690 r2690Den 2496 16 29 := by decide +kernel
private theorem r2690G157 : Budget r2690Packed 2690 r2690Den 2512 16 49 := by decide +kernel
private theorem r2690G158 : Budget r2690Packed 2690 r2690Den 2528 16 42 := by decide +kernel
private theorem r2690G159 : Budget r2690Packed 2690 r2690Den 2544 16 108 := by decide +kernel
private theorem r2690G160 : Budget r2690Packed 2690 r2690Den 2560 16 101 := by decide +kernel
private theorem r2690G161 : Budget r2690Packed 2690 r2690Den 2576 16 109 := by decide +kernel
private theorem r2690G162 : Budget r2690Packed 2690 r2690Den 2592 16 90 := by decide +kernel
private theorem r2690G163 : Budget r2690Packed 2690 r2690Den 2608 16 189 := by decide +kernel
private theorem r2690G164 : Budget r2690Packed 2690 r2690Den 2624 16 318 := by decide +kernel
private theorem r2690G165 : Budget r2690Packed 2690 r2690Den 2640 16 240 := by decide +kernel
private theorem r2690G166 : Budget r2690Packed 2690 r2690Den 2656 16 291 := by decide +kernel
private theorem r2690G167 : Budget r2690Packed 2690 r2690Den 2672 16 251 := by decide +kernel
private theorem r2690G168 : Budget r2690Packed 2690 r2690Den 2688 16 6 := by decide +kernel
private theorem r2690G169 : Budget r2690Packed 2690 r2690Den 2704 4 0 := by decide +kernel
private theorem r2690S2304N32 : Budget r2690Packed 2690 r2690Den 2304 32 2 := @join r2690Packed 2690 r2690Den 2304 16 16 1 1 r2690G144 r2690G145
private theorem r2690S2336N32 : Budget r2690Packed 2690 r2690Den 2336 32 2 := @join r2690Packed 2690 r2690Den 2336 16 16 1 1 r2690G146 r2690G147
private theorem r2690S2368N32 : Budget r2690Packed 2690 r2690Den 2368 32 76 := @join r2690Packed 2690 r2690Den 2368 16 16 2 74 r2690G148 r2690G149
private theorem r2690S2400N32 : Budget r2690Packed 2690 r2690Den 2400 32 89 := @join r2690Packed 2690 r2690Den 2400 16 16 47 42 r2690G150 r2690G151
private theorem r2690S2432N32 : Budget r2690Packed 2690 r2690Den 2432 32 74 := @join r2690Packed 2690 r2690Den 2432 16 16 48 26 r2690G152 r2690G153
private theorem r2690S2464N32 : Budget r2690Packed 2690 r2690Den 2464 32 74 := @join r2690Packed 2690 r2690Den 2464 16 16 36 38 r2690G154 r2690G155
private theorem r2690S2496N32 : Budget r2690Packed 2690 r2690Den 2496 32 78 := @join r2690Packed 2690 r2690Den 2496 16 16 29 49 r2690G156 r2690G157
private theorem r2690S2528N32 : Budget r2690Packed 2690 r2690Den 2528 32 150 := @join r2690Packed 2690 r2690Den 2528 16 16 42 108 r2690G158 r2690G159
private theorem r2690S2560N32 : Budget r2690Packed 2690 r2690Den 2560 32 210 := @join r2690Packed 2690 r2690Den 2560 16 16 101 109 r2690G160 r2690G161
private theorem r2690S2592N32 : Budget r2690Packed 2690 r2690Den 2592 32 279 := @join r2690Packed 2690 r2690Den 2592 16 16 90 189 r2690G162 r2690G163
private theorem r2690S2624N32 : Budget r2690Packed 2690 r2690Den 2624 32 558 := @join r2690Packed 2690 r2690Den 2624 16 16 318 240 r2690G164 r2690G165
private theorem r2690S2656N32 : Budget r2690Packed 2690 r2690Den 2656 32 542 := @join r2690Packed 2690 r2690Den 2656 16 16 291 251 r2690G166 r2690G167
private theorem r2690S2688N20 : Budget r2690Packed 2690 r2690Den 2688 20 6 := @join r2690Packed 2690 r2690Den 2688 16 4 6 0 r2690G168 r2690G169
private theorem r2690S2304N64 : Budget r2690Packed 2690 r2690Den 2304 64 4 := @join r2690Packed 2690 r2690Den 2304 32 32 2 2 r2690S2304N32 r2690S2336N32
private theorem r2690S2368N64 : Budget r2690Packed 2690 r2690Den 2368 64 165 := @join r2690Packed 2690 r2690Den 2368 32 32 76 89 r2690S2368N32 r2690S2400N32
private theorem r2690S2432N64 : Budget r2690Packed 2690 r2690Den 2432 64 148 := @join r2690Packed 2690 r2690Den 2432 32 32 74 74 r2690S2432N32 r2690S2464N32
private theorem r2690S2496N64 : Budget r2690Packed 2690 r2690Den 2496 64 228 := @join r2690Packed 2690 r2690Den 2496 32 32 78 150 r2690S2496N32 r2690S2528N32
private theorem r2690S2560N64 : Budget r2690Packed 2690 r2690Den 2560 64 489 := @join r2690Packed 2690 r2690Den 2560 32 32 210 279 r2690S2560N32 r2690S2592N32
private theorem r2690S2624N64 : Budget r2690Packed 2690 r2690Den 2624 64 1100 := @join r2690Packed 2690 r2690Den 2624 32 32 558 542 r2690S2624N32 r2690S2656N32
private theorem r2690S2304N128 : Budget r2690Packed 2690 r2690Den 2304 128 169 := @join r2690Packed 2690 r2690Den 2304 64 64 4 165 r2690S2304N64 r2690S2368N64
private theorem r2690S2432N128 : Budget r2690Packed 2690 r2690Den 2432 128 376 := @join r2690Packed 2690 r2690Den 2432 64 64 148 228 r2690S2432N64 r2690S2496N64
private theorem r2690S2560N128 : Budget r2690Packed 2690 r2690Den 2560 128 1589 := @join r2690Packed 2690 r2690Den 2560 64 64 489 1100 r2690S2560N64 r2690S2624N64
private theorem r2690S2304N256 : Budget r2690Packed 2690 r2690Den 2304 256 545 := @join r2690Packed 2690 r2690Den 2304 128 128 169 376 r2690S2304N128 r2690S2432N128
private theorem r2690S2560N148 : Budget r2690Packed 2690 r2690Den 2560 148 1595 := @join r2690Packed 2690 r2690Den 2560 128 20 1589 6 r2690S2560N128 r2690S2688N20
private theorem r2690S2304N404 : Budget r2690Packed 2690 r2690Den 2304 404 2140 := @join r2690Packed 2690 r2690Den 2304 256 148 545 1595 r2690S2304N256 r2690S2560N148
theorem r2690Part3 : Budget r2690Packed 2690 r2690Den 2304 404 2140 := r2690S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
