import Round2uBatch2187Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2187G144 : Budget r2187Packed 2187 r2187Den 2304 16 1 := by decide +kernel
private theorem r2187G145 : Budget r2187Packed 2187 r2187Den 2320 16 1 := by decide +kernel
private theorem r2187G146 : Budget r2187Packed 2187 r2187Den 2336 16 1 := by decide +kernel
private theorem r2187G147 : Budget r2187Packed 2187 r2187Den 2352 16 1 := by decide +kernel
private theorem r2187G148 : Budget r2187Packed 2187 r2187Den 2368 16 1 := by decide +kernel
private theorem r2187G149 : Budget r2187Packed 2187 r2187Den 2384 16 1 := by decide +kernel
private theorem r2187G150 : Budget r2187Packed 2187 r2187Den 2400 16 1 := by decide +kernel
private theorem r2187G151 : Budget r2187Packed 2187 r2187Den 2416 16 1 := by decide +kernel
private theorem r2187G152 : Budget r2187Packed 2187 r2187Den 2432 16 1 := by decide +kernel
private theorem r2187G153 : Budget r2187Packed 2187 r2187Den 2448 16 1 := by decide +kernel
private theorem r2187G154 : Budget r2187Packed 2187 r2187Den 2464 16 1 := by decide +kernel
private theorem r2187G155 : Budget r2187Packed 2187 r2187Den 2480 16 1 := by decide +kernel
private theorem r2187G156 : Budget r2187Packed 2187 r2187Den 2496 16 1 := by decide +kernel
private theorem r2187G157 : Budget r2187Packed 2187 r2187Den 2512 16 1 := by decide +kernel
private theorem r2187G158 : Budget r2187Packed 2187 r2187Den 2528 16 1 := by decide +kernel
private theorem r2187G159 : Budget r2187Packed 2187 r2187Den 2544 16 1 := by decide +kernel
private theorem r2187G160 : Budget r2187Packed 2187 r2187Den 2560 16 1 := by decide +kernel
private theorem r2187G161 : Budget r2187Packed 2187 r2187Den 2576 16 1 := by decide +kernel
private theorem r2187G162 : Budget r2187Packed 2187 r2187Den 2592 16 1 := by decide +kernel
private theorem r2187G163 : Budget r2187Packed 2187 r2187Den 2608 16 1 := by decide +kernel
private theorem r2187G164 : Budget r2187Packed 2187 r2187Den 2624 16 1 := by decide +kernel
private theorem r2187G165 : Budget r2187Packed 2187 r2187Den 2640 16 1 := by decide +kernel
private theorem r2187G166 : Budget r2187Packed 2187 r2187Den 2656 16 1 := by decide +kernel
private theorem r2187G167 : Budget r2187Packed 2187 r2187Den 2672 16 1 := by decide +kernel
private theorem r2187G168 : Budget r2187Packed 2187 r2187Den 2688 16 1 := by decide +kernel
private theorem r2187G169 : Budget r2187Packed 2187 r2187Den 2704 4 0 := by decide +kernel
private theorem r2187S2304N32 : Budget r2187Packed 2187 r2187Den 2304 32 2 := @join r2187Packed 2187 r2187Den 2304 16 16 1 1 r2187G144 r2187G145
private theorem r2187S2336N32 : Budget r2187Packed 2187 r2187Den 2336 32 2 := @join r2187Packed 2187 r2187Den 2336 16 16 1 1 r2187G146 r2187G147
private theorem r2187S2368N32 : Budget r2187Packed 2187 r2187Den 2368 32 2 := @join r2187Packed 2187 r2187Den 2368 16 16 1 1 r2187G148 r2187G149
private theorem r2187S2400N32 : Budget r2187Packed 2187 r2187Den 2400 32 2 := @join r2187Packed 2187 r2187Den 2400 16 16 1 1 r2187G150 r2187G151
private theorem r2187S2432N32 : Budget r2187Packed 2187 r2187Den 2432 32 2 := @join r2187Packed 2187 r2187Den 2432 16 16 1 1 r2187G152 r2187G153
private theorem r2187S2464N32 : Budget r2187Packed 2187 r2187Den 2464 32 2 := @join r2187Packed 2187 r2187Den 2464 16 16 1 1 r2187G154 r2187G155
private theorem r2187S2496N32 : Budget r2187Packed 2187 r2187Den 2496 32 2 := @join r2187Packed 2187 r2187Den 2496 16 16 1 1 r2187G156 r2187G157
private theorem r2187S2528N32 : Budget r2187Packed 2187 r2187Den 2528 32 2 := @join r2187Packed 2187 r2187Den 2528 16 16 1 1 r2187G158 r2187G159
private theorem r2187S2560N32 : Budget r2187Packed 2187 r2187Den 2560 32 2 := @join r2187Packed 2187 r2187Den 2560 16 16 1 1 r2187G160 r2187G161
private theorem r2187S2592N32 : Budget r2187Packed 2187 r2187Den 2592 32 2 := @join r2187Packed 2187 r2187Den 2592 16 16 1 1 r2187G162 r2187G163
private theorem r2187S2624N32 : Budget r2187Packed 2187 r2187Den 2624 32 2 := @join r2187Packed 2187 r2187Den 2624 16 16 1 1 r2187G164 r2187G165
private theorem r2187S2656N32 : Budget r2187Packed 2187 r2187Den 2656 32 2 := @join r2187Packed 2187 r2187Den 2656 16 16 1 1 r2187G166 r2187G167
private theorem r2187S2688N20 : Budget r2187Packed 2187 r2187Den 2688 20 1 := @join r2187Packed 2187 r2187Den 2688 16 4 1 0 r2187G168 r2187G169
private theorem r2187S2304N64 : Budget r2187Packed 2187 r2187Den 2304 64 4 := @join r2187Packed 2187 r2187Den 2304 32 32 2 2 r2187S2304N32 r2187S2336N32
private theorem r2187S2368N64 : Budget r2187Packed 2187 r2187Den 2368 64 4 := @join r2187Packed 2187 r2187Den 2368 32 32 2 2 r2187S2368N32 r2187S2400N32
private theorem r2187S2432N64 : Budget r2187Packed 2187 r2187Den 2432 64 4 := @join r2187Packed 2187 r2187Den 2432 32 32 2 2 r2187S2432N32 r2187S2464N32
private theorem r2187S2496N64 : Budget r2187Packed 2187 r2187Den 2496 64 4 := @join r2187Packed 2187 r2187Den 2496 32 32 2 2 r2187S2496N32 r2187S2528N32
private theorem r2187S2560N64 : Budget r2187Packed 2187 r2187Den 2560 64 4 := @join r2187Packed 2187 r2187Den 2560 32 32 2 2 r2187S2560N32 r2187S2592N32
private theorem r2187S2624N64 : Budget r2187Packed 2187 r2187Den 2624 64 4 := @join r2187Packed 2187 r2187Den 2624 32 32 2 2 r2187S2624N32 r2187S2656N32
private theorem r2187S2304N128 : Budget r2187Packed 2187 r2187Den 2304 128 8 := @join r2187Packed 2187 r2187Den 2304 64 64 4 4 r2187S2304N64 r2187S2368N64
private theorem r2187S2432N128 : Budget r2187Packed 2187 r2187Den 2432 128 8 := @join r2187Packed 2187 r2187Den 2432 64 64 4 4 r2187S2432N64 r2187S2496N64
private theorem r2187S2560N128 : Budget r2187Packed 2187 r2187Den 2560 128 8 := @join r2187Packed 2187 r2187Den 2560 64 64 4 4 r2187S2560N64 r2187S2624N64
private theorem r2187S2304N256 : Budget r2187Packed 2187 r2187Den 2304 256 16 := @join r2187Packed 2187 r2187Den 2304 128 128 8 8 r2187S2304N128 r2187S2432N128
private theorem r2187S2560N148 : Budget r2187Packed 2187 r2187Den 2560 148 9 := @join r2187Packed 2187 r2187Den 2560 128 20 8 1 r2187S2560N128 r2187S2688N20
private theorem r2187S2304N404 : Budget r2187Packed 2187 r2187Den 2304 404 25 := @join r2187Packed 2187 r2187Den 2304 256 148 16 9 r2187S2304N256 r2187S2560N148
theorem r2187Part3 : Budget r2187Packed 2187 r2187Den 2304 404 25 := r2187S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
