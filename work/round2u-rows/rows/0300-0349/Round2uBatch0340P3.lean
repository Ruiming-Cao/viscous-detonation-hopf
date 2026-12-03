import Round2uBatch0340Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0340G144 : Budget r0340Packed 340 r0340Den 2304 16 1 := by decide +kernel
private theorem r0340G145 : Budget r0340Packed 340 r0340Den 2320 16 1 := by decide +kernel
private theorem r0340G146 : Budget r0340Packed 340 r0340Den 2336 16 1 := by decide +kernel
private theorem r0340G147 : Budget r0340Packed 340 r0340Den 2352 16 1 := by decide +kernel
private theorem r0340G148 : Budget r0340Packed 340 r0340Den 2368 16 1 := by decide +kernel
private theorem r0340G149 : Budget r0340Packed 340 r0340Den 2384 16 1 := by decide +kernel
private theorem r0340G150 : Budget r0340Packed 340 r0340Den 2400 16 1 := by decide +kernel
private theorem r0340G151 : Budget r0340Packed 340 r0340Den 2416 16 1 := by decide +kernel
private theorem r0340G152 : Budget r0340Packed 340 r0340Den 2432 16 1 := by decide +kernel
private theorem r0340G153 : Budget r0340Packed 340 r0340Den 2448 16 1 := by decide +kernel
private theorem r0340G154 : Budget r0340Packed 340 r0340Den 2464 16 1 := by decide +kernel
private theorem r0340G155 : Budget r0340Packed 340 r0340Den 2480 16 1 := by decide +kernel
private theorem r0340G156 : Budget r0340Packed 340 r0340Den 2496 16 1 := by decide +kernel
private theorem r0340G157 : Budget r0340Packed 340 r0340Den 2512 16 1 := by decide +kernel
private theorem r0340G158 : Budget r0340Packed 340 r0340Den 2528 16 1 := by decide +kernel
private theorem r0340G159 : Budget r0340Packed 340 r0340Den 2544 16 1 := by decide +kernel
private theorem r0340G160 : Budget r0340Packed 340 r0340Den 2560 16 1 := by decide +kernel
private theorem r0340G161 : Budget r0340Packed 340 r0340Den 2576 16 1 := by decide +kernel
private theorem r0340G162 : Budget r0340Packed 340 r0340Den 2592 16 1 := by decide +kernel
private theorem r0340G163 : Budget r0340Packed 340 r0340Den 2608 16 1 := by decide +kernel
private theorem r0340G164 : Budget r0340Packed 340 r0340Den 2624 16 1 := by decide +kernel
private theorem r0340G165 : Budget r0340Packed 340 r0340Den 2640 16 1 := by decide +kernel
private theorem r0340G166 : Budget r0340Packed 340 r0340Den 2656 16 1 := by decide +kernel
private theorem r0340G167 : Budget r0340Packed 340 r0340Den 2672 16 1 := by decide +kernel
private theorem r0340G168 : Budget r0340Packed 340 r0340Den 2688 16 1 := by decide +kernel
private theorem r0340G169 : Budget r0340Packed 340 r0340Den 2704 4 0 := by decide +kernel
private theorem r0340S2304N32 : Budget r0340Packed 340 r0340Den 2304 32 2 := @join r0340Packed 340 r0340Den 2304 16 16 1 1 r0340G144 r0340G145
private theorem r0340S2336N32 : Budget r0340Packed 340 r0340Den 2336 32 2 := @join r0340Packed 340 r0340Den 2336 16 16 1 1 r0340G146 r0340G147
private theorem r0340S2368N32 : Budget r0340Packed 340 r0340Den 2368 32 2 := @join r0340Packed 340 r0340Den 2368 16 16 1 1 r0340G148 r0340G149
private theorem r0340S2400N32 : Budget r0340Packed 340 r0340Den 2400 32 2 := @join r0340Packed 340 r0340Den 2400 16 16 1 1 r0340G150 r0340G151
private theorem r0340S2432N32 : Budget r0340Packed 340 r0340Den 2432 32 2 := @join r0340Packed 340 r0340Den 2432 16 16 1 1 r0340G152 r0340G153
private theorem r0340S2464N32 : Budget r0340Packed 340 r0340Den 2464 32 2 := @join r0340Packed 340 r0340Den 2464 16 16 1 1 r0340G154 r0340G155
private theorem r0340S2496N32 : Budget r0340Packed 340 r0340Den 2496 32 2 := @join r0340Packed 340 r0340Den 2496 16 16 1 1 r0340G156 r0340G157
private theorem r0340S2528N32 : Budget r0340Packed 340 r0340Den 2528 32 2 := @join r0340Packed 340 r0340Den 2528 16 16 1 1 r0340G158 r0340G159
private theorem r0340S2560N32 : Budget r0340Packed 340 r0340Den 2560 32 2 := @join r0340Packed 340 r0340Den 2560 16 16 1 1 r0340G160 r0340G161
private theorem r0340S2592N32 : Budget r0340Packed 340 r0340Den 2592 32 2 := @join r0340Packed 340 r0340Den 2592 16 16 1 1 r0340G162 r0340G163
private theorem r0340S2624N32 : Budget r0340Packed 340 r0340Den 2624 32 2 := @join r0340Packed 340 r0340Den 2624 16 16 1 1 r0340G164 r0340G165
private theorem r0340S2656N32 : Budget r0340Packed 340 r0340Den 2656 32 2 := @join r0340Packed 340 r0340Den 2656 16 16 1 1 r0340G166 r0340G167
private theorem r0340S2688N20 : Budget r0340Packed 340 r0340Den 2688 20 1 := @join r0340Packed 340 r0340Den 2688 16 4 1 0 r0340G168 r0340G169
private theorem r0340S2304N64 : Budget r0340Packed 340 r0340Den 2304 64 4 := @join r0340Packed 340 r0340Den 2304 32 32 2 2 r0340S2304N32 r0340S2336N32
private theorem r0340S2368N64 : Budget r0340Packed 340 r0340Den 2368 64 4 := @join r0340Packed 340 r0340Den 2368 32 32 2 2 r0340S2368N32 r0340S2400N32
private theorem r0340S2432N64 : Budget r0340Packed 340 r0340Den 2432 64 4 := @join r0340Packed 340 r0340Den 2432 32 32 2 2 r0340S2432N32 r0340S2464N32
private theorem r0340S2496N64 : Budget r0340Packed 340 r0340Den 2496 64 4 := @join r0340Packed 340 r0340Den 2496 32 32 2 2 r0340S2496N32 r0340S2528N32
private theorem r0340S2560N64 : Budget r0340Packed 340 r0340Den 2560 64 4 := @join r0340Packed 340 r0340Den 2560 32 32 2 2 r0340S2560N32 r0340S2592N32
private theorem r0340S2624N64 : Budget r0340Packed 340 r0340Den 2624 64 4 := @join r0340Packed 340 r0340Den 2624 32 32 2 2 r0340S2624N32 r0340S2656N32
private theorem r0340S2304N128 : Budget r0340Packed 340 r0340Den 2304 128 8 := @join r0340Packed 340 r0340Den 2304 64 64 4 4 r0340S2304N64 r0340S2368N64
private theorem r0340S2432N128 : Budget r0340Packed 340 r0340Den 2432 128 8 := @join r0340Packed 340 r0340Den 2432 64 64 4 4 r0340S2432N64 r0340S2496N64
private theorem r0340S2560N128 : Budget r0340Packed 340 r0340Den 2560 128 8 := @join r0340Packed 340 r0340Den 2560 64 64 4 4 r0340S2560N64 r0340S2624N64
private theorem r0340S2304N256 : Budget r0340Packed 340 r0340Den 2304 256 16 := @join r0340Packed 340 r0340Den 2304 128 128 8 8 r0340S2304N128 r0340S2432N128
private theorem r0340S2560N148 : Budget r0340Packed 340 r0340Den 2560 148 9 := @join r0340Packed 340 r0340Den 2560 128 20 8 1 r0340S2560N128 r0340S2688N20
private theorem r0340S2304N404 : Budget r0340Packed 340 r0340Den 2304 404 25 := @join r0340Packed 340 r0340Den 2304 256 148 16 9 r0340S2304N256 r0340S2560N148
theorem r0340Part3 : Budget r0340Packed 340 r0340Den 2304 404 25 := r0340S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
