import Round2uBatch0008Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0008G144 : Budget r0008Packed 8 r0008Den 2304 16 1 := by decide +kernel
private theorem r0008G145 : Budget r0008Packed 8 r0008Den 2320 16 1 := by decide +kernel
private theorem r0008G146 : Budget r0008Packed 8 r0008Den 2336 16 1 := by decide +kernel
private theorem r0008G147 : Budget r0008Packed 8 r0008Den 2352 16 1 := by decide +kernel
private theorem r0008G148 : Budget r0008Packed 8 r0008Den 2368 16 1 := by decide +kernel
private theorem r0008G149 : Budget r0008Packed 8 r0008Den 2384 16 1 := by decide +kernel
private theorem r0008G150 : Budget r0008Packed 8 r0008Den 2400 16 1 := by decide +kernel
private theorem r0008G151 : Budget r0008Packed 8 r0008Den 2416 16 1 := by decide +kernel
private theorem r0008G152 : Budget r0008Packed 8 r0008Den 2432 16 1 := by decide +kernel
private theorem r0008G153 : Budget r0008Packed 8 r0008Den 2448 16 1 := by decide +kernel
private theorem r0008G154 : Budget r0008Packed 8 r0008Den 2464 16 1 := by decide +kernel
private theorem r0008G155 : Budget r0008Packed 8 r0008Den 2480 16 1 := by decide +kernel
private theorem r0008G156 : Budget r0008Packed 8 r0008Den 2496 16 1 := by decide +kernel
private theorem r0008G157 : Budget r0008Packed 8 r0008Den 2512 16 1 := by decide +kernel
private theorem r0008G158 : Budget r0008Packed 8 r0008Den 2528 16 1 := by decide +kernel
private theorem r0008G159 : Budget r0008Packed 8 r0008Den 2544 16 1 := by decide +kernel
private theorem r0008G160 : Budget r0008Packed 8 r0008Den 2560 16 1 := by decide +kernel
private theorem r0008G161 : Budget r0008Packed 8 r0008Den 2576 16 1 := by decide +kernel
private theorem r0008G162 : Budget r0008Packed 8 r0008Den 2592 16 1 := by decide +kernel
private theorem r0008G163 : Budget r0008Packed 8 r0008Den 2608 16 1 := by decide +kernel
private theorem r0008G164 : Budget r0008Packed 8 r0008Den 2624 16 1 := by decide +kernel
private theorem r0008G165 : Budget r0008Packed 8 r0008Den 2640 16 1 := by decide +kernel
private theorem r0008G166 : Budget r0008Packed 8 r0008Den 2656 16 1 := by decide +kernel
private theorem r0008G167 : Budget r0008Packed 8 r0008Den 2672 16 1 := by decide +kernel
private theorem r0008G168 : Budget r0008Packed 8 r0008Den 2688 16 1 := by decide +kernel
private theorem r0008G169 : Budget r0008Packed 8 r0008Den 2704 4 0 := by decide +kernel
private theorem r0008S2304N32 : Budget r0008Packed 8 r0008Den 2304 32 2 := @join r0008Packed 8 r0008Den 2304 16 16 1 1 r0008G144 r0008G145
private theorem r0008S2336N32 : Budget r0008Packed 8 r0008Den 2336 32 2 := @join r0008Packed 8 r0008Den 2336 16 16 1 1 r0008G146 r0008G147
private theorem r0008S2368N32 : Budget r0008Packed 8 r0008Den 2368 32 2 := @join r0008Packed 8 r0008Den 2368 16 16 1 1 r0008G148 r0008G149
private theorem r0008S2400N32 : Budget r0008Packed 8 r0008Den 2400 32 2 := @join r0008Packed 8 r0008Den 2400 16 16 1 1 r0008G150 r0008G151
private theorem r0008S2432N32 : Budget r0008Packed 8 r0008Den 2432 32 2 := @join r0008Packed 8 r0008Den 2432 16 16 1 1 r0008G152 r0008G153
private theorem r0008S2464N32 : Budget r0008Packed 8 r0008Den 2464 32 2 := @join r0008Packed 8 r0008Den 2464 16 16 1 1 r0008G154 r0008G155
private theorem r0008S2496N32 : Budget r0008Packed 8 r0008Den 2496 32 2 := @join r0008Packed 8 r0008Den 2496 16 16 1 1 r0008G156 r0008G157
private theorem r0008S2528N32 : Budget r0008Packed 8 r0008Den 2528 32 2 := @join r0008Packed 8 r0008Den 2528 16 16 1 1 r0008G158 r0008G159
private theorem r0008S2560N32 : Budget r0008Packed 8 r0008Den 2560 32 2 := @join r0008Packed 8 r0008Den 2560 16 16 1 1 r0008G160 r0008G161
private theorem r0008S2592N32 : Budget r0008Packed 8 r0008Den 2592 32 2 := @join r0008Packed 8 r0008Den 2592 16 16 1 1 r0008G162 r0008G163
private theorem r0008S2624N32 : Budget r0008Packed 8 r0008Den 2624 32 2 := @join r0008Packed 8 r0008Den 2624 16 16 1 1 r0008G164 r0008G165
private theorem r0008S2656N32 : Budget r0008Packed 8 r0008Den 2656 32 2 := @join r0008Packed 8 r0008Den 2656 16 16 1 1 r0008G166 r0008G167
private theorem r0008S2688N20 : Budget r0008Packed 8 r0008Den 2688 20 1 := @join r0008Packed 8 r0008Den 2688 16 4 1 0 r0008G168 r0008G169
private theorem r0008S2304N64 : Budget r0008Packed 8 r0008Den 2304 64 4 := @join r0008Packed 8 r0008Den 2304 32 32 2 2 r0008S2304N32 r0008S2336N32
private theorem r0008S2368N64 : Budget r0008Packed 8 r0008Den 2368 64 4 := @join r0008Packed 8 r0008Den 2368 32 32 2 2 r0008S2368N32 r0008S2400N32
private theorem r0008S2432N64 : Budget r0008Packed 8 r0008Den 2432 64 4 := @join r0008Packed 8 r0008Den 2432 32 32 2 2 r0008S2432N32 r0008S2464N32
private theorem r0008S2496N64 : Budget r0008Packed 8 r0008Den 2496 64 4 := @join r0008Packed 8 r0008Den 2496 32 32 2 2 r0008S2496N32 r0008S2528N32
private theorem r0008S2560N64 : Budget r0008Packed 8 r0008Den 2560 64 4 := @join r0008Packed 8 r0008Den 2560 32 32 2 2 r0008S2560N32 r0008S2592N32
private theorem r0008S2624N64 : Budget r0008Packed 8 r0008Den 2624 64 4 := @join r0008Packed 8 r0008Den 2624 32 32 2 2 r0008S2624N32 r0008S2656N32
private theorem r0008S2304N128 : Budget r0008Packed 8 r0008Den 2304 128 8 := @join r0008Packed 8 r0008Den 2304 64 64 4 4 r0008S2304N64 r0008S2368N64
private theorem r0008S2432N128 : Budget r0008Packed 8 r0008Den 2432 128 8 := @join r0008Packed 8 r0008Den 2432 64 64 4 4 r0008S2432N64 r0008S2496N64
private theorem r0008S2560N128 : Budget r0008Packed 8 r0008Den 2560 128 8 := @join r0008Packed 8 r0008Den 2560 64 64 4 4 r0008S2560N64 r0008S2624N64
private theorem r0008S2304N256 : Budget r0008Packed 8 r0008Den 2304 256 16 := @join r0008Packed 8 r0008Den 2304 128 128 8 8 r0008S2304N128 r0008S2432N128
private theorem r0008S2560N148 : Budget r0008Packed 8 r0008Den 2560 148 9 := @join r0008Packed 8 r0008Den 2560 128 20 8 1 r0008S2560N128 r0008S2688N20
private theorem r0008S2304N404 : Budget r0008Packed 8 r0008Den 2304 404 25 := @join r0008Packed 8 r0008Den 2304 256 148 16 9 r0008S2304N256 r0008S2560N148
theorem r0008Part3 : Budget r0008Packed 8 r0008Den 2304 404 25 := r0008S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
