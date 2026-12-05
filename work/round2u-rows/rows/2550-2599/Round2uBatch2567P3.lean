import Round2uBatch2567Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2567G144 : Budget r2567Packed 2567 r2567Den 2304 16 1 := by decide +kernel
private theorem r2567G145 : Budget r2567Packed 2567 r2567Den 2320 16 1 := by decide +kernel
private theorem r2567G146 : Budget r2567Packed 2567 r2567Den 2336 16 1 := by decide +kernel
private theorem r2567G147 : Budget r2567Packed 2567 r2567Den 2352 16 1 := by decide +kernel
private theorem r2567G148 : Budget r2567Packed 2567 r2567Den 2368 16 1 := by decide +kernel
private theorem r2567G149 : Budget r2567Packed 2567 r2567Den 2384 16 4 := by decide +kernel
private theorem r2567G150 : Budget r2567Packed 2567 r2567Den 2400 16 4 := by decide +kernel
private theorem r2567G151 : Budget r2567Packed 2567 r2567Den 2416 16 2 := by decide +kernel
private theorem r2567G152 : Budget r2567Packed 2567 r2567Den 2432 16 2 := by decide +kernel
private theorem r2567G153 : Budget r2567Packed 2567 r2567Den 2448 16 3 := by decide +kernel
private theorem r2567G154 : Budget r2567Packed 2567 r2567Den 2464 16 4 := by decide +kernel
private theorem r2567G155 : Budget r2567Packed 2567 r2567Den 2480 16 4 := by decide +kernel
private theorem r2567G156 : Budget r2567Packed 2567 r2567Den 2496 16 9 := by decide +kernel
private theorem r2567G157 : Budget r2567Packed 2567 r2567Den 2512 16 32 := by decide +kernel
private theorem r2567G158 : Budget r2567Packed 2567 r2567Den 2528 16 67 := by decide +kernel
private theorem r2567G159 : Budget r2567Packed 2567 r2567Den 2544 16 147 := by decide +kernel
private theorem r2567G160 : Budget r2567Packed 2567 r2567Den 2560 16 114 := by decide +kernel
private theorem r2567G161 : Budget r2567Packed 2567 r2567Den 2576 16 5 := by decide +kernel
private theorem r2567G162 : Budget r2567Packed 2567 r2567Den 2592 16 5 := by decide +kernel
private theorem r2567G163 : Budget r2567Packed 2567 r2567Den 2608 16 8 := by decide +kernel
private theorem r2567G164 : Budget r2567Packed 2567 r2567Den 2624 16 8 := by decide +kernel
private theorem r2567G165 : Budget r2567Packed 2567 r2567Den 2640 16 13 := by decide +kernel
private theorem r2567G166 : Budget r2567Packed 2567 r2567Den 2656 16 14 := by decide +kernel
private theorem r2567G167 : Budget r2567Packed 2567 r2567Den 2672 16 14 := by decide +kernel
private theorem r2567G168 : Budget r2567Packed 2567 r2567Den 2688 16 1 := by decide +kernel
private theorem r2567G169 : Budget r2567Packed 2567 r2567Den 2704 4 0 := by decide +kernel
private theorem r2567S2304N32 : Budget r2567Packed 2567 r2567Den 2304 32 2 := @join r2567Packed 2567 r2567Den 2304 16 16 1 1 r2567G144 r2567G145
private theorem r2567S2336N32 : Budget r2567Packed 2567 r2567Den 2336 32 2 := @join r2567Packed 2567 r2567Den 2336 16 16 1 1 r2567G146 r2567G147
private theorem r2567S2368N32 : Budget r2567Packed 2567 r2567Den 2368 32 5 := @join r2567Packed 2567 r2567Den 2368 16 16 1 4 r2567G148 r2567G149
private theorem r2567S2400N32 : Budget r2567Packed 2567 r2567Den 2400 32 6 := @join r2567Packed 2567 r2567Den 2400 16 16 4 2 r2567G150 r2567G151
private theorem r2567S2432N32 : Budget r2567Packed 2567 r2567Den 2432 32 5 := @join r2567Packed 2567 r2567Den 2432 16 16 2 3 r2567G152 r2567G153
private theorem r2567S2464N32 : Budget r2567Packed 2567 r2567Den 2464 32 8 := @join r2567Packed 2567 r2567Den 2464 16 16 4 4 r2567G154 r2567G155
private theorem r2567S2496N32 : Budget r2567Packed 2567 r2567Den 2496 32 41 := @join r2567Packed 2567 r2567Den 2496 16 16 9 32 r2567G156 r2567G157
private theorem r2567S2528N32 : Budget r2567Packed 2567 r2567Den 2528 32 214 := @join r2567Packed 2567 r2567Den 2528 16 16 67 147 r2567G158 r2567G159
private theorem r2567S2560N32 : Budget r2567Packed 2567 r2567Den 2560 32 119 := @join r2567Packed 2567 r2567Den 2560 16 16 114 5 r2567G160 r2567G161
private theorem r2567S2592N32 : Budget r2567Packed 2567 r2567Den 2592 32 13 := @join r2567Packed 2567 r2567Den 2592 16 16 5 8 r2567G162 r2567G163
private theorem r2567S2624N32 : Budget r2567Packed 2567 r2567Den 2624 32 21 := @join r2567Packed 2567 r2567Den 2624 16 16 8 13 r2567G164 r2567G165
private theorem r2567S2656N32 : Budget r2567Packed 2567 r2567Den 2656 32 28 := @join r2567Packed 2567 r2567Den 2656 16 16 14 14 r2567G166 r2567G167
private theorem r2567S2688N20 : Budget r2567Packed 2567 r2567Den 2688 20 1 := @join r2567Packed 2567 r2567Den 2688 16 4 1 0 r2567G168 r2567G169
private theorem r2567S2304N64 : Budget r2567Packed 2567 r2567Den 2304 64 4 := @join r2567Packed 2567 r2567Den 2304 32 32 2 2 r2567S2304N32 r2567S2336N32
private theorem r2567S2368N64 : Budget r2567Packed 2567 r2567Den 2368 64 11 := @join r2567Packed 2567 r2567Den 2368 32 32 5 6 r2567S2368N32 r2567S2400N32
private theorem r2567S2432N64 : Budget r2567Packed 2567 r2567Den 2432 64 13 := @join r2567Packed 2567 r2567Den 2432 32 32 5 8 r2567S2432N32 r2567S2464N32
private theorem r2567S2496N64 : Budget r2567Packed 2567 r2567Den 2496 64 255 := @join r2567Packed 2567 r2567Den 2496 32 32 41 214 r2567S2496N32 r2567S2528N32
private theorem r2567S2560N64 : Budget r2567Packed 2567 r2567Den 2560 64 132 := @join r2567Packed 2567 r2567Den 2560 32 32 119 13 r2567S2560N32 r2567S2592N32
private theorem r2567S2624N64 : Budget r2567Packed 2567 r2567Den 2624 64 49 := @join r2567Packed 2567 r2567Den 2624 32 32 21 28 r2567S2624N32 r2567S2656N32
private theorem r2567S2304N128 : Budget r2567Packed 2567 r2567Den 2304 128 15 := @join r2567Packed 2567 r2567Den 2304 64 64 4 11 r2567S2304N64 r2567S2368N64
private theorem r2567S2432N128 : Budget r2567Packed 2567 r2567Den 2432 128 268 := @join r2567Packed 2567 r2567Den 2432 64 64 13 255 r2567S2432N64 r2567S2496N64
private theorem r2567S2560N128 : Budget r2567Packed 2567 r2567Den 2560 128 181 := @join r2567Packed 2567 r2567Den 2560 64 64 132 49 r2567S2560N64 r2567S2624N64
private theorem r2567S2304N256 : Budget r2567Packed 2567 r2567Den 2304 256 283 := @join r2567Packed 2567 r2567Den 2304 128 128 15 268 r2567S2304N128 r2567S2432N128
private theorem r2567S2560N148 : Budget r2567Packed 2567 r2567Den 2560 148 182 := @join r2567Packed 2567 r2567Den 2560 128 20 181 1 r2567S2560N128 r2567S2688N20
private theorem r2567S2304N404 : Budget r2567Packed 2567 r2567Den 2304 404 465 := @join r2567Packed 2567 r2567Den 2304 256 148 283 182 r2567S2304N256 r2567S2560N148
theorem r2567Part3 : Budget r2567Packed 2567 r2567Den 2304 404 465 := r2567S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
