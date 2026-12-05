import Round2uBatch0886Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0886G144 : Budget r0886Packed 886 r0886Den 2304 16 2 := by decide +kernel
private theorem r0886G145 : Budget r0886Packed 886 r0886Den 2320 16 1 := by decide +kernel
private theorem r0886G146 : Budget r0886Packed 886 r0886Den 2336 16 1 := by decide +kernel
private theorem r0886G147 : Budget r0886Packed 886 r0886Den 2352 16 1 := by decide +kernel
private theorem r0886G148 : Budget r0886Packed 886 r0886Den 2368 16 1 := by decide +kernel
private theorem r0886G149 : Budget r0886Packed 886 r0886Den 2384 16 1 := by decide +kernel
private theorem r0886G150 : Budget r0886Packed 886 r0886Den 2400 16 1 := by decide +kernel
private theorem r0886G151 : Budget r0886Packed 886 r0886Den 2416 16 1 := by decide +kernel
private theorem r0886G152 : Budget r0886Packed 886 r0886Den 2432 16 1 := by decide +kernel
private theorem r0886G153 : Budget r0886Packed 886 r0886Den 2448 16 1 := by decide +kernel
private theorem r0886G154 : Budget r0886Packed 886 r0886Den 2464 16 1 := by decide +kernel
private theorem r0886G155 : Budget r0886Packed 886 r0886Den 2480 16 1 := by decide +kernel
private theorem r0886G156 : Budget r0886Packed 886 r0886Den 2496 16 1 := by decide +kernel
private theorem r0886G157 : Budget r0886Packed 886 r0886Den 2512 16 1 := by decide +kernel
private theorem r0886G158 : Budget r0886Packed 886 r0886Den 2528 16 1 := by decide +kernel
private theorem r0886G159 : Budget r0886Packed 886 r0886Den 2544 16 1 := by decide +kernel
private theorem r0886G160 : Budget r0886Packed 886 r0886Den 2560 16 1 := by decide +kernel
private theorem r0886G161 : Budget r0886Packed 886 r0886Den 2576 16 1 := by decide +kernel
private theorem r0886G162 : Budget r0886Packed 886 r0886Den 2592 16 1 := by decide +kernel
private theorem r0886G163 : Budget r0886Packed 886 r0886Den 2608 16 1 := by decide +kernel
private theorem r0886G164 : Budget r0886Packed 886 r0886Den 2624 16 1 := by decide +kernel
private theorem r0886G165 : Budget r0886Packed 886 r0886Den 2640 16 1 := by decide +kernel
private theorem r0886G166 : Budget r0886Packed 886 r0886Den 2656 16 1 := by decide +kernel
private theorem r0886G167 : Budget r0886Packed 886 r0886Den 2672 16 1 := by decide +kernel
private theorem r0886G168 : Budget r0886Packed 886 r0886Den 2688 16 1 := by decide +kernel
private theorem r0886G169 : Budget r0886Packed 886 r0886Den 2704 4 0 := by decide +kernel
private theorem r0886S2304N32 : Budget r0886Packed 886 r0886Den 2304 32 3 := @join r0886Packed 886 r0886Den 2304 16 16 2 1 r0886G144 r0886G145
private theorem r0886S2336N32 : Budget r0886Packed 886 r0886Den 2336 32 2 := @join r0886Packed 886 r0886Den 2336 16 16 1 1 r0886G146 r0886G147
private theorem r0886S2368N32 : Budget r0886Packed 886 r0886Den 2368 32 2 := @join r0886Packed 886 r0886Den 2368 16 16 1 1 r0886G148 r0886G149
private theorem r0886S2400N32 : Budget r0886Packed 886 r0886Den 2400 32 2 := @join r0886Packed 886 r0886Den 2400 16 16 1 1 r0886G150 r0886G151
private theorem r0886S2432N32 : Budget r0886Packed 886 r0886Den 2432 32 2 := @join r0886Packed 886 r0886Den 2432 16 16 1 1 r0886G152 r0886G153
private theorem r0886S2464N32 : Budget r0886Packed 886 r0886Den 2464 32 2 := @join r0886Packed 886 r0886Den 2464 16 16 1 1 r0886G154 r0886G155
private theorem r0886S2496N32 : Budget r0886Packed 886 r0886Den 2496 32 2 := @join r0886Packed 886 r0886Den 2496 16 16 1 1 r0886G156 r0886G157
private theorem r0886S2528N32 : Budget r0886Packed 886 r0886Den 2528 32 2 := @join r0886Packed 886 r0886Den 2528 16 16 1 1 r0886G158 r0886G159
private theorem r0886S2560N32 : Budget r0886Packed 886 r0886Den 2560 32 2 := @join r0886Packed 886 r0886Den 2560 16 16 1 1 r0886G160 r0886G161
private theorem r0886S2592N32 : Budget r0886Packed 886 r0886Den 2592 32 2 := @join r0886Packed 886 r0886Den 2592 16 16 1 1 r0886G162 r0886G163
private theorem r0886S2624N32 : Budget r0886Packed 886 r0886Den 2624 32 2 := @join r0886Packed 886 r0886Den 2624 16 16 1 1 r0886G164 r0886G165
private theorem r0886S2656N32 : Budget r0886Packed 886 r0886Den 2656 32 2 := @join r0886Packed 886 r0886Den 2656 16 16 1 1 r0886G166 r0886G167
private theorem r0886S2688N20 : Budget r0886Packed 886 r0886Den 2688 20 1 := @join r0886Packed 886 r0886Den 2688 16 4 1 0 r0886G168 r0886G169
private theorem r0886S2304N64 : Budget r0886Packed 886 r0886Den 2304 64 5 := @join r0886Packed 886 r0886Den 2304 32 32 3 2 r0886S2304N32 r0886S2336N32
private theorem r0886S2368N64 : Budget r0886Packed 886 r0886Den 2368 64 4 := @join r0886Packed 886 r0886Den 2368 32 32 2 2 r0886S2368N32 r0886S2400N32
private theorem r0886S2432N64 : Budget r0886Packed 886 r0886Den 2432 64 4 := @join r0886Packed 886 r0886Den 2432 32 32 2 2 r0886S2432N32 r0886S2464N32
private theorem r0886S2496N64 : Budget r0886Packed 886 r0886Den 2496 64 4 := @join r0886Packed 886 r0886Den 2496 32 32 2 2 r0886S2496N32 r0886S2528N32
private theorem r0886S2560N64 : Budget r0886Packed 886 r0886Den 2560 64 4 := @join r0886Packed 886 r0886Den 2560 32 32 2 2 r0886S2560N32 r0886S2592N32
private theorem r0886S2624N64 : Budget r0886Packed 886 r0886Den 2624 64 4 := @join r0886Packed 886 r0886Den 2624 32 32 2 2 r0886S2624N32 r0886S2656N32
private theorem r0886S2304N128 : Budget r0886Packed 886 r0886Den 2304 128 9 := @join r0886Packed 886 r0886Den 2304 64 64 5 4 r0886S2304N64 r0886S2368N64
private theorem r0886S2432N128 : Budget r0886Packed 886 r0886Den 2432 128 8 := @join r0886Packed 886 r0886Den 2432 64 64 4 4 r0886S2432N64 r0886S2496N64
private theorem r0886S2560N128 : Budget r0886Packed 886 r0886Den 2560 128 8 := @join r0886Packed 886 r0886Den 2560 64 64 4 4 r0886S2560N64 r0886S2624N64
private theorem r0886S2304N256 : Budget r0886Packed 886 r0886Den 2304 256 17 := @join r0886Packed 886 r0886Den 2304 128 128 9 8 r0886S2304N128 r0886S2432N128
private theorem r0886S2560N148 : Budget r0886Packed 886 r0886Den 2560 148 9 := @join r0886Packed 886 r0886Den 2560 128 20 8 1 r0886S2560N128 r0886S2688N20
private theorem r0886S2304N404 : Budget r0886Packed 886 r0886Den 2304 404 26 := @join r0886Packed 886 r0886Den 2304 256 148 17 9 r0886S2304N256 r0886S2560N148
theorem r0886Part3 : Budget r0886Packed 886 r0886Den 2304 404 26 := r0886S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
