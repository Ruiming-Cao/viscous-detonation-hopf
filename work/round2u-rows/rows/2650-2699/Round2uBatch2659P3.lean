import Round2uBatch2659Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2659G144 : Budget r2659Packed 2659 r2659Den 2304 16 1 := by decide +kernel
private theorem r2659G145 : Budget r2659Packed 2659 r2659Den 2320 16 1 := by decide +kernel
private theorem r2659G146 : Budget r2659Packed 2659 r2659Den 2336 16 1 := by decide +kernel
private theorem r2659G147 : Budget r2659Packed 2659 r2659Den 2352 16 1 := by decide +kernel
private theorem r2659G148 : Budget r2659Packed 2659 r2659Den 2368 16 1 := by decide +kernel
private theorem r2659G149 : Budget r2659Packed 2659 r2659Den 2384 16 16 := by decide +kernel
private theorem r2659G150 : Budget r2659Packed 2659 r2659Den 2400 16 8 := by decide +kernel
private theorem r2659G151 : Budget r2659Packed 2659 r2659Den 2416 16 10 := by decide +kernel
private theorem r2659G152 : Budget r2659Packed 2659 r2659Den 2432 16 13 := by decide +kernel
private theorem r2659G153 : Budget r2659Packed 2659 r2659Den 2448 16 7 := by decide +kernel
private theorem r2659G154 : Budget r2659Packed 2659 r2659Den 2464 16 8 := by decide +kernel
private theorem r2659G155 : Budget r2659Packed 2659 r2659Den 2480 16 8 := by decide +kernel
private theorem r2659G156 : Budget r2659Packed 2659 r2659Den 2496 16 12 := by decide +kernel
private theorem r2659G157 : Budget r2659Packed 2659 r2659Den 2512 16 10 := by decide +kernel
private theorem r2659G158 : Budget r2659Packed 2659 r2659Den 2528 16 7 := by decide +kernel
private theorem r2659G159 : Budget r2659Packed 2659 r2659Den 2544 16 23 := by decide +kernel
private theorem r2659G160 : Budget r2659Packed 2659 r2659Den 2560 16 39 := by decide +kernel
private theorem r2659G161 : Budget r2659Packed 2659 r2659Den 2576 16 55 := by decide +kernel
private theorem r2659G162 : Budget r2659Packed 2659 r2659Den 2592 16 61 := by decide +kernel
private theorem r2659G163 : Budget r2659Packed 2659 r2659Den 2608 16 95 := by decide +kernel
private theorem r2659G164 : Budget r2659Packed 2659 r2659Den 2624 16 195 := by decide +kernel
private theorem r2659G165 : Budget r2659Packed 2659 r2659Den 2640 16 194 := by decide +kernel
private theorem r2659G166 : Budget r2659Packed 2659 r2659Den 2656 16 146 := by decide +kernel
private theorem r2659G167 : Budget r2659Packed 2659 r2659Den 2672 16 110 := by decide +kernel
private theorem r2659G168 : Budget r2659Packed 2659 r2659Den 2688 16 3 := by decide +kernel
private theorem r2659G169 : Budget r2659Packed 2659 r2659Den 2704 4 0 := by decide +kernel
private theorem r2659S2304N32 : Budget r2659Packed 2659 r2659Den 2304 32 2 := @join r2659Packed 2659 r2659Den 2304 16 16 1 1 r2659G144 r2659G145
private theorem r2659S2336N32 : Budget r2659Packed 2659 r2659Den 2336 32 2 := @join r2659Packed 2659 r2659Den 2336 16 16 1 1 r2659G146 r2659G147
private theorem r2659S2368N32 : Budget r2659Packed 2659 r2659Den 2368 32 17 := @join r2659Packed 2659 r2659Den 2368 16 16 1 16 r2659G148 r2659G149
private theorem r2659S2400N32 : Budget r2659Packed 2659 r2659Den 2400 32 18 := @join r2659Packed 2659 r2659Den 2400 16 16 8 10 r2659G150 r2659G151
private theorem r2659S2432N32 : Budget r2659Packed 2659 r2659Den 2432 32 20 := @join r2659Packed 2659 r2659Den 2432 16 16 13 7 r2659G152 r2659G153
private theorem r2659S2464N32 : Budget r2659Packed 2659 r2659Den 2464 32 16 := @join r2659Packed 2659 r2659Den 2464 16 16 8 8 r2659G154 r2659G155
private theorem r2659S2496N32 : Budget r2659Packed 2659 r2659Den 2496 32 22 := @join r2659Packed 2659 r2659Den 2496 16 16 12 10 r2659G156 r2659G157
private theorem r2659S2528N32 : Budget r2659Packed 2659 r2659Den 2528 32 30 := @join r2659Packed 2659 r2659Den 2528 16 16 7 23 r2659G158 r2659G159
private theorem r2659S2560N32 : Budget r2659Packed 2659 r2659Den 2560 32 94 := @join r2659Packed 2659 r2659Den 2560 16 16 39 55 r2659G160 r2659G161
private theorem r2659S2592N32 : Budget r2659Packed 2659 r2659Den 2592 32 156 := @join r2659Packed 2659 r2659Den 2592 16 16 61 95 r2659G162 r2659G163
private theorem r2659S2624N32 : Budget r2659Packed 2659 r2659Den 2624 32 389 := @join r2659Packed 2659 r2659Den 2624 16 16 195 194 r2659G164 r2659G165
private theorem r2659S2656N32 : Budget r2659Packed 2659 r2659Den 2656 32 256 := @join r2659Packed 2659 r2659Den 2656 16 16 146 110 r2659G166 r2659G167
private theorem r2659S2688N20 : Budget r2659Packed 2659 r2659Den 2688 20 3 := @join r2659Packed 2659 r2659Den 2688 16 4 3 0 r2659G168 r2659G169
private theorem r2659S2304N64 : Budget r2659Packed 2659 r2659Den 2304 64 4 := @join r2659Packed 2659 r2659Den 2304 32 32 2 2 r2659S2304N32 r2659S2336N32
private theorem r2659S2368N64 : Budget r2659Packed 2659 r2659Den 2368 64 35 := @join r2659Packed 2659 r2659Den 2368 32 32 17 18 r2659S2368N32 r2659S2400N32
private theorem r2659S2432N64 : Budget r2659Packed 2659 r2659Den 2432 64 36 := @join r2659Packed 2659 r2659Den 2432 32 32 20 16 r2659S2432N32 r2659S2464N32
private theorem r2659S2496N64 : Budget r2659Packed 2659 r2659Den 2496 64 52 := @join r2659Packed 2659 r2659Den 2496 32 32 22 30 r2659S2496N32 r2659S2528N32
private theorem r2659S2560N64 : Budget r2659Packed 2659 r2659Den 2560 64 250 := @join r2659Packed 2659 r2659Den 2560 32 32 94 156 r2659S2560N32 r2659S2592N32
private theorem r2659S2624N64 : Budget r2659Packed 2659 r2659Den 2624 64 645 := @join r2659Packed 2659 r2659Den 2624 32 32 389 256 r2659S2624N32 r2659S2656N32
private theorem r2659S2304N128 : Budget r2659Packed 2659 r2659Den 2304 128 39 := @join r2659Packed 2659 r2659Den 2304 64 64 4 35 r2659S2304N64 r2659S2368N64
private theorem r2659S2432N128 : Budget r2659Packed 2659 r2659Den 2432 128 88 := @join r2659Packed 2659 r2659Den 2432 64 64 36 52 r2659S2432N64 r2659S2496N64
private theorem r2659S2560N128 : Budget r2659Packed 2659 r2659Den 2560 128 895 := @join r2659Packed 2659 r2659Den 2560 64 64 250 645 r2659S2560N64 r2659S2624N64
private theorem r2659S2304N256 : Budget r2659Packed 2659 r2659Den 2304 256 127 := @join r2659Packed 2659 r2659Den 2304 128 128 39 88 r2659S2304N128 r2659S2432N128
private theorem r2659S2560N148 : Budget r2659Packed 2659 r2659Den 2560 148 898 := @join r2659Packed 2659 r2659Den 2560 128 20 895 3 r2659S2560N128 r2659S2688N20
private theorem r2659S2304N404 : Budget r2659Packed 2659 r2659Den 2304 404 1025 := @join r2659Packed 2659 r2659Den 2304 256 148 127 898 r2659S2304N256 r2659S2560N148
theorem r2659Part3 : Budget r2659Packed 2659 r2659Den 2304 404 1025 := r2659S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
