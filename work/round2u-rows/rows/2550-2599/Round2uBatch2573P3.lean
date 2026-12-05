import Round2uBatch2573Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2573G144 : Budget r2573Packed 2573 r2573Den 2304 16 1 := by decide +kernel
private theorem r2573G145 : Budget r2573Packed 2573 r2573Den 2320 16 1 := by decide +kernel
private theorem r2573G146 : Budget r2573Packed 2573 r2573Den 2336 16 1 := by decide +kernel
private theorem r2573G147 : Budget r2573Packed 2573 r2573Den 2352 16 1 := by decide +kernel
private theorem r2573G148 : Budget r2573Packed 2573 r2573Den 2368 16 2 := by decide +kernel
private theorem r2573G149 : Budget r2573Packed 2573 r2573Den 2384 16 64 := by decide +kernel
private theorem r2573G150 : Budget r2573Packed 2573 r2573Den 2400 16 54 := by decide +kernel
private theorem r2573G151 : Budget r2573Packed 2573 r2573Den 2416 16 52 := by decide +kernel
private theorem r2573G152 : Budget r2573Packed 2573 r2573Den 2432 16 75 := by decide +kernel
private theorem r2573G153 : Budget r2573Packed 2573 r2573Den 2448 16 47 := by decide +kernel
private theorem r2573G154 : Budget r2573Packed 2573 r2573Den 2464 16 30 := by decide +kernel
private theorem r2573G155 : Budget r2573Packed 2573 r2573Den 2480 16 50 := by decide +kernel
private theorem r2573G156 : Budget r2573Packed 2573 r2573Den 2496 16 56 := by decide +kernel
private theorem r2573G157 : Budget r2573Packed 2573 r2573Den 2512 16 52 := by decide +kernel
private theorem r2573G158 : Budget r2573Packed 2573 r2573Den 2528 16 104 := by decide +kernel
private theorem r2573G159 : Budget r2573Packed 2573 r2573Den 2544 16 55 := by decide +kernel
private theorem r2573G160 : Budget r2573Packed 2573 r2573Den 2560 16 88 := by decide +kernel
private theorem r2573G161 : Budget r2573Packed 2573 r2573Den 2576 16 108 := by decide +kernel
private theorem r2573G162 : Budget r2573Packed 2573 r2573Den 2592 16 72 := by decide +kernel
private theorem r2573G163 : Budget r2573Packed 2573 r2573Den 2608 16 277 := by decide +kernel
private theorem r2573G164 : Budget r2573Packed 2573 r2573Den 2624 16 158 := by decide +kernel
private theorem r2573G165 : Budget r2573Packed 2573 r2573Den 2640 16 335 := by decide +kernel
private theorem r2573G166 : Budget r2573Packed 2573 r2573Den 2656 16 324 := by decide +kernel
private theorem r2573G167 : Budget r2573Packed 2573 r2573Den 2672 16 370 := by decide +kernel
private theorem r2573G168 : Budget r2573Packed 2573 r2573Den 2688 16 10 := by decide +kernel
private theorem r2573G169 : Budget r2573Packed 2573 r2573Den 2704 4 0 := by decide +kernel
private theorem r2573S2304N32 : Budget r2573Packed 2573 r2573Den 2304 32 2 := @join r2573Packed 2573 r2573Den 2304 16 16 1 1 r2573G144 r2573G145
private theorem r2573S2336N32 : Budget r2573Packed 2573 r2573Den 2336 32 2 := @join r2573Packed 2573 r2573Den 2336 16 16 1 1 r2573G146 r2573G147
private theorem r2573S2368N32 : Budget r2573Packed 2573 r2573Den 2368 32 66 := @join r2573Packed 2573 r2573Den 2368 16 16 2 64 r2573G148 r2573G149
private theorem r2573S2400N32 : Budget r2573Packed 2573 r2573Den 2400 32 106 := @join r2573Packed 2573 r2573Den 2400 16 16 54 52 r2573G150 r2573G151
private theorem r2573S2432N32 : Budget r2573Packed 2573 r2573Den 2432 32 122 := @join r2573Packed 2573 r2573Den 2432 16 16 75 47 r2573G152 r2573G153
private theorem r2573S2464N32 : Budget r2573Packed 2573 r2573Den 2464 32 80 := @join r2573Packed 2573 r2573Den 2464 16 16 30 50 r2573G154 r2573G155
private theorem r2573S2496N32 : Budget r2573Packed 2573 r2573Den 2496 32 108 := @join r2573Packed 2573 r2573Den 2496 16 16 56 52 r2573G156 r2573G157
private theorem r2573S2528N32 : Budget r2573Packed 2573 r2573Den 2528 32 159 := @join r2573Packed 2573 r2573Den 2528 16 16 104 55 r2573G158 r2573G159
private theorem r2573S2560N32 : Budget r2573Packed 2573 r2573Den 2560 32 196 := @join r2573Packed 2573 r2573Den 2560 16 16 88 108 r2573G160 r2573G161
private theorem r2573S2592N32 : Budget r2573Packed 2573 r2573Den 2592 32 349 := @join r2573Packed 2573 r2573Den 2592 16 16 72 277 r2573G162 r2573G163
private theorem r2573S2624N32 : Budget r2573Packed 2573 r2573Den 2624 32 493 := @join r2573Packed 2573 r2573Den 2624 16 16 158 335 r2573G164 r2573G165
private theorem r2573S2656N32 : Budget r2573Packed 2573 r2573Den 2656 32 694 := @join r2573Packed 2573 r2573Den 2656 16 16 324 370 r2573G166 r2573G167
private theorem r2573S2688N20 : Budget r2573Packed 2573 r2573Den 2688 20 10 := @join r2573Packed 2573 r2573Den 2688 16 4 10 0 r2573G168 r2573G169
private theorem r2573S2304N64 : Budget r2573Packed 2573 r2573Den 2304 64 4 := @join r2573Packed 2573 r2573Den 2304 32 32 2 2 r2573S2304N32 r2573S2336N32
private theorem r2573S2368N64 : Budget r2573Packed 2573 r2573Den 2368 64 172 := @join r2573Packed 2573 r2573Den 2368 32 32 66 106 r2573S2368N32 r2573S2400N32
private theorem r2573S2432N64 : Budget r2573Packed 2573 r2573Den 2432 64 202 := @join r2573Packed 2573 r2573Den 2432 32 32 122 80 r2573S2432N32 r2573S2464N32
private theorem r2573S2496N64 : Budget r2573Packed 2573 r2573Den 2496 64 267 := @join r2573Packed 2573 r2573Den 2496 32 32 108 159 r2573S2496N32 r2573S2528N32
private theorem r2573S2560N64 : Budget r2573Packed 2573 r2573Den 2560 64 545 := @join r2573Packed 2573 r2573Den 2560 32 32 196 349 r2573S2560N32 r2573S2592N32
private theorem r2573S2624N64 : Budget r2573Packed 2573 r2573Den 2624 64 1187 := @join r2573Packed 2573 r2573Den 2624 32 32 493 694 r2573S2624N32 r2573S2656N32
private theorem r2573S2304N128 : Budget r2573Packed 2573 r2573Den 2304 128 176 := @join r2573Packed 2573 r2573Den 2304 64 64 4 172 r2573S2304N64 r2573S2368N64
private theorem r2573S2432N128 : Budget r2573Packed 2573 r2573Den 2432 128 469 := @join r2573Packed 2573 r2573Den 2432 64 64 202 267 r2573S2432N64 r2573S2496N64
private theorem r2573S2560N128 : Budget r2573Packed 2573 r2573Den 2560 128 1732 := @join r2573Packed 2573 r2573Den 2560 64 64 545 1187 r2573S2560N64 r2573S2624N64
private theorem r2573S2304N256 : Budget r2573Packed 2573 r2573Den 2304 256 645 := @join r2573Packed 2573 r2573Den 2304 128 128 176 469 r2573S2304N128 r2573S2432N128
private theorem r2573S2560N148 : Budget r2573Packed 2573 r2573Den 2560 148 1742 := @join r2573Packed 2573 r2573Den 2560 128 20 1732 10 r2573S2560N128 r2573S2688N20
private theorem r2573S2304N404 : Budget r2573Packed 2573 r2573Den 2304 404 2387 := @join r2573Packed 2573 r2573Den 2304 256 148 645 1742 r2573S2304N256 r2573S2560N148
theorem r2573Part3 : Budget r2573Packed 2573 r2573Den 2304 404 2387 := r2573S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
