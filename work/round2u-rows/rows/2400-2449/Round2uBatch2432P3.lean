import Round2uBatch2432Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2432G144 : Budget r2432Packed 2432 r2432Den 2304 16 1 := by decide +kernel
private theorem r2432G145 : Budget r2432Packed 2432 r2432Den 2320 16 1 := by decide +kernel
private theorem r2432G146 : Budget r2432Packed 2432 r2432Den 2336 16 1 := by decide +kernel
private theorem r2432G147 : Budget r2432Packed 2432 r2432Den 2352 16 1 := by decide +kernel
private theorem r2432G148 : Budget r2432Packed 2432 r2432Den 2368 16 1 := by decide +kernel
private theorem r2432G149 : Budget r2432Packed 2432 r2432Den 2384 16 49 := by decide +kernel
private theorem r2432G150 : Budget r2432Packed 2432 r2432Den 2400 16 18 := by decide +kernel
private theorem r2432G151 : Budget r2432Packed 2432 r2432Den 2416 16 20 := by decide +kernel
private theorem r2432G152 : Budget r2432Packed 2432 r2432Den 2432 16 13 := by decide +kernel
private theorem r2432G153 : Budget r2432Packed 2432 r2432Den 2448 16 14 := by decide +kernel
private theorem r2432G154 : Budget r2432Packed 2432 r2432Den 2464 16 13 := by decide +kernel
private theorem r2432G155 : Budget r2432Packed 2432 r2432Den 2480 16 12 := by decide +kernel
private theorem r2432G156 : Budget r2432Packed 2432 r2432Den 2496 16 15 := by decide +kernel
private theorem r2432G157 : Budget r2432Packed 2432 r2432Den 2512 16 15 := by decide +kernel
private theorem r2432G158 : Budget r2432Packed 2432 r2432Den 2528 16 16 := by decide +kernel
private theorem r2432G159 : Budget r2432Packed 2432 r2432Den 2544 16 22 := by decide +kernel
private theorem r2432G160 : Budget r2432Packed 2432 r2432Den 2560 16 23 := by decide +kernel
private theorem r2432G161 : Budget r2432Packed 2432 r2432Den 2576 16 57 := by decide +kernel
private theorem r2432G162 : Budget r2432Packed 2432 r2432Den 2592 16 32 := by decide +kernel
private theorem r2432G163 : Budget r2432Packed 2432 r2432Den 2608 16 59 := by decide +kernel
private theorem r2432G164 : Budget r2432Packed 2432 r2432Den 2624 16 61 := by decide +kernel
private theorem r2432G165 : Budget r2432Packed 2432 r2432Den 2640 16 60 := by decide +kernel
private theorem r2432G166 : Budget r2432Packed 2432 r2432Den 2656 16 131 := by decide +kernel
private theorem r2432G167 : Budget r2432Packed 2432 r2432Den 2672 16 95 := by decide +kernel
private theorem r2432G168 : Budget r2432Packed 2432 r2432Den 2688 16 3 := by decide +kernel
private theorem r2432G169 : Budget r2432Packed 2432 r2432Den 2704 4 0 := by decide +kernel
private theorem r2432S2304N32 : Budget r2432Packed 2432 r2432Den 2304 32 2 := @join r2432Packed 2432 r2432Den 2304 16 16 1 1 r2432G144 r2432G145
private theorem r2432S2336N32 : Budget r2432Packed 2432 r2432Den 2336 32 2 := @join r2432Packed 2432 r2432Den 2336 16 16 1 1 r2432G146 r2432G147
private theorem r2432S2368N32 : Budget r2432Packed 2432 r2432Den 2368 32 50 := @join r2432Packed 2432 r2432Den 2368 16 16 1 49 r2432G148 r2432G149
private theorem r2432S2400N32 : Budget r2432Packed 2432 r2432Den 2400 32 38 := @join r2432Packed 2432 r2432Den 2400 16 16 18 20 r2432G150 r2432G151
private theorem r2432S2432N32 : Budget r2432Packed 2432 r2432Den 2432 32 27 := @join r2432Packed 2432 r2432Den 2432 16 16 13 14 r2432G152 r2432G153
private theorem r2432S2464N32 : Budget r2432Packed 2432 r2432Den 2464 32 25 := @join r2432Packed 2432 r2432Den 2464 16 16 13 12 r2432G154 r2432G155
private theorem r2432S2496N32 : Budget r2432Packed 2432 r2432Den 2496 32 30 := @join r2432Packed 2432 r2432Den 2496 16 16 15 15 r2432G156 r2432G157
private theorem r2432S2528N32 : Budget r2432Packed 2432 r2432Den 2528 32 38 := @join r2432Packed 2432 r2432Den 2528 16 16 16 22 r2432G158 r2432G159
private theorem r2432S2560N32 : Budget r2432Packed 2432 r2432Den 2560 32 80 := @join r2432Packed 2432 r2432Den 2560 16 16 23 57 r2432G160 r2432G161
private theorem r2432S2592N32 : Budget r2432Packed 2432 r2432Den 2592 32 91 := @join r2432Packed 2432 r2432Den 2592 16 16 32 59 r2432G162 r2432G163
private theorem r2432S2624N32 : Budget r2432Packed 2432 r2432Den 2624 32 121 := @join r2432Packed 2432 r2432Den 2624 16 16 61 60 r2432G164 r2432G165
private theorem r2432S2656N32 : Budget r2432Packed 2432 r2432Den 2656 32 226 := @join r2432Packed 2432 r2432Den 2656 16 16 131 95 r2432G166 r2432G167
private theorem r2432S2688N20 : Budget r2432Packed 2432 r2432Den 2688 20 3 := @join r2432Packed 2432 r2432Den 2688 16 4 3 0 r2432G168 r2432G169
private theorem r2432S2304N64 : Budget r2432Packed 2432 r2432Den 2304 64 4 := @join r2432Packed 2432 r2432Den 2304 32 32 2 2 r2432S2304N32 r2432S2336N32
private theorem r2432S2368N64 : Budget r2432Packed 2432 r2432Den 2368 64 88 := @join r2432Packed 2432 r2432Den 2368 32 32 50 38 r2432S2368N32 r2432S2400N32
private theorem r2432S2432N64 : Budget r2432Packed 2432 r2432Den 2432 64 52 := @join r2432Packed 2432 r2432Den 2432 32 32 27 25 r2432S2432N32 r2432S2464N32
private theorem r2432S2496N64 : Budget r2432Packed 2432 r2432Den 2496 64 68 := @join r2432Packed 2432 r2432Den 2496 32 32 30 38 r2432S2496N32 r2432S2528N32
private theorem r2432S2560N64 : Budget r2432Packed 2432 r2432Den 2560 64 171 := @join r2432Packed 2432 r2432Den 2560 32 32 80 91 r2432S2560N32 r2432S2592N32
private theorem r2432S2624N64 : Budget r2432Packed 2432 r2432Den 2624 64 347 := @join r2432Packed 2432 r2432Den 2624 32 32 121 226 r2432S2624N32 r2432S2656N32
private theorem r2432S2304N128 : Budget r2432Packed 2432 r2432Den 2304 128 92 := @join r2432Packed 2432 r2432Den 2304 64 64 4 88 r2432S2304N64 r2432S2368N64
private theorem r2432S2432N128 : Budget r2432Packed 2432 r2432Den 2432 128 120 := @join r2432Packed 2432 r2432Den 2432 64 64 52 68 r2432S2432N64 r2432S2496N64
private theorem r2432S2560N128 : Budget r2432Packed 2432 r2432Den 2560 128 518 := @join r2432Packed 2432 r2432Den 2560 64 64 171 347 r2432S2560N64 r2432S2624N64
private theorem r2432S2304N256 : Budget r2432Packed 2432 r2432Den 2304 256 212 := @join r2432Packed 2432 r2432Den 2304 128 128 92 120 r2432S2304N128 r2432S2432N128
private theorem r2432S2560N148 : Budget r2432Packed 2432 r2432Den 2560 148 521 := @join r2432Packed 2432 r2432Den 2560 128 20 518 3 r2432S2560N128 r2432S2688N20
private theorem r2432S2304N404 : Budget r2432Packed 2432 r2432Den 2304 404 733 := @join r2432Packed 2432 r2432Den 2304 256 148 212 521 r2432S2304N256 r2432S2560N148
theorem r2432Part3 : Budget r2432Packed 2432 r2432Den 2304 404 733 := r2432S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
