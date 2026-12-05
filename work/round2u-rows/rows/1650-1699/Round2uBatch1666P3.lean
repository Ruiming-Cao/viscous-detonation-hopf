import Round2uBatch1666Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1666G144 : Budget r1666Packed 1666 r1666Den 2304 16 2 := by decide +kernel
private theorem r1666G145 : Budget r1666Packed 1666 r1666Den 2320 16 1 := by decide +kernel
private theorem r1666G146 : Budget r1666Packed 1666 r1666Den 2336 16 1 := by decide +kernel
private theorem r1666G147 : Budget r1666Packed 1666 r1666Den 2352 16 1 := by decide +kernel
private theorem r1666G148 : Budget r1666Packed 1666 r1666Den 2368 16 1 := by decide +kernel
private theorem r1666G149 : Budget r1666Packed 1666 r1666Den 2384 16 1 := by decide +kernel
private theorem r1666G150 : Budget r1666Packed 1666 r1666Den 2400 16 1 := by decide +kernel
private theorem r1666G151 : Budget r1666Packed 1666 r1666Den 2416 16 1 := by decide +kernel
private theorem r1666G152 : Budget r1666Packed 1666 r1666Den 2432 16 1 := by decide +kernel
private theorem r1666G153 : Budget r1666Packed 1666 r1666Den 2448 16 1 := by decide +kernel
private theorem r1666G154 : Budget r1666Packed 1666 r1666Den 2464 16 1 := by decide +kernel
private theorem r1666G155 : Budget r1666Packed 1666 r1666Den 2480 16 1 := by decide +kernel
private theorem r1666G156 : Budget r1666Packed 1666 r1666Den 2496 16 1 := by decide +kernel
private theorem r1666G157 : Budget r1666Packed 1666 r1666Den 2512 16 1 := by decide +kernel
private theorem r1666G158 : Budget r1666Packed 1666 r1666Den 2528 16 1 := by decide +kernel
private theorem r1666G159 : Budget r1666Packed 1666 r1666Den 2544 16 1 := by decide +kernel
private theorem r1666G160 : Budget r1666Packed 1666 r1666Den 2560 16 1 := by decide +kernel
private theorem r1666G161 : Budget r1666Packed 1666 r1666Den 2576 16 1 := by decide +kernel
private theorem r1666G162 : Budget r1666Packed 1666 r1666Den 2592 16 1 := by decide +kernel
private theorem r1666G163 : Budget r1666Packed 1666 r1666Den 2608 16 1 := by decide +kernel
private theorem r1666G164 : Budget r1666Packed 1666 r1666Den 2624 16 1 := by decide +kernel
private theorem r1666G165 : Budget r1666Packed 1666 r1666Den 2640 16 1 := by decide +kernel
private theorem r1666G166 : Budget r1666Packed 1666 r1666Den 2656 16 1 := by decide +kernel
private theorem r1666G167 : Budget r1666Packed 1666 r1666Den 2672 16 1 := by decide +kernel
private theorem r1666G168 : Budget r1666Packed 1666 r1666Den 2688 16 1 := by decide +kernel
private theorem r1666G169 : Budget r1666Packed 1666 r1666Den 2704 4 0 := by decide +kernel
private theorem r1666S2304N32 : Budget r1666Packed 1666 r1666Den 2304 32 3 := @join r1666Packed 1666 r1666Den 2304 16 16 2 1 r1666G144 r1666G145
private theorem r1666S2336N32 : Budget r1666Packed 1666 r1666Den 2336 32 2 := @join r1666Packed 1666 r1666Den 2336 16 16 1 1 r1666G146 r1666G147
private theorem r1666S2368N32 : Budget r1666Packed 1666 r1666Den 2368 32 2 := @join r1666Packed 1666 r1666Den 2368 16 16 1 1 r1666G148 r1666G149
private theorem r1666S2400N32 : Budget r1666Packed 1666 r1666Den 2400 32 2 := @join r1666Packed 1666 r1666Den 2400 16 16 1 1 r1666G150 r1666G151
private theorem r1666S2432N32 : Budget r1666Packed 1666 r1666Den 2432 32 2 := @join r1666Packed 1666 r1666Den 2432 16 16 1 1 r1666G152 r1666G153
private theorem r1666S2464N32 : Budget r1666Packed 1666 r1666Den 2464 32 2 := @join r1666Packed 1666 r1666Den 2464 16 16 1 1 r1666G154 r1666G155
private theorem r1666S2496N32 : Budget r1666Packed 1666 r1666Den 2496 32 2 := @join r1666Packed 1666 r1666Den 2496 16 16 1 1 r1666G156 r1666G157
private theorem r1666S2528N32 : Budget r1666Packed 1666 r1666Den 2528 32 2 := @join r1666Packed 1666 r1666Den 2528 16 16 1 1 r1666G158 r1666G159
private theorem r1666S2560N32 : Budget r1666Packed 1666 r1666Den 2560 32 2 := @join r1666Packed 1666 r1666Den 2560 16 16 1 1 r1666G160 r1666G161
private theorem r1666S2592N32 : Budget r1666Packed 1666 r1666Den 2592 32 2 := @join r1666Packed 1666 r1666Den 2592 16 16 1 1 r1666G162 r1666G163
private theorem r1666S2624N32 : Budget r1666Packed 1666 r1666Den 2624 32 2 := @join r1666Packed 1666 r1666Den 2624 16 16 1 1 r1666G164 r1666G165
private theorem r1666S2656N32 : Budget r1666Packed 1666 r1666Den 2656 32 2 := @join r1666Packed 1666 r1666Den 2656 16 16 1 1 r1666G166 r1666G167
private theorem r1666S2688N20 : Budget r1666Packed 1666 r1666Den 2688 20 1 := @join r1666Packed 1666 r1666Den 2688 16 4 1 0 r1666G168 r1666G169
private theorem r1666S2304N64 : Budget r1666Packed 1666 r1666Den 2304 64 5 := @join r1666Packed 1666 r1666Den 2304 32 32 3 2 r1666S2304N32 r1666S2336N32
private theorem r1666S2368N64 : Budget r1666Packed 1666 r1666Den 2368 64 4 := @join r1666Packed 1666 r1666Den 2368 32 32 2 2 r1666S2368N32 r1666S2400N32
private theorem r1666S2432N64 : Budget r1666Packed 1666 r1666Den 2432 64 4 := @join r1666Packed 1666 r1666Den 2432 32 32 2 2 r1666S2432N32 r1666S2464N32
private theorem r1666S2496N64 : Budget r1666Packed 1666 r1666Den 2496 64 4 := @join r1666Packed 1666 r1666Den 2496 32 32 2 2 r1666S2496N32 r1666S2528N32
private theorem r1666S2560N64 : Budget r1666Packed 1666 r1666Den 2560 64 4 := @join r1666Packed 1666 r1666Den 2560 32 32 2 2 r1666S2560N32 r1666S2592N32
private theorem r1666S2624N64 : Budget r1666Packed 1666 r1666Den 2624 64 4 := @join r1666Packed 1666 r1666Den 2624 32 32 2 2 r1666S2624N32 r1666S2656N32
private theorem r1666S2304N128 : Budget r1666Packed 1666 r1666Den 2304 128 9 := @join r1666Packed 1666 r1666Den 2304 64 64 5 4 r1666S2304N64 r1666S2368N64
private theorem r1666S2432N128 : Budget r1666Packed 1666 r1666Den 2432 128 8 := @join r1666Packed 1666 r1666Den 2432 64 64 4 4 r1666S2432N64 r1666S2496N64
private theorem r1666S2560N128 : Budget r1666Packed 1666 r1666Den 2560 128 8 := @join r1666Packed 1666 r1666Den 2560 64 64 4 4 r1666S2560N64 r1666S2624N64
private theorem r1666S2304N256 : Budget r1666Packed 1666 r1666Den 2304 256 17 := @join r1666Packed 1666 r1666Den 2304 128 128 9 8 r1666S2304N128 r1666S2432N128
private theorem r1666S2560N148 : Budget r1666Packed 1666 r1666Den 2560 148 9 := @join r1666Packed 1666 r1666Den 2560 128 20 8 1 r1666S2560N128 r1666S2688N20
private theorem r1666S2304N404 : Budget r1666Packed 1666 r1666Den 2304 404 26 := @join r1666Packed 1666 r1666Den 2304 256 148 17 9 r1666S2304N256 r1666S2560N148
theorem r1666Part3 : Budget r1666Packed 1666 r1666Den 2304 404 26 := r1666S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
