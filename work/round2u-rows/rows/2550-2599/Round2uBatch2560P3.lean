import Round2uBatch2560Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2560G144 : Budget r2560Packed 2560 r2560Den 2304 16 1 := by decide +kernel
private theorem r2560G145 : Budget r2560Packed 2560 r2560Den 2320 16 1 := by decide +kernel
private theorem r2560G146 : Budget r2560Packed 2560 r2560Den 2336 16 1 := by decide +kernel
private theorem r2560G147 : Budget r2560Packed 2560 r2560Den 2352 16 1 := by decide +kernel
private theorem r2560G148 : Budget r2560Packed 2560 r2560Den 2368 16 1 := by decide +kernel
private theorem r2560G149 : Budget r2560Packed 2560 r2560Den 2384 16 30 := by decide +kernel
private theorem r2560G150 : Budget r2560Packed 2560 r2560Den 2400 16 19 := by decide +kernel
private theorem r2560G151 : Budget r2560Packed 2560 r2560Den 2416 16 25 := by decide +kernel
private theorem r2560G152 : Budget r2560Packed 2560 r2560Den 2432 16 18 := by decide +kernel
private theorem r2560G153 : Budget r2560Packed 2560 r2560Den 2448 16 11 := by decide +kernel
private theorem r2560G154 : Budget r2560Packed 2560 r2560Den 2464 16 11 := by decide +kernel
private theorem r2560G155 : Budget r2560Packed 2560 r2560Den 2480 16 17 := by decide +kernel
private theorem r2560G156 : Budget r2560Packed 2560 r2560Den 2496 16 9 := by decide +kernel
private theorem r2560G157 : Budget r2560Packed 2560 r2560Den 2512 16 22 := by decide +kernel
private theorem r2560G158 : Budget r2560Packed 2560 r2560Den 2528 16 20 := by decide +kernel
private theorem r2560G159 : Budget r2560Packed 2560 r2560Den 2544 16 40 := by decide +kernel
private theorem r2560G160 : Budget r2560Packed 2560 r2560Den 2560 16 23 := by decide +kernel
private theorem r2560G161 : Budget r2560Packed 2560 r2560Den 2576 16 32 := by decide +kernel
private theorem r2560G162 : Budget r2560Packed 2560 r2560Den 2592 16 33 := by decide +kernel
private theorem r2560G163 : Budget r2560Packed 2560 r2560Den 2608 16 40 := by decide +kernel
private theorem r2560G164 : Budget r2560Packed 2560 r2560Den 2624 16 86 := by decide +kernel
private theorem r2560G165 : Budget r2560Packed 2560 r2560Den 2640 16 105 := by decide +kernel
private theorem r2560G166 : Budget r2560Packed 2560 r2560Den 2656 16 99 := by decide +kernel
private theorem r2560G167 : Budget r2560Packed 2560 r2560Den 2672 16 119 := by decide +kernel
private theorem r2560G168 : Budget r2560Packed 2560 r2560Den 2688 16 3 := by decide +kernel
private theorem r2560G169 : Budget r2560Packed 2560 r2560Den 2704 4 0 := by decide +kernel
private theorem r2560S2304N32 : Budget r2560Packed 2560 r2560Den 2304 32 2 := @join r2560Packed 2560 r2560Den 2304 16 16 1 1 r2560G144 r2560G145
private theorem r2560S2336N32 : Budget r2560Packed 2560 r2560Den 2336 32 2 := @join r2560Packed 2560 r2560Den 2336 16 16 1 1 r2560G146 r2560G147
private theorem r2560S2368N32 : Budget r2560Packed 2560 r2560Den 2368 32 31 := @join r2560Packed 2560 r2560Den 2368 16 16 1 30 r2560G148 r2560G149
private theorem r2560S2400N32 : Budget r2560Packed 2560 r2560Den 2400 32 44 := @join r2560Packed 2560 r2560Den 2400 16 16 19 25 r2560G150 r2560G151
private theorem r2560S2432N32 : Budget r2560Packed 2560 r2560Den 2432 32 29 := @join r2560Packed 2560 r2560Den 2432 16 16 18 11 r2560G152 r2560G153
private theorem r2560S2464N32 : Budget r2560Packed 2560 r2560Den 2464 32 28 := @join r2560Packed 2560 r2560Den 2464 16 16 11 17 r2560G154 r2560G155
private theorem r2560S2496N32 : Budget r2560Packed 2560 r2560Den 2496 32 31 := @join r2560Packed 2560 r2560Den 2496 16 16 9 22 r2560G156 r2560G157
private theorem r2560S2528N32 : Budget r2560Packed 2560 r2560Den 2528 32 60 := @join r2560Packed 2560 r2560Den 2528 16 16 20 40 r2560G158 r2560G159
private theorem r2560S2560N32 : Budget r2560Packed 2560 r2560Den 2560 32 55 := @join r2560Packed 2560 r2560Den 2560 16 16 23 32 r2560G160 r2560G161
private theorem r2560S2592N32 : Budget r2560Packed 2560 r2560Den 2592 32 73 := @join r2560Packed 2560 r2560Den 2592 16 16 33 40 r2560G162 r2560G163
private theorem r2560S2624N32 : Budget r2560Packed 2560 r2560Den 2624 32 191 := @join r2560Packed 2560 r2560Den 2624 16 16 86 105 r2560G164 r2560G165
private theorem r2560S2656N32 : Budget r2560Packed 2560 r2560Den 2656 32 218 := @join r2560Packed 2560 r2560Den 2656 16 16 99 119 r2560G166 r2560G167
private theorem r2560S2688N20 : Budget r2560Packed 2560 r2560Den 2688 20 3 := @join r2560Packed 2560 r2560Den 2688 16 4 3 0 r2560G168 r2560G169
private theorem r2560S2304N64 : Budget r2560Packed 2560 r2560Den 2304 64 4 := @join r2560Packed 2560 r2560Den 2304 32 32 2 2 r2560S2304N32 r2560S2336N32
private theorem r2560S2368N64 : Budget r2560Packed 2560 r2560Den 2368 64 75 := @join r2560Packed 2560 r2560Den 2368 32 32 31 44 r2560S2368N32 r2560S2400N32
private theorem r2560S2432N64 : Budget r2560Packed 2560 r2560Den 2432 64 57 := @join r2560Packed 2560 r2560Den 2432 32 32 29 28 r2560S2432N32 r2560S2464N32
private theorem r2560S2496N64 : Budget r2560Packed 2560 r2560Den 2496 64 91 := @join r2560Packed 2560 r2560Den 2496 32 32 31 60 r2560S2496N32 r2560S2528N32
private theorem r2560S2560N64 : Budget r2560Packed 2560 r2560Den 2560 64 128 := @join r2560Packed 2560 r2560Den 2560 32 32 55 73 r2560S2560N32 r2560S2592N32
private theorem r2560S2624N64 : Budget r2560Packed 2560 r2560Den 2624 64 409 := @join r2560Packed 2560 r2560Den 2624 32 32 191 218 r2560S2624N32 r2560S2656N32
private theorem r2560S2304N128 : Budget r2560Packed 2560 r2560Den 2304 128 79 := @join r2560Packed 2560 r2560Den 2304 64 64 4 75 r2560S2304N64 r2560S2368N64
private theorem r2560S2432N128 : Budget r2560Packed 2560 r2560Den 2432 128 148 := @join r2560Packed 2560 r2560Den 2432 64 64 57 91 r2560S2432N64 r2560S2496N64
private theorem r2560S2560N128 : Budget r2560Packed 2560 r2560Den 2560 128 537 := @join r2560Packed 2560 r2560Den 2560 64 64 128 409 r2560S2560N64 r2560S2624N64
private theorem r2560S2304N256 : Budget r2560Packed 2560 r2560Den 2304 256 227 := @join r2560Packed 2560 r2560Den 2304 128 128 79 148 r2560S2304N128 r2560S2432N128
private theorem r2560S2560N148 : Budget r2560Packed 2560 r2560Den 2560 148 540 := @join r2560Packed 2560 r2560Den 2560 128 20 537 3 r2560S2560N128 r2560S2688N20
private theorem r2560S2304N404 : Budget r2560Packed 2560 r2560Den 2304 404 767 := @join r2560Packed 2560 r2560Den 2304 256 148 227 540 r2560S2304N256 r2560S2560N148
theorem r2560Part3 : Budget r2560Packed 2560 r2560Den 2304 404 767 := r2560S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
