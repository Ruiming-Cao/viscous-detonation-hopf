import Round2uBatch0560Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0560G144 : Budget r0560Packed 560 r0560Den 2304 16 1 := by decide +kernel
private theorem r0560G145 : Budget r0560Packed 560 r0560Den 2320 16 1 := by decide +kernel
private theorem r0560G146 : Budget r0560Packed 560 r0560Den 2336 16 1 := by decide +kernel
private theorem r0560G147 : Budget r0560Packed 560 r0560Den 2352 16 1 := by decide +kernel
private theorem r0560G148 : Budget r0560Packed 560 r0560Den 2368 16 1 := by decide +kernel
private theorem r0560G149 : Budget r0560Packed 560 r0560Den 2384 16 1 := by decide +kernel
private theorem r0560G150 : Budget r0560Packed 560 r0560Den 2400 16 1 := by decide +kernel
private theorem r0560G151 : Budget r0560Packed 560 r0560Den 2416 16 1 := by decide +kernel
private theorem r0560G152 : Budget r0560Packed 560 r0560Den 2432 16 1 := by decide +kernel
private theorem r0560G153 : Budget r0560Packed 560 r0560Den 2448 16 1 := by decide +kernel
private theorem r0560G154 : Budget r0560Packed 560 r0560Den 2464 16 1 := by decide +kernel
private theorem r0560G155 : Budget r0560Packed 560 r0560Den 2480 16 1 := by decide +kernel
private theorem r0560G156 : Budget r0560Packed 560 r0560Den 2496 16 1 := by decide +kernel
private theorem r0560G157 : Budget r0560Packed 560 r0560Den 2512 16 1 := by decide +kernel
private theorem r0560G158 : Budget r0560Packed 560 r0560Den 2528 16 1 := by decide +kernel
private theorem r0560G159 : Budget r0560Packed 560 r0560Den 2544 16 1 := by decide +kernel
private theorem r0560G160 : Budget r0560Packed 560 r0560Den 2560 16 1 := by decide +kernel
private theorem r0560G161 : Budget r0560Packed 560 r0560Den 2576 16 1 := by decide +kernel
private theorem r0560G162 : Budget r0560Packed 560 r0560Den 2592 16 1 := by decide +kernel
private theorem r0560G163 : Budget r0560Packed 560 r0560Den 2608 16 1 := by decide +kernel
private theorem r0560G164 : Budget r0560Packed 560 r0560Den 2624 16 1 := by decide +kernel
private theorem r0560G165 : Budget r0560Packed 560 r0560Den 2640 16 1 := by decide +kernel
private theorem r0560G166 : Budget r0560Packed 560 r0560Den 2656 16 1 := by decide +kernel
private theorem r0560G167 : Budget r0560Packed 560 r0560Den 2672 16 1 := by decide +kernel
private theorem r0560G168 : Budget r0560Packed 560 r0560Den 2688 16 1 := by decide +kernel
private theorem r0560G169 : Budget r0560Packed 560 r0560Den 2704 4 0 := by decide +kernel
private theorem r0560S2304N32 : Budget r0560Packed 560 r0560Den 2304 32 2 := @join r0560Packed 560 r0560Den 2304 16 16 1 1 r0560G144 r0560G145
private theorem r0560S2336N32 : Budget r0560Packed 560 r0560Den 2336 32 2 := @join r0560Packed 560 r0560Den 2336 16 16 1 1 r0560G146 r0560G147
private theorem r0560S2368N32 : Budget r0560Packed 560 r0560Den 2368 32 2 := @join r0560Packed 560 r0560Den 2368 16 16 1 1 r0560G148 r0560G149
private theorem r0560S2400N32 : Budget r0560Packed 560 r0560Den 2400 32 2 := @join r0560Packed 560 r0560Den 2400 16 16 1 1 r0560G150 r0560G151
private theorem r0560S2432N32 : Budget r0560Packed 560 r0560Den 2432 32 2 := @join r0560Packed 560 r0560Den 2432 16 16 1 1 r0560G152 r0560G153
private theorem r0560S2464N32 : Budget r0560Packed 560 r0560Den 2464 32 2 := @join r0560Packed 560 r0560Den 2464 16 16 1 1 r0560G154 r0560G155
private theorem r0560S2496N32 : Budget r0560Packed 560 r0560Den 2496 32 2 := @join r0560Packed 560 r0560Den 2496 16 16 1 1 r0560G156 r0560G157
private theorem r0560S2528N32 : Budget r0560Packed 560 r0560Den 2528 32 2 := @join r0560Packed 560 r0560Den 2528 16 16 1 1 r0560G158 r0560G159
private theorem r0560S2560N32 : Budget r0560Packed 560 r0560Den 2560 32 2 := @join r0560Packed 560 r0560Den 2560 16 16 1 1 r0560G160 r0560G161
private theorem r0560S2592N32 : Budget r0560Packed 560 r0560Den 2592 32 2 := @join r0560Packed 560 r0560Den 2592 16 16 1 1 r0560G162 r0560G163
private theorem r0560S2624N32 : Budget r0560Packed 560 r0560Den 2624 32 2 := @join r0560Packed 560 r0560Den 2624 16 16 1 1 r0560G164 r0560G165
private theorem r0560S2656N32 : Budget r0560Packed 560 r0560Den 2656 32 2 := @join r0560Packed 560 r0560Den 2656 16 16 1 1 r0560G166 r0560G167
private theorem r0560S2688N20 : Budget r0560Packed 560 r0560Den 2688 20 1 := @join r0560Packed 560 r0560Den 2688 16 4 1 0 r0560G168 r0560G169
private theorem r0560S2304N64 : Budget r0560Packed 560 r0560Den 2304 64 4 := @join r0560Packed 560 r0560Den 2304 32 32 2 2 r0560S2304N32 r0560S2336N32
private theorem r0560S2368N64 : Budget r0560Packed 560 r0560Den 2368 64 4 := @join r0560Packed 560 r0560Den 2368 32 32 2 2 r0560S2368N32 r0560S2400N32
private theorem r0560S2432N64 : Budget r0560Packed 560 r0560Den 2432 64 4 := @join r0560Packed 560 r0560Den 2432 32 32 2 2 r0560S2432N32 r0560S2464N32
private theorem r0560S2496N64 : Budget r0560Packed 560 r0560Den 2496 64 4 := @join r0560Packed 560 r0560Den 2496 32 32 2 2 r0560S2496N32 r0560S2528N32
private theorem r0560S2560N64 : Budget r0560Packed 560 r0560Den 2560 64 4 := @join r0560Packed 560 r0560Den 2560 32 32 2 2 r0560S2560N32 r0560S2592N32
private theorem r0560S2624N64 : Budget r0560Packed 560 r0560Den 2624 64 4 := @join r0560Packed 560 r0560Den 2624 32 32 2 2 r0560S2624N32 r0560S2656N32
private theorem r0560S2304N128 : Budget r0560Packed 560 r0560Den 2304 128 8 := @join r0560Packed 560 r0560Den 2304 64 64 4 4 r0560S2304N64 r0560S2368N64
private theorem r0560S2432N128 : Budget r0560Packed 560 r0560Den 2432 128 8 := @join r0560Packed 560 r0560Den 2432 64 64 4 4 r0560S2432N64 r0560S2496N64
private theorem r0560S2560N128 : Budget r0560Packed 560 r0560Den 2560 128 8 := @join r0560Packed 560 r0560Den 2560 64 64 4 4 r0560S2560N64 r0560S2624N64
private theorem r0560S2304N256 : Budget r0560Packed 560 r0560Den 2304 256 16 := @join r0560Packed 560 r0560Den 2304 128 128 8 8 r0560S2304N128 r0560S2432N128
private theorem r0560S2560N148 : Budget r0560Packed 560 r0560Den 2560 148 9 := @join r0560Packed 560 r0560Den 2560 128 20 8 1 r0560S2560N128 r0560S2688N20
private theorem r0560S2304N404 : Budget r0560Packed 560 r0560Den 2304 404 25 := @join r0560Packed 560 r0560Den 2304 256 148 16 9 r0560S2304N256 r0560S2560N148
theorem r0560Part3 : Budget r0560Packed 560 r0560Den 2304 404 25 := r0560S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
