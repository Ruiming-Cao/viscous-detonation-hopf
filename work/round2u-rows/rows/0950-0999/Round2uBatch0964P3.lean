import Round2uBatch0964Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0964G144 : Budget r0964Packed 964 r0964Den 2304 16 1 := by decide +kernel
private theorem r0964G145 : Budget r0964Packed 964 r0964Den 2320 16 1 := by decide +kernel
private theorem r0964G146 : Budget r0964Packed 964 r0964Den 2336 16 1 := by decide +kernel
private theorem r0964G147 : Budget r0964Packed 964 r0964Den 2352 16 1 := by decide +kernel
private theorem r0964G148 : Budget r0964Packed 964 r0964Den 2368 16 1 := by decide +kernel
private theorem r0964G149 : Budget r0964Packed 964 r0964Den 2384 16 1 := by decide +kernel
private theorem r0964G150 : Budget r0964Packed 964 r0964Den 2400 16 1 := by decide +kernel
private theorem r0964G151 : Budget r0964Packed 964 r0964Den 2416 16 1 := by decide +kernel
private theorem r0964G152 : Budget r0964Packed 964 r0964Den 2432 16 1 := by decide +kernel
private theorem r0964G153 : Budget r0964Packed 964 r0964Den 2448 16 1 := by decide +kernel
private theorem r0964G154 : Budget r0964Packed 964 r0964Den 2464 16 1 := by decide +kernel
private theorem r0964G155 : Budget r0964Packed 964 r0964Den 2480 16 1 := by decide +kernel
private theorem r0964G156 : Budget r0964Packed 964 r0964Den 2496 16 1 := by decide +kernel
private theorem r0964G157 : Budget r0964Packed 964 r0964Den 2512 16 1 := by decide +kernel
private theorem r0964G158 : Budget r0964Packed 964 r0964Den 2528 16 1 := by decide +kernel
private theorem r0964G159 : Budget r0964Packed 964 r0964Den 2544 16 1 := by decide +kernel
private theorem r0964G160 : Budget r0964Packed 964 r0964Den 2560 16 1 := by decide +kernel
private theorem r0964G161 : Budget r0964Packed 964 r0964Den 2576 16 1 := by decide +kernel
private theorem r0964G162 : Budget r0964Packed 964 r0964Den 2592 16 1 := by decide +kernel
private theorem r0964G163 : Budget r0964Packed 964 r0964Den 2608 16 1 := by decide +kernel
private theorem r0964G164 : Budget r0964Packed 964 r0964Den 2624 16 1 := by decide +kernel
private theorem r0964G165 : Budget r0964Packed 964 r0964Den 2640 16 1 := by decide +kernel
private theorem r0964G166 : Budget r0964Packed 964 r0964Den 2656 16 1 := by decide +kernel
private theorem r0964G167 : Budget r0964Packed 964 r0964Den 2672 16 1 := by decide +kernel
private theorem r0964G168 : Budget r0964Packed 964 r0964Den 2688 16 1 := by decide +kernel
private theorem r0964G169 : Budget r0964Packed 964 r0964Den 2704 4 0 := by decide +kernel
private theorem r0964S2304N32 : Budget r0964Packed 964 r0964Den 2304 32 2 := @join r0964Packed 964 r0964Den 2304 16 16 1 1 r0964G144 r0964G145
private theorem r0964S2336N32 : Budget r0964Packed 964 r0964Den 2336 32 2 := @join r0964Packed 964 r0964Den 2336 16 16 1 1 r0964G146 r0964G147
private theorem r0964S2368N32 : Budget r0964Packed 964 r0964Den 2368 32 2 := @join r0964Packed 964 r0964Den 2368 16 16 1 1 r0964G148 r0964G149
private theorem r0964S2400N32 : Budget r0964Packed 964 r0964Den 2400 32 2 := @join r0964Packed 964 r0964Den 2400 16 16 1 1 r0964G150 r0964G151
private theorem r0964S2432N32 : Budget r0964Packed 964 r0964Den 2432 32 2 := @join r0964Packed 964 r0964Den 2432 16 16 1 1 r0964G152 r0964G153
private theorem r0964S2464N32 : Budget r0964Packed 964 r0964Den 2464 32 2 := @join r0964Packed 964 r0964Den 2464 16 16 1 1 r0964G154 r0964G155
private theorem r0964S2496N32 : Budget r0964Packed 964 r0964Den 2496 32 2 := @join r0964Packed 964 r0964Den 2496 16 16 1 1 r0964G156 r0964G157
private theorem r0964S2528N32 : Budget r0964Packed 964 r0964Den 2528 32 2 := @join r0964Packed 964 r0964Den 2528 16 16 1 1 r0964G158 r0964G159
private theorem r0964S2560N32 : Budget r0964Packed 964 r0964Den 2560 32 2 := @join r0964Packed 964 r0964Den 2560 16 16 1 1 r0964G160 r0964G161
private theorem r0964S2592N32 : Budget r0964Packed 964 r0964Den 2592 32 2 := @join r0964Packed 964 r0964Den 2592 16 16 1 1 r0964G162 r0964G163
private theorem r0964S2624N32 : Budget r0964Packed 964 r0964Den 2624 32 2 := @join r0964Packed 964 r0964Den 2624 16 16 1 1 r0964G164 r0964G165
private theorem r0964S2656N32 : Budget r0964Packed 964 r0964Den 2656 32 2 := @join r0964Packed 964 r0964Den 2656 16 16 1 1 r0964G166 r0964G167
private theorem r0964S2688N20 : Budget r0964Packed 964 r0964Den 2688 20 1 := @join r0964Packed 964 r0964Den 2688 16 4 1 0 r0964G168 r0964G169
private theorem r0964S2304N64 : Budget r0964Packed 964 r0964Den 2304 64 4 := @join r0964Packed 964 r0964Den 2304 32 32 2 2 r0964S2304N32 r0964S2336N32
private theorem r0964S2368N64 : Budget r0964Packed 964 r0964Den 2368 64 4 := @join r0964Packed 964 r0964Den 2368 32 32 2 2 r0964S2368N32 r0964S2400N32
private theorem r0964S2432N64 : Budget r0964Packed 964 r0964Den 2432 64 4 := @join r0964Packed 964 r0964Den 2432 32 32 2 2 r0964S2432N32 r0964S2464N32
private theorem r0964S2496N64 : Budget r0964Packed 964 r0964Den 2496 64 4 := @join r0964Packed 964 r0964Den 2496 32 32 2 2 r0964S2496N32 r0964S2528N32
private theorem r0964S2560N64 : Budget r0964Packed 964 r0964Den 2560 64 4 := @join r0964Packed 964 r0964Den 2560 32 32 2 2 r0964S2560N32 r0964S2592N32
private theorem r0964S2624N64 : Budget r0964Packed 964 r0964Den 2624 64 4 := @join r0964Packed 964 r0964Den 2624 32 32 2 2 r0964S2624N32 r0964S2656N32
private theorem r0964S2304N128 : Budget r0964Packed 964 r0964Den 2304 128 8 := @join r0964Packed 964 r0964Den 2304 64 64 4 4 r0964S2304N64 r0964S2368N64
private theorem r0964S2432N128 : Budget r0964Packed 964 r0964Den 2432 128 8 := @join r0964Packed 964 r0964Den 2432 64 64 4 4 r0964S2432N64 r0964S2496N64
private theorem r0964S2560N128 : Budget r0964Packed 964 r0964Den 2560 128 8 := @join r0964Packed 964 r0964Den 2560 64 64 4 4 r0964S2560N64 r0964S2624N64
private theorem r0964S2304N256 : Budget r0964Packed 964 r0964Den 2304 256 16 := @join r0964Packed 964 r0964Den 2304 128 128 8 8 r0964S2304N128 r0964S2432N128
private theorem r0964S2560N148 : Budget r0964Packed 964 r0964Den 2560 148 9 := @join r0964Packed 964 r0964Den 2560 128 20 8 1 r0964S2560N128 r0964S2688N20
private theorem r0964S2304N404 : Budget r0964Packed 964 r0964Den 2304 404 25 := @join r0964Packed 964 r0964Den 2304 256 148 16 9 r0964S2304N256 r0964S2560N148
theorem r0964Part3 : Budget r0964Packed 964 r0964Den 2304 404 25 := r0964S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
