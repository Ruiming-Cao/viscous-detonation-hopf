import Round2uBatch2489Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2489G144 : Budget r2489Packed 2489 r2489Den 2304 16 1 := by decide +kernel
private theorem r2489G145 : Budget r2489Packed 2489 r2489Den 2320 16 1 := by decide +kernel
private theorem r2489G146 : Budget r2489Packed 2489 r2489Den 2336 16 1 := by decide +kernel
private theorem r2489G147 : Budget r2489Packed 2489 r2489Den 2352 16 1 := by decide +kernel
private theorem r2489G148 : Budget r2489Packed 2489 r2489Den 2368 16 6 := by decide +kernel
private theorem r2489G149 : Budget r2489Packed 2489 r2489Den 2384 16 156 := by decide +kernel
private theorem r2489G150 : Budget r2489Packed 2489 r2489Den 2400 16 143 := by decide +kernel
private theorem r2489G151 : Budget r2489Packed 2489 r2489Den 2416 16 63 := by decide +kernel
private theorem r2489G152 : Budget r2489Packed 2489 r2489Den 2432 16 84 := by decide +kernel
private theorem r2489G153 : Budget r2489Packed 2489 r2489Den 2448 16 83 := by decide +kernel
private theorem r2489G154 : Budget r2489Packed 2489 r2489Den 2464 16 70 := by decide +kernel
private theorem r2489G155 : Budget r2489Packed 2489 r2489Den 2480 16 68 := by decide +kernel
private theorem r2489G156 : Budget r2489Packed 2489 r2489Den 2496 16 63 := by decide +kernel
private theorem r2489G157 : Budget r2489Packed 2489 r2489Den 2512 16 74 := by decide +kernel
private theorem r2489G158 : Budget r2489Packed 2489 r2489Den 2528 16 68 := by decide +kernel
private theorem r2489G159 : Budget r2489Packed 2489 r2489Den 2544 16 187 := by decide +kernel
private theorem r2489G160 : Budget r2489Packed 2489 r2489Den 2560 16 79 := by decide +kernel
private theorem r2489G161 : Budget r2489Packed 2489 r2489Den 2576 16 187 := by decide +kernel
private theorem r2489G162 : Budget r2489Packed 2489 r2489Den 2592 16 148 := by decide +kernel
private theorem r2489G163 : Budget r2489Packed 2489 r2489Den 2608 16 294 := by decide +kernel
private theorem r2489G164 : Budget r2489Packed 2489 r2489Den 2624 16 442 := by decide +kernel
private theorem r2489G165 : Budget r2489Packed 2489 r2489Den 2640 16 542 := by decide +kernel
private theorem r2489G166 : Budget r2489Packed 2489 r2489Den 2656 16 566 := by decide +kernel
private theorem r2489G167 : Budget r2489Packed 2489 r2489Den 2672 16 504 := by decide +kernel
private theorem r2489G168 : Budget r2489Packed 2489 r2489Den 2688 16 15 := by decide +kernel
private theorem r2489G169 : Budget r2489Packed 2489 r2489Den 2704 4 0 := by decide +kernel
private theorem r2489S2304N32 : Budget r2489Packed 2489 r2489Den 2304 32 2 := @join r2489Packed 2489 r2489Den 2304 16 16 1 1 r2489G144 r2489G145
private theorem r2489S2336N32 : Budget r2489Packed 2489 r2489Den 2336 32 2 := @join r2489Packed 2489 r2489Den 2336 16 16 1 1 r2489G146 r2489G147
private theorem r2489S2368N32 : Budget r2489Packed 2489 r2489Den 2368 32 162 := @join r2489Packed 2489 r2489Den 2368 16 16 6 156 r2489G148 r2489G149
private theorem r2489S2400N32 : Budget r2489Packed 2489 r2489Den 2400 32 206 := @join r2489Packed 2489 r2489Den 2400 16 16 143 63 r2489G150 r2489G151
private theorem r2489S2432N32 : Budget r2489Packed 2489 r2489Den 2432 32 167 := @join r2489Packed 2489 r2489Den 2432 16 16 84 83 r2489G152 r2489G153
private theorem r2489S2464N32 : Budget r2489Packed 2489 r2489Den 2464 32 138 := @join r2489Packed 2489 r2489Den 2464 16 16 70 68 r2489G154 r2489G155
private theorem r2489S2496N32 : Budget r2489Packed 2489 r2489Den 2496 32 137 := @join r2489Packed 2489 r2489Den 2496 16 16 63 74 r2489G156 r2489G157
private theorem r2489S2528N32 : Budget r2489Packed 2489 r2489Den 2528 32 255 := @join r2489Packed 2489 r2489Den 2528 16 16 68 187 r2489G158 r2489G159
private theorem r2489S2560N32 : Budget r2489Packed 2489 r2489Den 2560 32 266 := @join r2489Packed 2489 r2489Den 2560 16 16 79 187 r2489G160 r2489G161
private theorem r2489S2592N32 : Budget r2489Packed 2489 r2489Den 2592 32 442 := @join r2489Packed 2489 r2489Den 2592 16 16 148 294 r2489G162 r2489G163
private theorem r2489S2624N32 : Budget r2489Packed 2489 r2489Den 2624 32 984 := @join r2489Packed 2489 r2489Den 2624 16 16 442 542 r2489G164 r2489G165
private theorem r2489S2656N32 : Budget r2489Packed 2489 r2489Den 2656 32 1070 := @join r2489Packed 2489 r2489Den 2656 16 16 566 504 r2489G166 r2489G167
private theorem r2489S2688N20 : Budget r2489Packed 2489 r2489Den 2688 20 15 := @join r2489Packed 2489 r2489Den 2688 16 4 15 0 r2489G168 r2489G169
private theorem r2489S2304N64 : Budget r2489Packed 2489 r2489Den 2304 64 4 := @join r2489Packed 2489 r2489Den 2304 32 32 2 2 r2489S2304N32 r2489S2336N32
private theorem r2489S2368N64 : Budget r2489Packed 2489 r2489Den 2368 64 368 := @join r2489Packed 2489 r2489Den 2368 32 32 162 206 r2489S2368N32 r2489S2400N32
private theorem r2489S2432N64 : Budget r2489Packed 2489 r2489Den 2432 64 305 := @join r2489Packed 2489 r2489Den 2432 32 32 167 138 r2489S2432N32 r2489S2464N32
private theorem r2489S2496N64 : Budget r2489Packed 2489 r2489Den 2496 64 392 := @join r2489Packed 2489 r2489Den 2496 32 32 137 255 r2489S2496N32 r2489S2528N32
private theorem r2489S2560N64 : Budget r2489Packed 2489 r2489Den 2560 64 708 := @join r2489Packed 2489 r2489Den 2560 32 32 266 442 r2489S2560N32 r2489S2592N32
private theorem r2489S2624N64 : Budget r2489Packed 2489 r2489Den 2624 64 2054 := @join r2489Packed 2489 r2489Den 2624 32 32 984 1070 r2489S2624N32 r2489S2656N32
private theorem r2489S2304N128 : Budget r2489Packed 2489 r2489Den 2304 128 372 := @join r2489Packed 2489 r2489Den 2304 64 64 4 368 r2489S2304N64 r2489S2368N64
private theorem r2489S2432N128 : Budget r2489Packed 2489 r2489Den 2432 128 697 := @join r2489Packed 2489 r2489Den 2432 64 64 305 392 r2489S2432N64 r2489S2496N64
private theorem r2489S2560N128 : Budget r2489Packed 2489 r2489Den 2560 128 2762 := @join r2489Packed 2489 r2489Den 2560 64 64 708 2054 r2489S2560N64 r2489S2624N64
private theorem r2489S2304N256 : Budget r2489Packed 2489 r2489Den 2304 256 1069 := @join r2489Packed 2489 r2489Den 2304 128 128 372 697 r2489S2304N128 r2489S2432N128
private theorem r2489S2560N148 : Budget r2489Packed 2489 r2489Den 2560 148 2777 := @join r2489Packed 2489 r2489Den 2560 128 20 2762 15 r2489S2560N128 r2489S2688N20
private theorem r2489S2304N404 : Budget r2489Packed 2489 r2489Den 2304 404 3846 := @join r2489Packed 2489 r2489Den 2304 256 148 1069 2777 r2489S2304N256 r2489S2560N148
theorem r2489Part3 : Budget r2489Packed 2489 r2489Den 2304 404 3846 := r2489S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
