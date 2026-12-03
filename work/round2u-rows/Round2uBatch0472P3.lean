import Round2uBatch0472Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0472G144 : Budget r0472Packed 472 r0472Den 2304 16 1 := by decide +kernel
private theorem r0472G145 : Budget r0472Packed 472 r0472Den 2320 16 1 := by decide +kernel
private theorem r0472G146 : Budget r0472Packed 472 r0472Den 2336 16 1 := by decide +kernel
private theorem r0472G147 : Budget r0472Packed 472 r0472Den 2352 16 1 := by decide +kernel
private theorem r0472G148 : Budget r0472Packed 472 r0472Den 2368 16 1 := by decide +kernel
private theorem r0472G149 : Budget r0472Packed 472 r0472Den 2384 16 1 := by decide +kernel
private theorem r0472G150 : Budget r0472Packed 472 r0472Den 2400 16 1 := by decide +kernel
private theorem r0472G151 : Budget r0472Packed 472 r0472Den 2416 16 1 := by decide +kernel
private theorem r0472G152 : Budget r0472Packed 472 r0472Den 2432 16 1 := by decide +kernel
private theorem r0472G153 : Budget r0472Packed 472 r0472Den 2448 16 1 := by decide +kernel
private theorem r0472G154 : Budget r0472Packed 472 r0472Den 2464 16 1 := by decide +kernel
private theorem r0472G155 : Budget r0472Packed 472 r0472Den 2480 16 1 := by decide +kernel
private theorem r0472G156 : Budget r0472Packed 472 r0472Den 2496 16 1 := by decide +kernel
private theorem r0472G157 : Budget r0472Packed 472 r0472Den 2512 16 1 := by decide +kernel
private theorem r0472G158 : Budget r0472Packed 472 r0472Den 2528 16 1 := by decide +kernel
private theorem r0472G159 : Budget r0472Packed 472 r0472Den 2544 16 1 := by decide +kernel
private theorem r0472G160 : Budget r0472Packed 472 r0472Den 2560 16 1 := by decide +kernel
private theorem r0472G161 : Budget r0472Packed 472 r0472Den 2576 16 1 := by decide +kernel
private theorem r0472G162 : Budget r0472Packed 472 r0472Den 2592 16 1 := by decide +kernel
private theorem r0472G163 : Budget r0472Packed 472 r0472Den 2608 16 1 := by decide +kernel
private theorem r0472G164 : Budget r0472Packed 472 r0472Den 2624 16 1 := by decide +kernel
private theorem r0472G165 : Budget r0472Packed 472 r0472Den 2640 16 1 := by decide +kernel
private theorem r0472G166 : Budget r0472Packed 472 r0472Den 2656 16 1 := by decide +kernel
private theorem r0472G167 : Budget r0472Packed 472 r0472Den 2672 16 1 := by decide +kernel
private theorem r0472G168 : Budget r0472Packed 472 r0472Den 2688 16 1 := by decide +kernel
private theorem r0472G169 : Budget r0472Packed 472 r0472Den 2704 4 0 := by decide +kernel
private theorem r0472S2304N32 : Budget r0472Packed 472 r0472Den 2304 32 2 := @join r0472Packed 472 r0472Den 2304 16 16 1 1 r0472G144 r0472G145
private theorem r0472S2336N32 : Budget r0472Packed 472 r0472Den 2336 32 2 := @join r0472Packed 472 r0472Den 2336 16 16 1 1 r0472G146 r0472G147
private theorem r0472S2368N32 : Budget r0472Packed 472 r0472Den 2368 32 2 := @join r0472Packed 472 r0472Den 2368 16 16 1 1 r0472G148 r0472G149
private theorem r0472S2400N32 : Budget r0472Packed 472 r0472Den 2400 32 2 := @join r0472Packed 472 r0472Den 2400 16 16 1 1 r0472G150 r0472G151
private theorem r0472S2432N32 : Budget r0472Packed 472 r0472Den 2432 32 2 := @join r0472Packed 472 r0472Den 2432 16 16 1 1 r0472G152 r0472G153
private theorem r0472S2464N32 : Budget r0472Packed 472 r0472Den 2464 32 2 := @join r0472Packed 472 r0472Den 2464 16 16 1 1 r0472G154 r0472G155
private theorem r0472S2496N32 : Budget r0472Packed 472 r0472Den 2496 32 2 := @join r0472Packed 472 r0472Den 2496 16 16 1 1 r0472G156 r0472G157
private theorem r0472S2528N32 : Budget r0472Packed 472 r0472Den 2528 32 2 := @join r0472Packed 472 r0472Den 2528 16 16 1 1 r0472G158 r0472G159
private theorem r0472S2560N32 : Budget r0472Packed 472 r0472Den 2560 32 2 := @join r0472Packed 472 r0472Den 2560 16 16 1 1 r0472G160 r0472G161
private theorem r0472S2592N32 : Budget r0472Packed 472 r0472Den 2592 32 2 := @join r0472Packed 472 r0472Den 2592 16 16 1 1 r0472G162 r0472G163
private theorem r0472S2624N32 : Budget r0472Packed 472 r0472Den 2624 32 2 := @join r0472Packed 472 r0472Den 2624 16 16 1 1 r0472G164 r0472G165
private theorem r0472S2656N32 : Budget r0472Packed 472 r0472Den 2656 32 2 := @join r0472Packed 472 r0472Den 2656 16 16 1 1 r0472G166 r0472G167
private theorem r0472S2688N20 : Budget r0472Packed 472 r0472Den 2688 20 1 := @join r0472Packed 472 r0472Den 2688 16 4 1 0 r0472G168 r0472G169
private theorem r0472S2304N64 : Budget r0472Packed 472 r0472Den 2304 64 4 := @join r0472Packed 472 r0472Den 2304 32 32 2 2 r0472S2304N32 r0472S2336N32
private theorem r0472S2368N64 : Budget r0472Packed 472 r0472Den 2368 64 4 := @join r0472Packed 472 r0472Den 2368 32 32 2 2 r0472S2368N32 r0472S2400N32
private theorem r0472S2432N64 : Budget r0472Packed 472 r0472Den 2432 64 4 := @join r0472Packed 472 r0472Den 2432 32 32 2 2 r0472S2432N32 r0472S2464N32
private theorem r0472S2496N64 : Budget r0472Packed 472 r0472Den 2496 64 4 := @join r0472Packed 472 r0472Den 2496 32 32 2 2 r0472S2496N32 r0472S2528N32
private theorem r0472S2560N64 : Budget r0472Packed 472 r0472Den 2560 64 4 := @join r0472Packed 472 r0472Den 2560 32 32 2 2 r0472S2560N32 r0472S2592N32
private theorem r0472S2624N64 : Budget r0472Packed 472 r0472Den 2624 64 4 := @join r0472Packed 472 r0472Den 2624 32 32 2 2 r0472S2624N32 r0472S2656N32
private theorem r0472S2304N128 : Budget r0472Packed 472 r0472Den 2304 128 8 := @join r0472Packed 472 r0472Den 2304 64 64 4 4 r0472S2304N64 r0472S2368N64
private theorem r0472S2432N128 : Budget r0472Packed 472 r0472Den 2432 128 8 := @join r0472Packed 472 r0472Den 2432 64 64 4 4 r0472S2432N64 r0472S2496N64
private theorem r0472S2560N128 : Budget r0472Packed 472 r0472Den 2560 128 8 := @join r0472Packed 472 r0472Den 2560 64 64 4 4 r0472S2560N64 r0472S2624N64
private theorem r0472S2304N256 : Budget r0472Packed 472 r0472Den 2304 256 16 := @join r0472Packed 472 r0472Den 2304 128 128 8 8 r0472S2304N128 r0472S2432N128
private theorem r0472S2560N148 : Budget r0472Packed 472 r0472Den 2560 148 9 := @join r0472Packed 472 r0472Den 2560 128 20 8 1 r0472S2560N128 r0472S2688N20
private theorem r0472S2304N404 : Budget r0472Packed 472 r0472Den 2304 404 25 := @join r0472Packed 472 r0472Den 2304 256 148 16 9 r0472S2304N256 r0472S2560N148
theorem r0472Part3 : Budget r0472Packed 472 r0472Den 2304 404 25 := r0472S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
