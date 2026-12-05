import Round2uBatch1560Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1560G144 : Budget r1560Packed 1560 r1560Den 2304 16 1 := by decide +kernel
private theorem r1560G145 : Budget r1560Packed 1560 r1560Den 2320 16 1 := by decide +kernel
private theorem r1560G146 : Budget r1560Packed 1560 r1560Den 2336 16 1 := by decide +kernel
private theorem r1560G147 : Budget r1560Packed 1560 r1560Den 2352 16 1 := by decide +kernel
private theorem r1560G148 : Budget r1560Packed 1560 r1560Den 2368 16 1 := by decide +kernel
private theorem r1560G149 : Budget r1560Packed 1560 r1560Den 2384 16 1 := by decide +kernel
private theorem r1560G150 : Budget r1560Packed 1560 r1560Den 2400 16 1 := by decide +kernel
private theorem r1560G151 : Budget r1560Packed 1560 r1560Den 2416 16 1 := by decide +kernel
private theorem r1560G152 : Budget r1560Packed 1560 r1560Den 2432 16 1 := by decide +kernel
private theorem r1560G153 : Budget r1560Packed 1560 r1560Den 2448 16 1 := by decide +kernel
private theorem r1560G154 : Budget r1560Packed 1560 r1560Den 2464 16 1 := by decide +kernel
private theorem r1560G155 : Budget r1560Packed 1560 r1560Den 2480 16 1 := by decide +kernel
private theorem r1560G156 : Budget r1560Packed 1560 r1560Den 2496 16 1 := by decide +kernel
private theorem r1560G157 : Budget r1560Packed 1560 r1560Den 2512 16 1 := by decide +kernel
private theorem r1560G158 : Budget r1560Packed 1560 r1560Den 2528 16 1 := by decide +kernel
private theorem r1560G159 : Budget r1560Packed 1560 r1560Den 2544 16 1 := by decide +kernel
private theorem r1560G160 : Budget r1560Packed 1560 r1560Den 2560 16 1 := by decide +kernel
private theorem r1560G161 : Budget r1560Packed 1560 r1560Den 2576 16 1 := by decide +kernel
private theorem r1560G162 : Budget r1560Packed 1560 r1560Den 2592 16 1 := by decide +kernel
private theorem r1560G163 : Budget r1560Packed 1560 r1560Den 2608 16 1 := by decide +kernel
private theorem r1560G164 : Budget r1560Packed 1560 r1560Den 2624 16 1 := by decide +kernel
private theorem r1560G165 : Budget r1560Packed 1560 r1560Den 2640 16 1 := by decide +kernel
private theorem r1560G166 : Budget r1560Packed 1560 r1560Den 2656 16 1 := by decide +kernel
private theorem r1560G167 : Budget r1560Packed 1560 r1560Den 2672 16 1 := by decide +kernel
private theorem r1560G168 : Budget r1560Packed 1560 r1560Den 2688 16 1 := by decide +kernel
private theorem r1560G169 : Budget r1560Packed 1560 r1560Den 2704 4 0 := by decide +kernel
private theorem r1560S2304N32 : Budget r1560Packed 1560 r1560Den 2304 32 2 := @join r1560Packed 1560 r1560Den 2304 16 16 1 1 r1560G144 r1560G145
private theorem r1560S2336N32 : Budget r1560Packed 1560 r1560Den 2336 32 2 := @join r1560Packed 1560 r1560Den 2336 16 16 1 1 r1560G146 r1560G147
private theorem r1560S2368N32 : Budget r1560Packed 1560 r1560Den 2368 32 2 := @join r1560Packed 1560 r1560Den 2368 16 16 1 1 r1560G148 r1560G149
private theorem r1560S2400N32 : Budget r1560Packed 1560 r1560Den 2400 32 2 := @join r1560Packed 1560 r1560Den 2400 16 16 1 1 r1560G150 r1560G151
private theorem r1560S2432N32 : Budget r1560Packed 1560 r1560Den 2432 32 2 := @join r1560Packed 1560 r1560Den 2432 16 16 1 1 r1560G152 r1560G153
private theorem r1560S2464N32 : Budget r1560Packed 1560 r1560Den 2464 32 2 := @join r1560Packed 1560 r1560Den 2464 16 16 1 1 r1560G154 r1560G155
private theorem r1560S2496N32 : Budget r1560Packed 1560 r1560Den 2496 32 2 := @join r1560Packed 1560 r1560Den 2496 16 16 1 1 r1560G156 r1560G157
private theorem r1560S2528N32 : Budget r1560Packed 1560 r1560Den 2528 32 2 := @join r1560Packed 1560 r1560Den 2528 16 16 1 1 r1560G158 r1560G159
private theorem r1560S2560N32 : Budget r1560Packed 1560 r1560Den 2560 32 2 := @join r1560Packed 1560 r1560Den 2560 16 16 1 1 r1560G160 r1560G161
private theorem r1560S2592N32 : Budget r1560Packed 1560 r1560Den 2592 32 2 := @join r1560Packed 1560 r1560Den 2592 16 16 1 1 r1560G162 r1560G163
private theorem r1560S2624N32 : Budget r1560Packed 1560 r1560Den 2624 32 2 := @join r1560Packed 1560 r1560Den 2624 16 16 1 1 r1560G164 r1560G165
private theorem r1560S2656N32 : Budget r1560Packed 1560 r1560Den 2656 32 2 := @join r1560Packed 1560 r1560Den 2656 16 16 1 1 r1560G166 r1560G167
private theorem r1560S2688N20 : Budget r1560Packed 1560 r1560Den 2688 20 1 := @join r1560Packed 1560 r1560Den 2688 16 4 1 0 r1560G168 r1560G169
private theorem r1560S2304N64 : Budget r1560Packed 1560 r1560Den 2304 64 4 := @join r1560Packed 1560 r1560Den 2304 32 32 2 2 r1560S2304N32 r1560S2336N32
private theorem r1560S2368N64 : Budget r1560Packed 1560 r1560Den 2368 64 4 := @join r1560Packed 1560 r1560Den 2368 32 32 2 2 r1560S2368N32 r1560S2400N32
private theorem r1560S2432N64 : Budget r1560Packed 1560 r1560Den 2432 64 4 := @join r1560Packed 1560 r1560Den 2432 32 32 2 2 r1560S2432N32 r1560S2464N32
private theorem r1560S2496N64 : Budget r1560Packed 1560 r1560Den 2496 64 4 := @join r1560Packed 1560 r1560Den 2496 32 32 2 2 r1560S2496N32 r1560S2528N32
private theorem r1560S2560N64 : Budget r1560Packed 1560 r1560Den 2560 64 4 := @join r1560Packed 1560 r1560Den 2560 32 32 2 2 r1560S2560N32 r1560S2592N32
private theorem r1560S2624N64 : Budget r1560Packed 1560 r1560Den 2624 64 4 := @join r1560Packed 1560 r1560Den 2624 32 32 2 2 r1560S2624N32 r1560S2656N32
private theorem r1560S2304N128 : Budget r1560Packed 1560 r1560Den 2304 128 8 := @join r1560Packed 1560 r1560Den 2304 64 64 4 4 r1560S2304N64 r1560S2368N64
private theorem r1560S2432N128 : Budget r1560Packed 1560 r1560Den 2432 128 8 := @join r1560Packed 1560 r1560Den 2432 64 64 4 4 r1560S2432N64 r1560S2496N64
private theorem r1560S2560N128 : Budget r1560Packed 1560 r1560Den 2560 128 8 := @join r1560Packed 1560 r1560Den 2560 64 64 4 4 r1560S2560N64 r1560S2624N64
private theorem r1560S2304N256 : Budget r1560Packed 1560 r1560Den 2304 256 16 := @join r1560Packed 1560 r1560Den 2304 128 128 8 8 r1560S2304N128 r1560S2432N128
private theorem r1560S2560N148 : Budget r1560Packed 1560 r1560Den 2560 148 9 := @join r1560Packed 1560 r1560Den 2560 128 20 8 1 r1560S2560N128 r1560S2688N20
private theorem r1560S2304N404 : Budget r1560Packed 1560 r1560Den 2304 404 25 := @join r1560Packed 1560 r1560Den 2304 256 148 16 9 r1560S2304N256 r1560S2560N148
theorem r1560Part3 : Budget r1560Packed 1560 r1560Den 2304 404 25 := r1560S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
