import Round2uBatch2542Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2542G144 : Budget r2542Packed 2542 r2542Den 2304 16 1 := by decide +kernel
private theorem r2542G145 : Budget r2542Packed 2542 r2542Den 2320 16 1 := by decide +kernel
private theorem r2542G146 : Budget r2542Packed 2542 r2542Den 2336 16 1 := by decide +kernel
private theorem r2542G147 : Budget r2542Packed 2542 r2542Den 2352 16 1 := by decide +kernel
private theorem r2542G148 : Budget r2542Packed 2542 r2542Den 2368 16 3 := by decide +kernel
private theorem r2542G149 : Budget r2542Packed 2542 r2542Den 2384 16 143 := by decide +kernel
private theorem r2542G150 : Budget r2542Packed 2542 r2542Den 2400 16 167 := by decide +kernel
private theorem r2542G151 : Budget r2542Packed 2542 r2542Den 2416 16 120 := by decide +kernel
private theorem r2542G152 : Budget r2542Packed 2542 r2542Den 2432 16 143 := by decide +kernel
private theorem r2542G153 : Budget r2542Packed 2542 r2542Den 2448 16 73 := by decide +kernel
private theorem r2542G154 : Budget r2542Packed 2542 r2542Den 2464 16 84 := by decide +kernel
private theorem r2542G155 : Budget r2542Packed 2542 r2542Den 2480 16 99 := by decide +kernel
private theorem r2542G156 : Budget r2542Packed 2542 r2542Den 2496 16 76 := by decide +kernel
private theorem r2542G157 : Budget r2542Packed 2542 r2542Den 2512 16 76 := by decide +kernel
private theorem r2542G158 : Budget r2542Packed 2542 r2542Den 2528 16 107 := by decide +kernel
private theorem r2542G159 : Budget r2542Packed 2542 r2542Den 2544 16 106 := by decide +kernel
private theorem r2542G160 : Budget r2542Packed 2542 r2542Den 2560 16 189 := by decide +kernel
private theorem r2542G161 : Budget r2542Packed 2542 r2542Den 2576 16 273 := by decide +kernel
private theorem r2542G162 : Budget r2542Packed 2542 r2542Den 2592 16 392 := by decide +kernel
private theorem r2542G163 : Budget r2542Packed 2542 r2542Den 2608 16 372 := by decide +kernel
private theorem r2542G164 : Budget r2542Packed 2542 r2542Den 2624 16 508 := by decide +kernel
private theorem r2542G165 : Budget r2542Packed 2542 r2542Den 2640 16 666 := by decide +kernel
private theorem r2542G166 : Budget r2542Packed 2542 r2542Den 2656 16 1236 := by decide +kernel
private theorem r2542G167 : Budget r2542Packed 2542 r2542Den 2672 16 477 := by decide +kernel
private theorem r2542G168 : Budget r2542Packed 2542 r2542Den 2688 16 20 := by decide +kernel
private theorem r2542G169 : Budget r2542Packed 2542 r2542Den 2704 4 0 := by decide +kernel
private theorem r2542S2304N32 : Budget r2542Packed 2542 r2542Den 2304 32 2 := @join r2542Packed 2542 r2542Den 2304 16 16 1 1 r2542G144 r2542G145
private theorem r2542S2336N32 : Budget r2542Packed 2542 r2542Den 2336 32 2 := @join r2542Packed 2542 r2542Den 2336 16 16 1 1 r2542G146 r2542G147
private theorem r2542S2368N32 : Budget r2542Packed 2542 r2542Den 2368 32 146 := @join r2542Packed 2542 r2542Den 2368 16 16 3 143 r2542G148 r2542G149
private theorem r2542S2400N32 : Budget r2542Packed 2542 r2542Den 2400 32 287 := @join r2542Packed 2542 r2542Den 2400 16 16 167 120 r2542G150 r2542G151
private theorem r2542S2432N32 : Budget r2542Packed 2542 r2542Den 2432 32 216 := @join r2542Packed 2542 r2542Den 2432 16 16 143 73 r2542G152 r2542G153
private theorem r2542S2464N32 : Budget r2542Packed 2542 r2542Den 2464 32 183 := @join r2542Packed 2542 r2542Den 2464 16 16 84 99 r2542G154 r2542G155
private theorem r2542S2496N32 : Budget r2542Packed 2542 r2542Den 2496 32 152 := @join r2542Packed 2542 r2542Den 2496 16 16 76 76 r2542G156 r2542G157
private theorem r2542S2528N32 : Budget r2542Packed 2542 r2542Den 2528 32 213 := @join r2542Packed 2542 r2542Den 2528 16 16 107 106 r2542G158 r2542G159
private theorem r2542S2560N32 : Budget r2542Packed 2542 r2542Den 2560 32 462 := @join r2542Packed 2542 r2542Den 2560 16 16 189 273 r2542G160 r2542G161
private theorem r2542S2592N32 : Budget r2542Packed 2542 r2542Den 2592 32 764 := @join r2542Packed 2542 r2542Den 2592 16 16 392 372 r2542G162 r2542G163
private theorem r2542S2624N32 : Budget r2542Packed 2542 r2542Den 2624 32 1174 := @join r2542Packed 2542 r2542Den 2624 16 16 508 666 r2542G164 r2542G165
private theorem r2542S2656N32 : Budget r2542Packed 2542 r2542Den 2656 32 1713 := @join r2542Packed 2542 r2542Den 2656 16 16 1236 477 r2542G166 r2542G167
private theorem r2542S2688N20 : Budget r2542Packed 2542 r2542Den 2688 20 20 := @join r2542Packed 2542 r2542Den 2688 16 4 20 0 r2542G168 r2542G169
private theorem r2542S2304N64 : Budget r2542Packed 2542 r2542Den 2304 64 4 := @join r2542Packed 2542 r2542Den 2304 32 32 2 2 r2542S2304N32 r2542S2336N32
private theorem r2542S2368N64 : Budget r2542Packed 2542 r2542Den 2368 64 433 := @join r2542Packed 2542 r2542Den 2368 32 32 146 287 r2542S2368N32 r2542S2400N32
private theorem r2542S2432N64 : Budget r2542Packed 2542 r2542Den 2432 64 399 := @join r2542Packed 2542 r2542Den 2432 32 32 216 183 r2542S2432N32 r2542S2464N32
private theorem r2542S2496N64 : Budget r2542Packed 2542 r2542Den 2496 64 365 := @join r2542Packed 2542 r2542Den 2496 32 32 152 213 r2542S2496N32 r2542S2528N32
private theorem r2542S2560N64 : Budget r2542Packed 2542 r2542Den 2560 64 1226 := @join r2542Packed 2542 r2542Den 2560 32 32 462 764 r2542S2560N32 r2542S2592N32
private theorem r2542S2624N64 : Budget r2542Packed 2542 r2542Den 2624 64 2887 := @join r2542Packed 2542 r2542Den 2624 32 32 1174 1713 r2542S2624N32 r2542S2656N32
private theorem r2542S2304N128 : Budget r2542Packed 2542 r2542Den 2304 128 437 := @join r2542Packed 2542 r2542Den 2304 64 64 4 433 r2542S2304N64 r2542S2368N64
private theorem r2542S2432N128 : Budget r2542Packed 2542 r2542Den 2432 128 764 := @join r2542Packed 2542 r2542Den 2432 64 64 399 365 r2542S2432N64 r2542S2496N64
private theorem r2542S2560N128 : Budget r2542Packed 2542 r2542Den 2560 128 4113 := @join r2542Packed 2542 r2542Den 2560 64 64 1226 2887 r2542S2560N64 r2542S2624N64
private theorem r2542S2304N256 : Budget r2542Packed 2542 r2542Den 2304 256 1201 := @join r2542Packed 2542 r2542Den 2304 128 128 437 764 r2542S2304N128 r2542S2432N128
private theorem r2542S2560N148 : Budget r2542Packed 2542 r2542Den 2560 148 4133 := @join r2542Packed 2542 r2542Den 2560 128 20 4113 20 r2542S2560N128 r2542S2688N20
private theorem r2542S2304N404 : Budget r2542Packed 2542 r2542Den 2304 404 5334 := @join r2542Packed 2542 r2542Den 2304 256 148 1201 4133 r2542S2304N256 r2542S2560N148
theorem r2542Part3 : Budget r2542Packed 2542 r2542Den 2304 404 5334 := r2542S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
