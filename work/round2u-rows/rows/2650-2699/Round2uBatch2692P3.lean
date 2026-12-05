import Round2uBatch2692Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2692G144 : Budget r2692Packed 2692 r2692Den 2304 16 1 := by decide +kernel
private theorem r2692G145 : Budget r2692Packed 2692 r2692Den 2320 16 1 := by decide +kernel
private theorem r2692G146 : Budget r2692Packed 2692 r2692Den 2336 16 1 := by decide +kernel
private theorem r2692G147 : Budget r2692Packed 2692 r2692Den 2352 16 1 := by decide +kernel
private theorem r2692G148 : Budget r2692Packed 2692 r2692Den 2368 16 1 := by decide +kernel
private theorem r2692G149 : Budget r2692Packed 2692 r2692Den 2384 16 10 := by decide +kernel
private theorem r2692G150 : Budget r2692Packed 2692 r2692Den 2400 16 7 := by decide +kernel
private theorem r2692G151 : Budget r2692Packed 2692 r2692Den 2416 16 6 := by decide +kernel
private theorem r2692G152 : Budget r2692Packed 2692 r2692Den 2432 16 3 := by decide +kernel
private theorem r2692G153 : Budget r2692Packed 2692 r2692Den 2448 16 5 := by decide +kernel
private theorem r2692G154 : Budget r2692Packed 2692 r2692Den 2464 16 4 := by decide +kernel
private theorem r2692G155 : Budget r2692Packed 2692 r2692Den 2480 16 4 := by decide +kernel
private theorem r2692G156 : Budget r2692Packed 2692 r2692Den 2496 16 4 := by decide +kernel
private theorem r2692G157 : Budget r2692Packed 2692 r2692Den 2512 16 8 := by decide +kernel
private theorem r2692G158 : Budget r2692Packed 2692 r2692Den 2528 16 4 := by decide +kernel
private theorem r2692G159 : Budget r2692Packed 2692 r2692Den 2544 16 6 := by decide +kernel
private theorem r2692G160 : Budget r2692Packed 2692 r2692Den 2560 16 12 := by decide +kernel
private theorem r2692G161 : Budget r2692Packed 2692 r2692Den 2576 16 8 := by decide +kernel
private theorem r2692G162 : Budget r2692Packed 2692 r2692Den 2592 16 13 := by decide +kernel
private theorem r2692G163 : Budget r2692Packed 2692 r2692Den 2608 16 23 := by decide +kernel
private theorem r2692G164 : Budget r2692Packed 2692 r2692Den 2624 16 41 := by decide +kernel
private theorem r2692G165 : Budget r2692Packed 2692 r2692Den 2640 16 22 := by decide +kernel
private theorem r2692G166 : Budget r2692Packed 2692 r2692Den 2656 16 26 := by decide +kernel
private theorem r2692G167 : Budget r2692Packed 2692 r2692Den 2672 16 43 := by decide +kernel
private theorem r2692G168 : Budget r2692Packed 2692 r2692Den 2688 16 2 := by decide +kernel
private theorem r2692G169 : Budget r2692Packed 2692 r2692Den 2704 4 0 := by decide +kernel
private theorem r2692S2304N32 : Budget r2692Packed 2692 r2692Den 2304 32 2 := @join r2692Packed 2692 r2692Den 2304 16 16 1 1 r2692G144 r2692G145
private theorem r2692S2336N32 : Budget r2692Packed 2692 r2692Den 2336 32 2 := @join r2692Packed 2692 r2692Den 2336 16 16 1 1 r2692G146 r2692G147
private theorem r2692S2368N32 : Budget r2692Packed 2692 r2692Den 2368 32 11 := @join r2692Packed 2692 r2692Den 2368 16 16 1 10 r2692G148 r2692G149
private theorem r2692S2400N32 : Budget r2692Packed 2692 r2692Den 2400 32 13 := @join r2692Packed 2692 r2692Den 2400 16 16 7 6 r2692G150 r2692G151
private theorem r2692S2432N32 : Budget r2692Packed 2692 r2692Den 2432 32 8 := @join r2692Packed 2692 r2692Den 2432 16 16 3 5 r2692G152 r2692G153
private theorem r2692S2464N32 : Budget r2692Packed 2692 r2692Den 2464 32 8 := @join r2692Packed 2692 r2692Den 2464 16 16 4 4 r2692G154 r2692G155
private theorem r2692S2496N32 : Budget r2692Packed 2692 r2692Den 2496 32 12 := @join r2692Packed 2692 r2692Den 2496 16 16 4 8 r2692G156 r2692G157
private theorem r2692S2528N32 : Budget r2692Packed 2692 r2692Den 2528 32 10 := @join r2692Packed 2692 r2692Den 2528 16 16 4 6 r2692G158 r2692G159
private theorem r2692S2560N32 : Budget r2692Packed 2692 r2692Den 2560 32 20 := @join r2692Packed 2692 r2692Den 2560 16 16 12 8 r2692G160 r2692G161
private theorem r2692S2592N32 : Budget r2692Packed 2692 r2692Den 2592 32 36 := @join r2692Packed 2692 r2692Den 2592 16 16 13 23 r2692G162 r2692G163
private theorem r2692S2624N32 : Budget r2692Packed 2692 r2692Den 2624 32 63 := @join r2692Packed 2692 r2692Den 2624 16 16 41 22 r2692G164 r2692G165
private theorem r2692S2656N32 : Budget r2692Packed 2692 r2692Den 2656 32 69 := @join r2692Packed 2692 r2692Den 2656 16 16 26 43 r2692G166 r2692G167
private theorem r2692S2688N20 : Budget r2692Packed 2692 r2692Den 2688 20 2 := @join r2692Packed 2692 r2692Den 2688 16 4 2 0 r2692G168 r2692G169
private theorem r2692S2304N64 : Budget r2692Packed 2692 r2692Den 2304 64 4 := @join r2692Packed 2692 r2692Den 2304 32 32 2 2 r2692S2304N32 r2692S2336N32
private theorem r2692S2368N64 : Budget r2692Packed 2692 r2692Den 2368 64 24 := @join r2692Packed 2692 r2692Den 2368 32 32 11 13 r2692S2368N32 r2692S2400N32
private theorem r2692S2432N64 : Budget r2692Packed 2692 r2692Den 2432 64 16 := @join r2692Packed 2692 r2692Den 2432 32 32 8 8 r2692S2432N32 r2692S2464N32
private theorem r2692S2496N64 : Budget r2692Packed 2692 r2692Den 2496 64 22 := @join r2692Packed 2692 r2692Den 2496 32 32 12 10 r2692S2496N32 r2692S2528N32
private theorem r2692S2560N64 : Budget r2692Packed 2692 r2692Den 2560 64 56 := @join r2692Packed 2692 r2692Den 2560 32 32 20 36 r2692S2560N32 r2692S2592N32
private theorem r2692S2624N64 : Budget r2692Packed 2692 r2692Den 2624 64 132 := @join r2692Packed 2692 r2692Den 2624 32 32 63 69 r2692S2624N32 r2692S2656N32
private theorem r2692S2304N128 : Budget r2692Packed 2692 r2692Den 2304 128 28 := @join r2692Packed 2692 r2692Den 2304 64 64 4 24 r2692S2304N64 r2692S2368N64
private theorem r2692S2432N128 : Budget r2692Packed 2692 r2692Den 2432 128 38 := @join r2692Packed 2692 r2692Den 2432 64 64 16 22 r2692S2432N64 r2692S2496N64
private theorem r2692S2560N128 : Budget r2692Packed 2692 r2692Den 2560 128 188 := @join r2692Packed 2692 r2692Den 2560 64 64 56 132 r2692S2560N64 r2692S2624N64
private theorem r2692S2304N256 : Budget r2692Packed 2692 r2692Den 2304 256 66 := @join r2692Packed 2692 r2692Den 2304 128 128 28 38 r2692S2304N128 r2692S2432N128
private theorem r2692S2560N148 : Budget r2692Packed 2692 r2692Den 2560 148 190 := @join r2692Packed 2692 r2692Den 2560 128 20 188 2 r2692S2560N128 r2692S2688N20
private theorem r2692S2304N404 : Budget r2692Packed 2692 r2692Den 2304 404 256 := @join r2692Packed 2692 r2692Den 2304 256 148 66 190 r2692S2304N256 r2692S2560N148
theorem r2692Part3 : Budget r2692Packed 2692 r2692Den 2304 404 256 := r2692S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
