import Round2uBatch2666Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2666G144 : Budget r2666Packed 2666 r2666Den 2304 16 1 := by decide +kernel
private theorem r2666G145 : Budget r2666Packed 2666 r2666Den 2320 16 1 := by decide +kernel
private theorem r2666G146 : Budget r2666Packed 2666 r2666Den 2336 16 1 := by decide +kernel
private theorem r2666G147 : Budget r2666Packed 2666 r2666Den 2352 16 1 := by decide +kernel
private theorem r2666G148 : Budget r2666Packed 2666 r2666Den 2368 16 2 := by decide +kernel
private theorem r2666G149 : Budget r2666Packed 2666 r2666Den 2384 16 154 := by decide +kernel
private theorem r2666G150 : Budget r2666Packed 2666 r2666Den 2400 16 48 := by decide +kernel
private theorem r2666G151 : Budget r2666Packed 2666 r2666Den 2416 16 66 := by decide +kernel
private theorem r2666G152 : Budget r2666Packed 2666 r2666Den 2432 16 37 := by decide +kernel
private theorem r2666G153 : Budget r2666Packed 2666 r2666Den 2448 16 53 := by decide +kernel
private theorem r2666G154 : Budget r2666Packed 2666 r2666Den 2464 16 57 := by decide +kernel
private theorem r2666G155 : Budget r2666Packed 2666 r2666Den 2480 16 32 := by decide +kernel
private theorem r2666G156 : Budget r2666Packed 2666 r2666Den 2496 16 71 := by decide +kernel
private theorem r2666G157 : Budget r2666Packed 2666 r2666Den 2512 16 82 := by decide +kernel
private theorem r2666G158 : Budget r2666Packed 2666 r2666Den 2528 16 100 := by decide +kernel
private theorem r2666G159 : Budget r2666Packed 2666 r2666Den 2544 16 117 := by decide +kernel
private theorem r2666G160 : Budget r2666Packed 2666 r2666Den 2560 16 152 := by decide +kernel
private theorem r2666G161 : Budget r2666Packed 2666 r2666Den 2576 16 148 := by decide +kernel
private theorem r2666G162 : Budget r2666Packed 2666 r2666Den 2592 16 161 := by decide +kernel
private theorem r2666G163 : Budget r2666Packed 2666 r2666Den 2608 16 103 := by decide +kernel
private theorem r2666G164 : Budget r2666Packed 2666 r2666Den 2624 16 261 := by decide +kernel
private theorem r2666G165 : Budget r2666Packed 2666 r2666Den 2640 16 213 := by decide +kernel
private theorem r2666G166 : Budget r2666Packed 2666 r2666Den 2656 16 307 := by decide +kernel
private theorem r2666G167 : Budget r2666Packed 2666 r2666Den 2672 16 286 := by decide +kernel
private theorem r2666G168 : Budget r2666Packed 2666 r2666Den 2688 16 8 := by decide +kernel
private theorem r2666G169 : Budget r2666Packed 2666 r2666Den 2704 4 0 := by decide +kernel
private theorem r2666S2304N32 : Budget r2666Packed 2666 r2666Den 2304 32 2 := @join r2666Packed 2666 r2666Den 2304 16 16 1 1 r2666G144 r2666G145
private theorem r2666S2336N32 : Budget r2666Packed 2666 r2666Den 2336 32 2 := @join r2666Packed 2666 r2666Den 2336 16 16 1 1 r2666G146 r2666G147
private theorem r2666S2368N32 : Budget r2666Packed 2666 r2666Den 2368 32 156 := @join r2666Packed 2666 r2666Den 2368 16 16 2 154 r2666G148 r2666G149
private theorem r2666S2400N32 : Budget r2666Packed 2666 r2666Den 2400 32 114 := @join r2666Packed 2666 r2666Den 2400 16 16 48 66 r2666G150 r2666G151
private theorem r2666S2432N32 : Budget r2666Packed 2666 r2666Den 2432 32 90 := @join r2666Packed 2666 r2666Den 2432 16 16 37 53 r2666G152 r2666G153
private theorem r2666S2464N32 : Budget r2666Packed 2666 r2666Den 2464 32 89 := @join r2666Packed 2666 r2666Den 2464 16 16 57 32 r2666G154 r2666G155
private theorem r2666S2496N32 : Budget r2666Packed 2666 r2666Den 2496 32 153 := @join r2666Packed 2666 r2666Den 2496 16 16 71 82 r2666G156 r2666G157
private theorem r2666S2528N32 : Budget r2666Packed 2666 r2666Den 2528 32 217 := @join r2666Packed 2666 r2666Den 2528 16 16 100 117 r2666G158 r2666G159
private theorem r2666S2560N32 : Budget r2666Packed 2666 r2666Den 2560 32 300 := @join r2666Packed 2666 r2666Den 2560 16 16 152 148 r2666G160 r2666G161
private theorem r2666S2592N32 : Budget r2666Packed 2666 r2666Den 2592 32 264 := @join r2666Packed 2666 r2666Den 2592 16 16 161 103 r2666G162 r2666G163
private theorem r2666S2624N32 : Budget r2666Packed 2666 r2666Den 2624 32 474 := @join r2666Packed 2666 r2666Den 2624 16 16 261 213 r2666G164 r2666G165
private theorem r2666S2656N32 : Budget r2666Packed 2666 r2666Den 2656 32 593 := @join r2666Packed 2666 r2666Den 2656 16 16 307 286 r2666G166 r2666G167
private theorem r2666S2688N20 : Budget r2666Packed 2666 r2666Den 2688 20 8 := @join r2666Packed 2666 r2666Den 2688 16 4 8 0 r2666G168 r2666G169
private theorem r2666S2304N64 : Budget r2666Packed 2666 r2666Den 2304 64 4 := @join r2666Packed 2666 r2666Den 2304 32 32 2 2 r2666S2304N32 r2666S2336N32
private theorem r2666S2368N64 : Budget r2666Packed 2666 r2666Den 2368 64 270 := @join r2666Packed 2666 r2666Den 2368 32 32 156 114 r2666S2368N32 r2666S2400N32
private theorem r2666S2432N64 : Budget r2666Packed 2666 r2666Den 2432 64 179 := @join r2666Packed 2666 r2666Den 2432 32 32 90 89 r2666S2432N32 r2666S2464N32
private theorem r2666S2496N64 : Budget r2666Packed 2666 r2666Den 2496 64 370 := @join r2666Packed 2666 r2666Den 2496 32 32 153 217 r2666S2496N32 r2666S2528N32
private theorem r2666S2560N64 : Budget r2666Packed 2666 r2666Den 2560 64 564 := @join r2666Packed 2666 r2666Den 2560 32 32 300 264 r2666S2560N32 r2666S2592N32
private theorem r2666S2624N64 : Budget r2666Packed 2666 r2666Den 2624 64 1067 := @join r2666Packed 2666 r2666Den 2624 32 32 474 593 r2666S2624N32 r2666S2656N32
private theorem r2666S2304N128 : Budget r2666Packed 2666 r2666Den 2304 128 274 := @join r2666Packed 2666 r2666Den 2304 64 64 4 270 r2666S2304N64 r2666S2368N64
private theorem r2666S2432N128 : Budget r2666Packed 2666 r2666Den 2432 128 549 := @join r2666Packed 2666 r2666Den 2432 64 64 179 370 r2666S2432N64 r2666S2496N64
private theorem r2666S2560N128 : Budget r2666Packed 2666 r2666Den 2560 128 1631 := @join r2666Packed 2666 r2666Den 2560 64 64 564 1067 r2666S2560N64 r2666S2624N64
private theorem r2666S2304N256 : Budget r2666Packed 2666 r2666Den 2304 256 823 := @join r2666Packed 2666 r2666Den 2304 128 128 274 549 r2666S2304N128 r2666S2432N128
private theorem r2666S2560N148 : Budget r2666Packed 2666 r2666Den 2560 148 1639 := @join r2666Packed 2666 r2666Den 2560 128 20 1631 8 r2666S2560N128 r2666S2688N20
private theorem r2666S2304N404 : Budget r2666Packed 2666 r2666Den 2304 404 2462 := @join r2666Packed 2666 r2666Den 2304 256 148 823 1639 r2666S2304N256 r2666S2560N148
theorem r2666Part3 : Budget r2666Packed 2666 r2666Den 2304 404 2462 := r2666S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
