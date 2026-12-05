import Round2uBatch2024Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2024G144 : Budget r2024Packed 2024 r2024Den 2304 16 1 := by decide +kernel
private theorem r2024G145 : Budget r2024Packed 2024 r2024Den 2320 16 1 := by decide +kernel
private theorem r2024G146 : Budget r2024Packed 2024 r2024Den 2336 16 1 := by decide +kernel
private theorem r2024G147 : Budget r2024Packed 2024 r2024Den 2352 16 1 := by decide +kernel
private theorem r2024G148 : Budget r2024Packed 2024 r2024Den 2368 16 1 := by decide +kernel
private theorem r2024G149 : Budget r2024Packed 2024 r2024Den 2384 16 1 := by decide +kernel
private theorem r2024G150 : Budget r2024Packed 2024 r2024Den 2400 16 1 := by decide +kernel
private theorem r2024G151 : Budget r2024Packed 2024 r2024Den 2416 16 1 := by decide +kernel
private theorem r2024G152 : Budget r2024Packed 2024 r2024Den 2432 16 1 := by decide +kernel
private theorem r2024G153 : Budget r2024Packed 2024 r2024Den 2448 16 1 := by decide +kernel
private theorem r2024G154 : Budget r2024Packed 2024 r2024Den 2464 16 1 := by decide +kernel
private theorem r2024G155 : Budget r2024Packed 2024 r2024Den 2480 16 1 := by decide +kernel
private theorem r2024G156 : Budget r2024Packed 2024 r2024Den 2496 16 1 := by decide +kernel
private theorem r2024G157 : Budget r2024Packed 2024 r2024Den 2512 16 1 := by decide +kernel
private theorem r2024G158 : Budget r2024Packed 2024 r2024Den 2528 16 1 := by decide +kernel
private theorem r2024G159 : Budget r2024Packed 2024 r2024Den 2544 16 1 := by decide +kernel
private theorem r2024G160 : Budget r2024Packed 2024 r2024Den 2560 16 1 := by decide +kernel
private theorem r2024G161 : Budget r2024Packed 2024 r2024Den 2576 16 1 := by decide +kernel
private theorem r2024G162 : Budget r2024Packed 2024 r2024Den 2592 16 1 := by decide +kernel
private theorem r2024G163 : Budget r2024Packed 2024 r2024Den 2608 16 1 := by decide +kernel
private theorem r2024G164 : Budget r2024Packed 2024 r2024Den 2624 16 1 := by decide +kernel
private theorem r2024G165 : Budget r2024Packed 2024 r2024Den 2640 16 1 := by decide +kernel
private theorem r2024G166 : Budget r2024Packed 2024 r2024Den 2656 16 1 := by decide +kernel
private theorem r2024G167 : Budget r2024Packed 2024 r2024Den 2672 16 1 := by decide +kernel
private theorem r2024G168 : Budget r2024Packed 2024 r2024Den 2688 16 1 := by decide +kernel
private theorem r2024G169 : Budget r2024Packed 2024 r2024Den 2704 4 0 := by decide +kernel
private theorem r2024S2304N32 : Budget r2024Packed 2024 r2024Den 2304 32 2 := @join r2024Packed 2024 r2024Den 2304 16 16 1 1 r2024G144 r2024G145
private theorem r2024S2336N32 : Budget r2024Packed 2024 r2024Den 2336 32 2 := @join r2024Packed 2024 r2024Den 2336 16 16 1 1 r2024G146 r2024G147
private theorem r2024S2368N32 : Budget r2024Packed 2024 r2024Den 2368 32 2 := @join r2024Packed 2024 r2024Den 2368 16 16 1 1 r2024G148 r2024G149
private theorem r2024S2400N32 : Budget r2024Packed 2024 r2024Den 2400 32 2 := @join r2024Packed 2024 r2024Den 2400 16 16 1 1 r2024G150 r2024G151
private theorem r2024S2432N32 : Budget r2024Packed 2024 r2024Den 2432 32 2 := @join r2024Packed 2024 r2024Den 2432 16 16 1 1 r2024G152 r2024G153
private theorem r2024S2464N32 : Budget r2024Packed 2024 r2024Den 2464 32 2 := @join r2024Packed 2024 r2024Den 2464 16 16 1 1 r2024G154 r2024G155
private theorem r2024S2496N32 : Budget r2024Packed 2024 r2024Den 2496 32 2 := @join r2024Packed 2024 r2024Den 2496 16 16 1 1 r2024G156 r2024G157
private theorem r2024S2528N32 : Budget r2024Packed 2024 r2024Den 2528 32 2 := @join r2024Packed 2024 r2024Den 2528 16 16 1 1 r2024G158 r2024G159
private theorem r2024S2560N32 : Budget r2024Packed 2024 r2024Den 2560 32 2 := @join r2024Packed 2024 r2024Den 2560 16 16 1 1 r2024G160 r2024G161
private theorem r2024S2592N32 : Budget r2024Packed 2024 r2024Den 2592 32 2 := @join r2024Packed 2024 r2024Den 2592 16 16 1 1 r2024G162 r2024G163
private theorem r2024S2624N32 : Budget r2024Packed 2024 r2024Den 2624 32 2 := @join r2024Packed 2024 r2024Den 2624 16 16 1 1 r2024G164 r2024G165
private theorem r2024S2656N32 : Budget r2024Packed 2024 r2024Den 2656 32 2 := @join r2024Packed 2024 r2024Den 2656 16 16 1 1 r2024G166 r2024G167
private theorem r2024S2688N20 : Budget r2024Packed 2024 r2024Den 2688 20 1 := @join r2024Packed 2024 r2024Den 2688 16 4 1 0 r2024G168 r2024G169
private theorem r2024S2304N64 : Budget r2024Packed 2024 r2024Den 2304 64 4 := @join r2024Packed 2024 r2024Den 2304 32 32 2 2 r2024S2304N32 r2024S2336N32
private theorem r2024S2368N64 : Budget r2024Packed 2024 r2024Den 2368 64 4 := @join r2024Packed 2024 r2024Den 2368 32 32 2 2 r2024S2368N32 r2024S2400N32
private theorem r2024S2432N64 : Budget r2024Packed 2024 r2024Den 2432 64 4 := @join r2024Packed 2024 r2024Den 2432 32 32 2 2 r2024S2432N32 r2024S2464N32
private theorem r2024S2496N64 : Budget r2024Packed 2024 r2024Den 2496 64 4 := @join r2024Packed 2024 r2024Den 2496 32 32 2 2 r2024S2496N32 r2024S2528N32
private theorem r2024S2560N64 : Budget r2024Packed 2024 r2024Den 2560 64 4 := @join r2024Packed 2024 r2024Den 2560 32 32 2 2 r2024S2560N32 r2024S2592N32
private theorem r2024S2624N64 : Budget r2024Packed 2024 r2024Den 2624 64 4 := @join r2024Packed 2024 r2024Den 2624 32 32 2 2 r2024S2624N32 r2024S2656N32
private theorem r2024S2304N128 : Budget r2024Packed 2024 r2024Den 2304 128 8 := @join r2024Packed 2024 r2024Den 2304 64 64 4 4 r2024S2304N64 r2024S2368N64
private theorem r2024S2432N128 : Budget r2024Packed 2024 r2024Den 2432 128 8 := @join r2024Packed 2024 r2024Den 2432 64 64 4 4 r2024S2432N64 r2024S2496N64
private theorem r2024S2560N128 : Budget r2024Packed 2024 r2024Den 2560 128 8 := @join r2024Packed 2024 r2024Den 2560 64 64 4 4 r2024S2560N64 r2024S2624N64
private theorem r2024S2304N256 : Budget r2024Packed 2024 r2024Den 2304 256 16 := @join r2024Packed 2024 r2024Den 2304 128 128 8 8 r2024S2304N128 r2024S2432N128
private theorem r2024S2560N148 : Budget r2024Packed 2024 r2024Den 2560 148 9 := @join r2024Packed 2024 r2024Den 2560 128 20 8 1 r2024S2560N128 r2024S2688N20
private theorem r2024S2304N404 : Budget r2024Packed 2024 r2024Den 2304 404 25 := @join r2024Packed 2024 r2024Den 2304 256 148 16 9 r2024S2304N256 r2024S2560N148
theorem r2024Part3 : Budget r2024Packed 2024 r2024Den 2304 404 25 := r2024S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
