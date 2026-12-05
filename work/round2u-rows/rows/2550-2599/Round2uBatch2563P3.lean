import Round2uBatch2563Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2563G144 : Budget r2563Packed 2563 r2563Den 2304 16 1 := by decide +kernel
private theorem r2563G145 : Budget r2563Packed 2563 r2563Den 2320 16 1 := by decide +kernel
private theorem r2563G146 : Budget r2563Packed 2563 r2563Den 2336 16 1 := by decide +kernel
private theorem r2563G147 : Budget r2563Packed 2563 r2563Den 2352 16 1 := by decide +kernel
private theorem r2563G148 : Budget r2563Packed 2563 r2563Den 2368 16 1 := by decide +kernel
private theorem r2563G149 : Budget r2563Packed 2563 r2563Den 2384 16 8 := by decide +kernel
private theorem r2563G150 : Budget r2563Packed 2563 r2563Den 2400 16 4 := by decide +kernel
private theorem r2563G151 : Budget r2563Packed 2563 r2563Den 2416 16 4 := by decide +kernel
private theorem r2563G152 : Budget r2563Packed 2563 r2563Den 2432 16 5 := by decide +kernel
private theorem r2563G153 : Budget r2563Packed 2563 r2563Den 2448 16 4 := by decide +kernel
private theorem r2563G154 : Budget r2563Packed 2563 r2563Den 2464 16 4 := by decide +kernel
private theorem r2563G155 : Budget r2563Packed 2563 r2563Den 2480 16 6 := by decide +kernel
private theorem r2563G156 : Budget r2563Packed 2563 r2563Den 2496 16 22 := by decide +kernel
private theorem r2563G157 : Budget r2563Packed 2563 r2563Den 2512 16 23 := by decide +kernel
private theorem r2563G158 : Budget r2563Packed 2563 r2563Den 2528 16 85 := by decide +kernel
private theorem r2563G159 : Budget r2563Packed 2563 r2563Den 2544 16 181 := by decide +kernel
private theorem r2563G160 : Budget r2563Packed 2563 r2563Den 2560 16 56 := by decide +kernel
private theorem r2563G161 : Budget r2563Packed 2563 r2563Den 2576 16 8 := by decide +kernel
private theorem r2563G162 : Budget r2563Packed 2563 r2563Den 2592 16 10 := by decide +kernel
private theorem r2563G163 : Budget r2563Packed 2563 r2563Den 2608 16 16 := by decide +kernel
private theorem r2563G164 : Budget r2563Packed 2563 r2563Den 2624 16 18 := by decide +kernel
private theorem r2563G165 : Budget r2563Packed 2563 r2563Den 2640 16 23 := by decide +kernel
private theorem r2563G166 : Budget r2563Packed 2563 r2563Den 2656 16 20 := by decide +kernel
private theorem r2563G167 : Budget r2563Packed 2563 r2563Den 2672 16 26 := by decide +kernel
private theorem r2563G168 : Budget r2563Packed 2563 r2563Den 2688 16 1 := by decide +kernel
private theorem r2563G169 : Budget r2563Packed 2563 r2563Den 2704 4 0 := by decide +kernel
private theorem r2563S2304N32 : Budget r2563Packed 2563 r2563Den 2304 32 2 := @join r2563Packed 2563 r2563Den 2304 16 16 1 1 r2563G144 r2563G145
private theorem r2563S2336N32 : Budget r2563Packed 2563 r2563Den 2336 32 2 := @join r2563Packed 2563 r2563Den 2336 16 16 1 1 r2563G146 r2563G147
private theorem r2563S2368N32 : Budget r2563Packed 2563 r2563Den 2368 32 9 := @join r2563Packed 2563 r2563Den 2368 16 16 1 8 r2563G148 r2563G149
private theorem r2563S2400N32 : Budget r2563Packed 2563 r2563Den 2400 32 8 := @join r2563Packed 2563 r2563Den 2400 16 16 4 4 r2563G150 r2563G151
private theorem r2563S2432N32 : Budget r2563Packed 2563 r2563Den 2432 32 9 := @join r2563Packed 2563 r2563Den 2432 16 16 5 4 r2563G152 r2563G153
private theorem r2563S2464N32 : Budget r2563Packed 2563 r2563Den 2464 32 10 := @join r2563Packed 2563 r2563Den 2464 16 16 4 6 r2563G154 r2563G155
private theorem r2563S2496N32 : Budget r2563Packed 2563 r2563Den 2496 32 45 := @join r2563Packed 2563 r2563Den 2496 16 16 22 23 r2563G156 r2563G157
private theorem r2563S2528N32 : Budget r2563Packed 2563 r2563Den 2528 32 266 := @join r2563Packed 2563 r2563Den 2528 16 16 85 181 r2563G158 r2563G159
private theorem r2563S2560N32 : Budget r2563Packed 2563 r2563Den 2560 32 64 := @join r2563Packed 2563 r2563Den 2560 16 16 56 8 r2563G160 r2563G161
private theorem r2563S2592N32 : Budget r2563Packed 2563 r2563Den 2592 32 26 := @join r2563Packed 2563 r2563Den 2592 16 16 10 16 r2563G162 r2563G163
private theorem r2563S2624N32 : Budget r2563Packed 2563 r2563Den 2624 32 41 := @join r2563Packed 2563 r2563Den 2624 16 16 18 23 r2563G164 r2563G165
private theorem r2563S2656N32 : Budget r2563Packed 2563 r2563Den 2656 32 46 := @join r2563Packed 2563 r2563Den 2656 16 16 20 26 r2563G166 r2563G167
private theorem r2563S2688N20 : Budget r2563Packed 2563 r2563Den 2688 20 1 := @join r2563Packed 2563 r2563Den 2688 16 4 1 0 r2563G168 r2563G169
private theorem r2563S2304N64 : Budget r2563Packed 2563 r2563Den 2304 64 4 := @join r2563Packed 2563 r2563Den 2304 32 32 2 2 r2563S2304N32 r2563S2336N32
private theorem r2563S2368N64 : Budget r2563Packed 2563 r2563Den 2368 64 17 := @join r2563Packed 2563 r2563Den 2368 32 32 9 8 r2563S2368N32 r2563S2400N32
private theorem r2563S2432N64 : Budget r2563Packed 2563 r2563Den 2432 64 19 := @join r2563Packed 2563 r2563Den 2432 32 32 9 10 r2563S2432N32 r2563S2464N32
private theorem r2563S2496N64 : Budget r2563Packed 2563 r2563Den 2496 64 311 := @join r2563Packed 2563 r2563Den 2496 32 32 45 266 r2563S2496N32 r2563S2528N32
private theorem r2563S2560N64 : Budget r2563Packed 2563 r2563Den 2560 64 90 := @join r2563Packed 2563 r2563Den 2560 32 32 64 26 r2563S2560N32 r2563S2592N32
private theorem r2563S2624N64 : Budget r2563Packed 2563 r2563Den 2624 64 87 := @join r2563Packed 2563 r2563Den 2624 32 32 41 46 r2563S2624N32 r2563S2656N32
private theorem r2563S2304N128 : Budget r2563Packed 2563 r2563Den 2304 128 21 := @join r2563Packed 2563 r2563Den 2304 64 64 4 17 r2563S2304N64 r2563S2368N64
private theorem r2563S2432N128 : Budget r2563Packed 2563 r2563Den 2432 128 330 := @join r2563Packed 2563 r2563Den 2432 64 64 19 311 r2563S2432N64 r2563S2496N64
private theorem r2563S2560N128 : Budget r2563Packed 2563 r2563Den 2560 128 177 := @join r2563Packed 2563 r2563Den 2560 64 64 90 87 r2563S2560N64 r2563S2624N64
private theorem r2563S2304N256 : Budget r2563Packed 2563 r2563Den 2304 256 351 := @join r2563Packed 2563 r2563Den 2304 128 128 21 330 r2563S2304N128 r2563S2432N128
private theorem r2563S2560N148 : Budget r2563Packed 2563 r2563Den 2560 148 178 := @join r2563Packed 2563 r2563Den 2560 128 20 177 1 r2563S2560N128 r2563S2688N20
private theorem r2563S2304N404 : Budget r2563Packed 2563 r2563Den 2304 404 529 := @join r2563Packed 2563 r2563Den 2304 256 148 351 178 r2563S2304N256 r2563S2560N148
theorem r2563Part3 : Budget r2563Packed 2563 r2563Den 2304 404 529 := r2563S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
