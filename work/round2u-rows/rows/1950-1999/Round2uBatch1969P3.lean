import Round2uBatch1969Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1969G144 : Budget r1969Packed 1969 r1969Den 2304 16 1 := by decide +kernel
private theorem r1969G145 : Budget r1969Packed 1969 r1969Den 2320 16 1 := by decide +kernel
private theorem r1969G146 : Budget r1969Packed 1969 r1969Den 2336 16 1 := by decide +kernel
private theorem r1969G147 : Budget r1969Packed 1969 r1969Den 2352 16 1 := by decide +kernel
private theorem r1969G148 : Budget r1969Packed 1969 r1969Den 2368 16 1 := by decide +kernel
private theorem r1969G149 : Budget r1969Packed 1969 r1969Den 2384 16 1 := by decide +kernel
private theorem r1969G150 : Budget r1969Packed 1969 r1969Den 2400 16 1 := by decide +kernel
private theorem r1969G151 : Budget r1969Packed 1969 r1969Den 2416 16 1 := by decide +kernel
private theorem r1969G152 : Budget r1969Packed 1969 r1969Den 2432 16 1 := by decide +kernel
private theorem r1969G153 : Budget r1969Packed 1969 r1969Den 2448 16 1 := by decide +kernel
private theorem r1969G154 : Budget r1969Packed 1969 r1969Den 2464 16 1 := by decide +kernel
private theorem r1969G155 : Budget r1969Packed 1969 r1969Den 2480 16 1 := by decide +kernel
private theorem r1969G156 : Budget r1969Packed 1969 r1969Den 2496 16 1 := by decide +kernel
private theorem r1969G157 : Budget r1969Packed 1969 r1969Den 2512 16 1 := by decide +kernel
private theorem r1969G158 : Budget r1969Packed 1969 r1969Den 2528 16 1 := by decide +kernel
private theorem r1969G159 : Budget r1969Packed 1969 r1969Den 2544 16 1 := by decide +kernel
private theorem r1969G160 : Budget r1969Packed 1969 r1969Den 2560 16 1 := by decide +kernel
private theorem r1969G161 : Budget r1969Packed 1969 r1969Den 2576 16 1 := by decide +kernel
private theorem r1969G162 : Budget r1969Packed 1969 r1969Den 2592 16 1 := by decide +kernel
private theorem r1969G163 : Budget r1969Packed 1969 r1969Den 2608 16 1 := by decide +kernel
private theorem r1969G164 : Budget r1969Packed 1969 r1969Den 2624 16 1 := by decide +kernel
private theorem r1969G165 : Budget r1969Packed 1969 r1969Den 2640 16 1 := by decide +kernel
private theorem r1969G166 : Budget r1969Packed 1969 r1969Den 2656 16 1 := by decide +kernel
private theorem r1969G167 : Budget r1969Packed 1969 r1969Den 2672 16 1 := by decide +kernel
private theorem r1969G168 : Budget r1969Packed 1969 r1969Den 2688 16 1 := by decide +kernel
private theorem r1969G169 : Budget r1969Packed 1969 r1969Den 2704 4 0 := by decide +kernel
private theorem r1969S2304N32 : Budget r1969Packed 1969 r1969Den 2304 32 2 := @join r1969Packed 1969 r1969Den 2304 16 16 1 1 r1969G144 r1969G145
private theorem r1969S2336N32 : Budget r1969Packed 1969 r1969Den 2336 32 2 := @join r1969Packed 1969 r1969Den 2336 16 16 1 1 r1969G146 r1969G147
private theorem r1969S2368N32 : Budget r1969Packed 1969 r1969Den 2368 32 2 := @join r1969Packed 1969 r1969Den 2368 16 16 1 1 r1969G148 r1969G149
private theorem r1969S2400N32 : Budget r1969Packed 1969 r1969Den 2400 32 2 := @join r1969Packed 1969 r1969Den 2400 16 16 1 1 r1969G150 r1969G151
private theorem r1969S2432N32 : Budget r1969Packed 1969 r1969Den 2432 32 2 := @join r1969Packed 1969 r1969Den 2432 16 16 1 1 r1969G152 r1969G153
private theorem r1969S2464N32 : Budget r1969Packed 1969 r1969Den 2464 32 2 := @join r1969Packed 1969 r1969Den 2464 16 16 1 1 r1969G154 r1969G155
private theorem r1969S2496N32 : Budget r1969Packed 1969 r1969Den 2496 32 2 := @join r1969Packed 1969 r1969Den 2496 16 16 1 1 r1969G156 r1969G157
private theorem r1969S2528N32 : Budget r1969Packed 1969 r1969Den 2528 32 2 := @join r1969Packed 1969 r1969Den 2528 16 16 1 1 r1969G158 r1969G159
private theorem r1969S2560N32 : Budget r1969Packed 1969 r1969Den 2560 32 2 := @join r1969Packed 1969 r1969Den 2560 16 16 1 1 r1969G160 r1969G161
private theorem r1969S2592N32 : Budget r1969Packed 1969 r1969Den 2592 32 2 := @join r1969Packed 1969 r1969Den 2592 16 16 1 1 r1969G162 r1969G163
private theorem r1969S2624N32 : Budget r1969Packed 1969 r1969Den 2624 32 2 := @join r1969Packed 1969 r1969Den 2624 16 16 1 1 r1969G164 r1969G165
private theorem r1969S2656N32 : Budget r1969Packed 1969 r1969Den 2656 32 2 := @join r1969Packed 1969 r1969Den 2656 16 16 1 1 r1969G166 r1969G167
private theorem r1969S2688N20 : Budget r1969Packed 1969 r1969Den 2688 20 1 := @join r1969Packed 1969 r1969Den 2688 16 4 1 0 r1969G168 r1969G169
private theorem r1969S2304N64 : Budget r1969Packed 1969 r1969Den 2304 64 4 := @join r1969Packed 1969 r1969Den 2304 32 32 2 2 r1969S2304N32 r1969S2336N32
private theorem r1969S2368N64 : Budget r1969Packed 1969 r1969Den 2368 64 4 := @join r1969Packed 1969 r1969Den 2368 32 32 2 2 r1969S2368N32 r1969S2400N32
private theorem r1969S2432N64 : Budget r1969Packed 1969 r1969Den 2432 64 4 := @join r1969Packed 1969 r1969Den 2432 32 32 2 2 r1969S2432N32 r1969S2464N32
private theorem r1969S2496N64 : Budget r1969Packed 1969 r1969Den 2496 64 4 := @join r1969Packed 1969 r1969Den 2496 32 32 2 2 r1969S2496N32 r1969S2528N32
private theorem r1969S2560N64 : Budget r1969Packed 1969 r1969Den 2560 64 4 := @join r1969Packed 1969 r1969Den 2560 32 32 2 2 r1969S2560N32 r1969S2592N32
private theorem r1969S2624N64 : Budget r1969Packed 1969 r1969Den 2624 64 4 := @join r1969Packed 1969 r1969Den 2624 32 32 2 2 r1969S2624N32 r1969S2656N32
private theorem r1969S2304N128 : Budget r1969Packed 1969 r1969Den 2304 128 8 := @join r1969Packed 1969 r1969Den 2304 64 64 4 4 r1969S2304N64 r1969S2368N64
private theorem r1969S2432N128 : Budget r1969Packed 1969 r1969Den 2432 128 8 := @join r1969Packed 1969 r1969Den 2432 64 64 4 4 r1969S2432N64 r1969S2496N64
private theorem r1969S2560N128 : Budget r1969Packed 1969 r1969Den 2560 128 8 := @join r1969Packed 1969 r1969Den 2560 64 64 4 4 r1969S2560N64 r1969S2624N64
private theorem r1969S2304N256 : Budget r1969Packed 1969 r1969Den 2304 256 16 := @join r1969Packed 1969 r1969Den 2304 128 128 8 8 r1969S2304N128 r1969S2432N128
private theorem r1969S2560N148 : Budget r1969Packed 1969 r1969Den 2560 148 9 := @join r1969Packed 1969 r1969Den 2560 128 20 8 1 r1969S2560N128 r1969S2688N20
private theorem r1969S2304N404 : Budget r1969Packed 1969 r1969Den 2304 404 25 := @join r1969Packed 1969 r1969Den 2304 256 148 16 9 r1969S2304N256 r1969S2560N148
theorem r1969Part3 : Budget r1969Packed 1969 r1969Den 2304 404 25 := r1969S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
