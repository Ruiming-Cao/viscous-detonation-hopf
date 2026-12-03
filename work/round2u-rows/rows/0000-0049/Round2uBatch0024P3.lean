import Round2uBatch0024Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0024G144 : Budget r0024Packed 24 r0024Den 2304 16 1 := by decide +kernel
private theorem r0024G145 : Budget r0024Packed 24 r0024Den 2320 16 1 := by decide +kernel
private theorem r0024G146 : Budget r0024Packed 24 r0024Den 2336 16 1 := by decide +kernel
private theorem r0024G147 : Budget r0024Packed 24 r0024Den 2352 16 1 := by decide +kernel
private theorem r0024G148 : Budget r0024Packed 24 r0024Den 2368 16 1 := by decide +kernel
private theorem r0024G149 : Budget r0024Packed 24 r0024Den 2384 16 1 := by decide +kernel
private theorem r0024G150 : Budget r0024Packed 24 r0024Den 2400 16 1 := by decide +kernel
private theorem r0024G151 : Budget r0024Packed 24 r0024Den 2416 16 1 := by decide +kernel
private theorem r0024G152 : Budget r0024Packed 24 r0024Den 2432 16 1 := by decide +kernel
private theorem r0024G153 : Budget r0024Packed 24 r0024Den 2448 16 1 := by decide +kernel
private theorem r0024G154 : Budget r0024Packed 24 r0024Den 2464 16 1 := by decide +kernel
private theorem r0024G155 : Budget r0024Packed 24 r0024Den 2480 16 1 := by decide +kernel
private theorem r0024G156 : Budget r0024Packed 24 r0024Den 2496 16 1 := by decide +kernel
private theorem r0024G157 : Budget r0024Packed 24 r0024Den 2512 16 1 := by decide +kernel
private theorem r0024G158 : Budget r0024Packed 24 r0024Den 2528 16 1 := by decide +kernel
private theorem r0024G159 : Budget r0024Packed 24 r0024Den 2544 16 1 := by decide +kernel
private theorem r0024G160 : Budget r0024Packed 24 r0024Den 2560 16 1 := by decide +kernel
private theorem r0024G161 : Budget r0024Packed 24 r0024Den 2576 16 1 := by decide +kernel
private theorem r0024G162 : Budget r0024Packed 24 r0024Den 2592 16 1 := by decide +kernel
private theorem r0024G163 : Budget r0024Packed 24 r0024Den 2608 16 1 := by decide +kernel
private theorem r0024G164 : Budget r0024Packed 24 r0024Den 2624 16 1 := by decide +kernel
private theorem r0024G165 : Budget r0024Packed 24 r0024Den 2640 16 1 := by decide +kernel
private theorem r0024G166 : Budget r0024Packed 24 r0024Den 2656 16 1 := by decide +kernel
private theorem r0024G167 : Budget r0024Packed 24 r0024Den 2672 16 1 := by decide +kernel
private theorem r0024G168 : Budget r0024Packed 24 r0024Den 2688 16 1 := by decide +kernel
private theorem r0024G169 : Budget r0024Packed 24 r0024Den 2704 4 0 := by decide +kernel
private theorem r0024S2304N32 : Budget r0024Packed 24 r0024Den 2304 32 2 := @join r0024Packed 24 r0024Den 2304 16 16 1 1 r0024G144 r0024G145
private theorem r0024S2336N32 : Budget r0024Packed 24 r0024Den 2336 32 2 := @join r0024Packed 24 r0024Den 2336 16 16 1 1 r0024G146 r0024G147
private theorem r0024S2368N32 : Budget r0024Packed 24 r0024Den 2368 32 2 := @join r0024Packed 24 r0024Den 2368 16 16 1 1 r0024G148 r0024G149
private theorem r0024S2400N32 : Budget r0024Packed 24 r0024Den 2400 32 2 := @join r0024Packed 24 r0024Den 2400 16 16 1 1 r0024G150 r0024G151
private theorem r0024S2432N32 : Budget r0024Packed 24 r0024Den 2432 32 2 := @join r0024Packed 24 r0024Den 2432 16 16 1 1 r0024G152 r0024G153
private theorem r0024S2464N32 : Budget r0024Packed 24 r0024Den 2464 32 2 := @join r0024Packed 24 r0024Den 2464 16 16 1 1 r0024G154 r0024G155
private theorem r0024S2496N32 : Budget r0024Packed 24 r0024Den 2496 32 2 := @join r0024Packed 24 r0024Den 2496 16 16 1 1 r0024G156 r0024G157
private theorem r0024S2528N32 : Budget r0024Packed 24 r0024Den 2528 32 2 := @join r0024Packed 24 r0024Den 2528 16 16 1 1 r0024G158 r0024G159
private theorem r0024S2560N32 : Budget r0024Packed 24 r0024Den 2560 32 2 := @join r0024Packed 24 r0024Den 2560 16 16 1 1 r0024G160 r0024G161
private theorem r0024S2592N32 : Budget r0024Packed 24 r0024Den 2592 32 2 := @join r0024Packed 24 r0024Den 2592 16 16 1 1 r0024G162 r0024G163
private theorem r0024S2624N32 : Budget r0024Packed 24 r0024Den 2624 32 2 := @join r0024Packed 24 r0024Den 2624 16 16 1 1 r0024G164 r0024G165
private theorem r0024S2656N32 : Budget r0024Packed 24 r0024Den 2656 32 2 := @join r0024Packed 24 r0024Den 2656 16 16 1 1 r0024G166 r0024G167
private theorem r0024S2688N20 : Budget r0024Packed 24 r0024Den 2688 20 1 := @join r0024Packed 24 r0024Den 2688 16 4 1 0 r0024G168 r0024G169
private theorem r0024S2304N64 : Budget r0024Packed 24 r0024Den 2304 64 4 := @join r0024Packed 24 r0024Den 2304 32 32 2 2 r0024S2304N32 r0024S2336N32
private theorem r0024S2368N64 : Budget r0024Packed 24 r0024Den 2368 64 4 := @join r0024Packed 24 r0024Den 2368 32 32 2 2 r0024S2368N32 r0024S2400N32
private theorem r0024S2432N64 : Budget r0024Packed 24 r0024Den 2432 64 4 := @join r0024Packed 24 r0024Den 2432 32 32 2 2 r0024S2432N32 r0024S2464N32
private theorem r0024S2496N64 : Budget r0024Packed 24 r0024Den 2496 64 4 := @join r0024Packed 24 r0024Den 2496 32 32 2 2 r0024S2496N32 r0024S2528N32
private theorem r0024S2560N64 : Budget r0024Packed 24 r0024Den 2560 64 4 := @join r0024Packed 24 r0024Den 2560 32 32 2 2 r0024S2560N32 r0024S2592N32
private theorem r0024S2624N64 : Budget r0024Packed 24 r0024Den 2624 64 4 := @join r0024Packed 24 r0024Den 2624 32 32 2 2 r0024S2624N32 r0024S2656N32
private theorem r0024S2304N128 : Budget r0024Packed 24 r0024Den 2304 128 8 := @join r0024Packed 24 r0024Den 2304 64 64 4 4 r0024S2304N64 r0024S2368N64
private theorem r0024S2432N128 : Budget r0024Packed 24 r0024Den 2432 128 8 := @join r0024Packed 24 r0024Den 2432 64 64 4 4 r0024S2432N64 r0024S2496N64
private theorem r0024S2560N128 : Budget r0024Packed 24 r0024Den 2560 128 8 := @join r0024Packed 24 r0024Den 2560 64 64 4 4 r0024S2560N64 r0024S2624N64
private theorem r0024S2304N256 : Budget r0024Packed 24 r0024Den 2304 256 16 := @join r0024Packed 24 r0024Den 2304 128 128 8 8 r0024S2304N128 r0024S2432N128
private theorem r0024S2560N148 : Budget r0024Packed 24 r0024Den 2560 148 9 := @join r0024Packed 24 r0024Den 2560 128 20 8 1 r0024S2560N128 r0024S2688N20
private theorem r0024S2304N404 : Budget r0024Packed 24 r0024Den 2304 404 25 := @join r0024Packed 24 r0024Den 2304 256 148 16 9 r0024S2304N256 r0024S2560N148
theorem r0024Part3 : Budget r0024Packed 24 r0024Den 2304 404 25 := r0024S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
