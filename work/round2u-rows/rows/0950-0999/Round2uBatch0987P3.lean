import Round2uBatch0987Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0987G144 : Budget r0987Packed 987 r0987Den 2304 16 1 := by decide +kernel
private theorem r0987G145 : Budget r0987Packed 987 r0987Den 2320 16 1 := by decide +kernel
private theorem r0987G146 : Budget r0987Packed 987 r0987Den 2336 16 1 := by decide +kernel
private theorem r0987G147 : Budget r0987Packed 987 r0987Den 2352 16 1 := by decide +kernel
private theorem r0987G148 : Budget r0987Packed 987 r0987Den 2368 16 1 := by decide +kernel
private theorem r0987G149 : Budget r0987Packed 987 r0987Den 2384 16 1 := by decide +kernel
private theorem r0987G150 : Budget r0987Packed 987 r0987Den 2400 16 1 := by decide +kernel
private theorem r0987G151 : Budget r0987Packed 987 r0987Den 2416 16 1 := by decide +kernel
private theorem r0987G152 : Budget r0987Packed 987 r0987Den 2432 16 1 := by decide +kernel
private theorem r0987G153 : Budget r0987Packed 987 r0987Den 2448 16 1 := by decide +kernel
private theorem r0987G154 : Budget r0987Packed 987 r0987Den 2464 16 1 := by decide +kernel
private theorem r0987G155 : Budget r0987Packed 987 r0987Den 2480 16 1 := by decide +kernel
private theorem r0987G156 : Budget r0987Packed 987 r0987Den 2496 16 1 := by decide +kernel
private theorem r0987G157 : Budget r0987Packed 987 r0987Den 2512 16 1 := by decide +kernel
private theorem r0987G158 : Budget r0987Packed 987 r0987Den 2528 16 1 := by decide +kernel
private theorem r0987G159 : Budget r0987Packed 987 r0987Den 2544 16 1 := by decide +kernel
private theorem r0987G160 : Budget r0987Packed 987 r0987Den 2560 16 1 := by decide +kernel
private theorem r0987G161 : Budget r0987Packed 987 r0987Den 2576 16 1 := by decide +kernel
private theorem r0987G162 : Budget r0987Packed 987 r0987Den 2592 16 1 := by decide +kernel
private theorem r0987G163 : Budget r0987Packed 987 r0987Den 2608 16 1 := by decide +kernel
private theorem r0987G164 : Budget r0987Packed 987 r0987Den 2624 16 1 := by decide +kernel
private theorem r0987G165 : Budget r0987Packed 987 r0987Den 2640 16 1 := by decide +kernel
private theorem r0987G166 : Budget r0987Packed 987 r0987Den 2656 16 1 := by decide +kernel
private theorem r0987G167 : Budget r0987Packed 987 r0987Den 2672 16 1 := by decide +kernel
private theorem r0987G168 : Budget r0987Packed 987 r0987Den 2688 16 1 := by decide +kernel
private theorem r0987G169 : Budget r0987Packed 987 r0987Den 2704 4 0 := by decide +kernel
private theorem r0987S2304N32 : Budget r0987Packed 987 r0987Den 2304 32 2 := @join r0987Packed 987 r0987Den 2304 16 16 1 1 r0987G144 r0987G145
private theorem r0987S2336N32 : Budget r0987Packed 987 r0987Den 2336 32 2 := @join r0987Packed 987 r0987Den 2336 16 16 1 1 r0987G146 r0987G147
private theorem r0987S2368N32 : Budget r0987Packed 987 r0987Den 2368 32 2 := @join r0987Packed 987 r0987Den 2368 16 16 1 1 r0987G148 r0987G149
private theorem r0987S2400N32 : Budget r0987Packed 987 r0987Den 2400 32 2 := @join r0987Packed 987 r0987Den 2400 16 16 1 1 r0987G150 r0987G151
private theorem r0987S2432N32 : Budget r0987Packed 987 r0987Den 2432 32 2 := @join r0987Packed 987 r0987Den 2432 16 16 1 1 r0987G152 r0987G153
private theorem r0987S2464N32 : Budget r0987Packed 987 r0987Den 2464 32 2 := @join r0987Packed 987 r0987Den 2464 16 16 1 1 r0987G154 r0987G155
private theorem r0987S2496N32 : Budget r0987Packed 987 r0987Den 2496 32 2 := @join r0987Packed 987 r0987Den 2496 16 16 1 1 r0987G156 r0987G157
private theorem r0987S2528N32 : Budget r0987Packed 987 r0987Den 2528 32 2 := @join r0987Packed 987 r0987Den 2528 16 16 1 1 r0987G158 r0987G159
private theorem r0987S2560N32 : Budget r0987Packed 987 r0987Den 2560 32 2 := @join r0987Packed 987 r0987Den 2560 16 16 1 1 r0987G160 r0987G161
private theorem r0987S2592N32 : Budget r0987Packed 987 r0987Den 2592 32 2 := @join r0987Packed 987 r0987Den 2592 16 16 1 1 r0987G162 r0987G163
private theorem r0987S2624N32 : Budget r0987Packed 987 r0987Den 2624 32 2 := @join r0987Packed 987 r0987Den 2624 16 16 1 1 r0987G164 r0987G165
private theorem r0987S2656N32 : Budget r0987Packed 987 r0987Den 2656 32 2 := @join r0987Packed 987 r0987Den 2656 16 16 1 1 r0987G166 r0987G167
private theorem r0987S2688N20 : Budget r0987Packed 987 r0987Den 2688 20 1 := @join r0987Packed 987 r0987Den 2688 16 4 1 0 r0987G168 r0987G169
private theorem r0987S2304N64 : Budget r0987Packed 987 r0987Den 2304 64 4 := @join r0987Packed 987 r0987Den 2304 32 32 2 2 r0987S2304N32 r0987S2336N32
private theorem r0987S2368N64 : Budget r0987Packed 987 r0987Den 2368 64 4 := @join r0987Packed 987 r0987Den 2368 32 32 2 2 r0987S2368N32 r0987S2400N32
private theorem r0987S2432N64 : Budget r0987Packed 987 r0987Den 2432 64 4 := @join r0987Packed 987 r0987Den 2432 32 32 2 2 r0987S2432N32 r0987S2464N32
private theorem r0987S2496N64 : Budget r0987Packed 987 r0987Den 2496 64 4 := @join r0987Packed 987 r0987Den 2496 32 32 2 2 r0987S2496N32 r0987S2528N32
private theorem r0987S2560N64 : Budget r0987Packed 987 r0987Den 2560 64 4 := @join r0987Packed 987 r0987Den 2560 32 32 2 2 r0987S2560N32 r0987S2592N32
private theorem r0987S2624N64 : Budget r0987Packed 987 r0987Den 2624 64 4 := @join r0987Packed 987 r0987Den 2624 32 32 2 2 r0987S2624N32 r0987S2656N32
private theorem r0987S2304N128 : Budget r0987Packed 987 r0987Den 2304 128 8 := @join r0987Packed 987 r0987Den 2304 64 64 4 4 r0987S2304N64 r0987S2368N64
private theorem r0987S2432N128 : Budget r0987Packed 987 r0987Den 2432 128 8 := @join r0987Packed 987 r0987Den 2432 64 64 4 4 r0987S2432N64 r0987S2496N64
private theorem r0987S2560N128 : Budget r0987Packed 987 r0987Den 2560 128 8 := @join r0987Packed 987 r0987Den 2560 64 64 4 4 r0987S2560N64 r0987S2624N64
private theorem r0987S2304N256 : Budget r0987Packed 987 r0987Den 2304 256 16 := @join r0987Packed 987 r0987Den 2304 128 128 8 8 r0987S2304N128 r0987S2432N128
private theorem r0987S2560N148 : Budget r0987Packed 987 r0987Den 2560 148 9 := @join r0987Packed 987 r0987Den 2560 128 20 8 1 r0987S2560N128 r0987S2688N20
private theorem r0987S2304N404 : Budget r0987Packed 987 r0987Den 2304 404 25 := @join r0987Packed 987 r0987Den 2304 256 148 16 9 r0987S2304N256 r0987S2560N148
theorem r0987Part3 : Budget r0987Packed 987 r0987Den 2304 404 25 := r0987S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
