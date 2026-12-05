import Round2uBatch2379Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2379G144 : Budget r2379Packed 2379 r2379Den 2304 16 1 := by decide +kernel
private theorem r2379G145 : Budget r2379Packed 2379 r2379Den 2320 16 1 := by decide +kernel
private theorem r2379G146 : Budget r2379Packed 2379 r2379Den 2336 16 2 := by decide +kernel
private theorem r2379G147 : Budget r2379Packed 2379 r2379Den 2352 16 15 := by decide +kernel
private theorem r2379G148 : Budget r2379Packed 2379 r2379Den 2368 16 49 := by decide +kernel
private theorem r2379G149 : Budget r2379Packed 2379 r2379Den 2384 16 12 := by decide +kernel
private theorem r2379G150 : Budget r2379Packed 2379 r2379Den 2400 16 8 := by decide +kernel
private theorem r2379G151 : Budget r2379Packed 2379 r2379Den 2416 16 6 := by decide +kernel
private theorem r2379G152 : Budget r2379Packed 2379 r2379Den 2432 16 10 := by decide +kernel
private theorem r2379G153 : Budget r2379Packed 2379 r2379Den 2448 16 7 := by decide +kernel
private theorem r2379G154 : Budget r2379Packed 2379 r2379Den 2464 16 5 := by decide +kernel
private theorem r2379G155 : Budget r2379Packed 2379 r2379Den 2480 16 5 := by decide +kernel
private theorem r2379G156 : Budget r2379Packed 2379 r2379Den 2496 16 4 := by decide +kernel
private theorem r2379G157 : Budget r2379Packed 2379 r2379Den 2512 16 7 := by decide +kernel
private theorem r2379G158 : Budget r2379Packed 2379 r2379Den 2528 16 12 := by decide +kernel
private theorem r2379G159 : Budget r2379Packed 2379 r2379Den 2544 16 7 := by decide +kernel
private theorem r2379G160 : Budget r2379Packed 2379 r2379Den 2560 16 20 := by decide +kernel
private theorem r2379G161 : Budget r2379Packed 2379 r2379Den 2576 16 16 := by decide +kernel
private theorem r2379G162 : Budget r2379Packed 2379 r2379Den 2592 16 28 := by decide +kernel
private theorem r2379G163 : Budget r2379Packed 2379 r2379Den 2608 16 23 := by decide +kernel
private theorem r2379G164 : Budget r2379Packed 2379 r2379Den 2624 16 25 := by decide +kernel
private theorem r2379G165 : Budget r2379Packed 2379 r2379Den 2640 16 50 := by decide +kernel
private theorem r2379G166 : Budget r2379Packed 2379 r2379Den 2656 16 41 := by decide +kernel
private theorem r2379G167 : Budget r2379Packed 2379 r2379Den 2672 16 74 := by decide +kernel
private theorem r2379G168 : Budget r2379Packed 2379 r2379Den 2688 16 2 := by decide +kernel
private theorem r2379G169 : Budget r2379Packed 2379 r2379Den 2704 4 0 := by decide +kernel
private theorem r2379S2304N32 : Budget r2379Packed 2379 r2379Den 2304 32 2 := @join r2379Packed 2379 r2379Den 2304 16 16 1 1 r2379G144 r2379G145
private theorem r2379S2336N32 : Budget r2379Packed 2379 r2379Den 2336 32 17 := @join r2379Packed 2379 r2379Den 2336 16 16 2 15 r2379G146 r2379G147
private theorem r2379S2368N32 : Budget r2379Packed 2379 r2379Den 2368 32 61 := @join r2379Packed 2379 r2379Den 2368 16 16 49 12 r2379G148 r2379G149
private theorem r2379S2400N32 : Budget r2379Packed 2379 r2379Den 2400 32 14 := @join r2379Packed 2379 r2379Den 2400 16 16 8 6 r2379G150 r2379G151
private theorem r2379S2432N32 : Budget r2379Packed 2379 r2379Den 2432 32 17 := @join r2379Packed 2379 r2379Den 2432 16 16 10 7 r2379G152 r2379G153
private theorem r2379S2464N32 : Budget r2379Packed 2379 r2379Den 2464 32 10 := @join r2379Packed 2379 r2379Den 2464 16 16 5 5 r2379G154 r2379G155
private theorem r2379S2496N32 : Budget r2379Packed 2379 r2379Den 2496 32 11 := @join r2379Packed 2379 r2379Den 2496 16 16 4 7 r2379G156 r2379G157
private theorem r2379S2528N32 : Budget r2379Packed 2379 r2379Den 2528 32 19 := @join r2379Packed 2379 r2379Den 2528 16 16 12 7 r2379G158 r2379G159
private theorem r2379S2560N32 : Budget r2379Packed 2379 r2379Den 2560 32 36 := @join r2379Packed 2379 r2379Den 2560 16 16 20 16 r2379G160 r2379G161
private theorem r2379S2592N32 : Budget r2379Packed 2379 r2379Den 2592 32 51 := @join r2379Packed 2379 r2379Den 2592 16 16 28 23 r2379G162 r2379G163
private theorem r2379S2624N32 : Budget r2379Packed 2379 r2379Den 2624 32 75 := @join r2379Packed 2379 r2379Den 2624 16 16 25 50 r2379G164 r2379G165
private theorem r2379S2656N32 : Budget r2379Packed 2379 r2379Den 2656 32 115 := @join r2379Packed 2379 r2379Den 2656 16 16 41 74 r2379G166 r2379G167
private theorem r2379S2688N20 : Budget r2379Packed 2379 r2379Den 2688 20 2 := @join r2379Packed 2379 r2379Den 2688 16 4 2 0 r2379G168 r2379G169
private theorem r2379S2304N64 : Budget r2379Packed 2379 r2379Den 2304 64 19 := @join r2379Packed 2379 r2379Den 2304 32 32 2 17 r2379S2304N32 r2379S2336N32
private theorem r2379S2368N64 : Budget r2379Packed 2379 r2379Den 2368 64 75 := @join r2379Packed 2379 r2379Den 2368 32 32 61 14 r2379S2368N32 r2379S2400N32
private theorem r2379S2432N64 : Budget r2379Packed 2379 r2379Den 2432 64 27 := @join r2379Packed 2379 r2379Den 2432 32 32 17 10 r2379S2432N32 r2379S2464N32
private theorem r2379S2496N64 : Budget r2379Packed 2379 r2379Den 2496 64 30 := @join r2379Packed 2379 r2379Den 2496 32 32 11 19 r2379S2496N32 r2379S2528N32
private theorem r2379S2560N64 : Budget r2379Packed 2379 r2379Den 2560 64 87 := @join r2379Packed 2379 r2379Den 2560 32 32 36 51 r2379S2560N32 r2379S2592N32
private theorem r2379S2624N64 : Budget r2379Packed 2379 r2379Den 2624 64 190 := @join r2379Packed 2379 r2379Den 2624 32 32 75 115 r2379S2624N32 r2379S2656N32
private theorem r2379S2304N128 : Budget r2379Packed 2379 r2379Den 2304 128 94 := @join r2379Packed 2379 r2379Den 2304 64 64 19 75 r2379S2304N64 r2379S2368N64
private theorem r2379S2432N128 : Budget r2379Packed 2379 r2379Den 2432 128 57 := @join r2379Packed 2379 r2379Den 2432 64 64 27 30 r2379S2432N64 r2379S2496N64
private theorem r2379S2560N128 : Budget r2379Packed 2379 r2379Den 2560 128 277 := @join r2379Packed 2379 r2379Den 2560 64 64 87 190 r2379S2560N64 r2379S2624N64
private theorem r2379S2304N256 : Budget r2379Packed 2379 r2379Den 2304 256 151 := @join r2379Packed 2379 r2379Den 2304 128 128 94 57 r2379S2304N128 r2379S2432N128
private theorem r2379S2560N148 : Budget r2379Packed 2379 r2379Den 2560 148 279 := @join r2379Packed 2379 r2379Den 2560 128 20 277 2 r2379S2560N128 r2379S2688N20
private theorem r2379S2304N404 : Budget r2379Packed 2379 r2379Den 2304 404 430 := @join r2379Packed 2379 r2379Den 2304 256 148 151 279 r2379S2304N256 r2379S2560N148
theorem r2379Part3 : Budget r2379Packed 2379 r2379Den 2304 404 430 := r2379S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
