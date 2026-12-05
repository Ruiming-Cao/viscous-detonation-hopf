import Round2uBatch2627Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2627G144 : Budget r2627Packed 2627 r2627Den 2304 16 1 := by decide +kernel
private theorem r2627G145 : Budget r2627Packed 2627 r2627Den 2320 16 1 := by decide +kernel
private theorem r2627G146 : Budget r2627Packed 2627 r2627Den 2336 16 1 := by decide +kernel
private theorem r2627G147 : Budget r2627Packed 2627 r2627Den 2352 16 1 := by decide +kernel
private theorem r2627G148 : Budget r2627Packed 2627 r2627Den 2368 16 1 := by decide +kernel
private theorem r2627G149 : Budget r2627Packed 2627 r2627Den 2384 16 22 := by decide +kernel
private theorem r2627G150 : Budget r2627Packed 2627 r2627Den 2400 16 19 := by decide +kernel
private theorem r2627G151 : Budget r2627Packed 2627 r2627Den 2416 16 16 := by decide +kernel
private theorem r2627G152 : Budget r2627Packed 2627 r2627Den 2432 16 13 := by decide +kernel
private theorem r2627G153 : Budget r2627Packed 2627 r2627Den 2448 16 7 := by decide +kernel
private theorem r2627G154 : Budget r2627Packed 2627 r2627Den 2464 16 4 := by decide +kernel
private theorem r2627G155 : Budget r2627Packed 2627 r2627Den 2480 16 11 := by decide +kernel
private theorem r2627G156 : Budget r2627Packed 2627 r2627Den 2496 16 7 := by decide +kernel
private theorem r2627G157 : Budget r2627Packed 2627 r2627Den 2512 16 14 := by decide +kernel
private theorem r2627G158 : Budget r2627Packed 2627 r2627Den 2528 16 6 := by decide +kernel
private theorem r2627G159 : Budget r2627Packed 2627 r2627Den 2544 16 38 := by decide +kernel
private theorem r2627G160 : Budget r2627Packed 2627 r2627Den 2560 16 67 := by decide +kernel
private theorem r2627G161 : Budget r2627Packed 2627 r2627Den 2576 16 39 := by decide +kernel
private theorem r2627G162 : Budget r2627Packed 2627 r2627Den 2592 16 172 := by decide +kernel
private theorem r2627G163 : Budget r2627Packed 2627 r2627Den 2608 16 136 := by decide +kernel
private theorem r2627G164 : Budget r2627Packed 2627 r2627Den 2624 16 72 := by decide +kernel
private theorem r2627G165 : Budget r2627Packed 2627 r2627Den 2640 16 110 := by decide +kernel
private theorem r2627G166 : Budget r2627Packed 2627 r2627Den 2656 16 55 := by decide +kernel
private theorem r2627G167 : Budget r2627Packed 2627 r2627Den 2672 16 64 := by decide +kernel
private theorem r2627G168 : Budget r2627Packed 2627 r2627Den 2688 16 2 := by decide +kernel
private theorem r2627G169 : Budget r2627Packed 2627 r2627Den 2704 4 0 := by decide +kernel
private theorem r2627S2304N32 : Budget r2627Packed 2627 r2627Den 2304 32 2 := @join r2627Packed 2627 r2627Den 2304 16 16 1 1 r2627G144 r2627G145
private theorem r2627S2336N32 : Budget r2627Packed 2627 r2627Den 2336 32 2 := @join r2627Packed 2627 r2627Den 2336 16 16 1 1 r2627G146 r2627G147
private theorem r2627S2368N32 : Budget r2627Packed 2627 r2627Den 2368 32 23 := @join r2627Packed 2627 r2627Den 2368 16 16 1 22 r2627G148 r2627G149
private theorem r2627S2400N32 : Budget r2627Packed 2627 r2627Den 2400 32 35 := @join r2627Packed 2627 r2627Den 2400 16 16 19 16 r2627G150 r2627G151
private theorem r2627S2432N32 : Budget r2627Packed 2627 r2627Den 2432 32 20 := @join r2627Packed 2627 r2627Den 2432 16 16 13 7 r2627G152 r2627G153
private theorem r2627S2464N32 : Budget r2627Packed 2627 r2627Den 2464 32 15 := @join r2627Packed 2627 r2627Den 2464 16 16 4 11 r2627G154 r2627G155
private theorem r2627S2496N32 : Budget r2627Packed 2627 r2627Den 2496 32 21 := @join r2627Packed 2627 r2627Den 2496 16 16 7 14 r2627G156 r2627G157
private theorem r2627S2528N32 : Budget r2627Packed 2627 r2627Den 2528 32 44 := @join r2627Packed 2627 r2627Den 2528 16 16 6 38 r2627G158 r2627G159
private theorem r2627S2560N32 : Budget r2627Packed 2627 r2627Den 2560 32 106 := @join r2627Packed 2627 r2627Den 2560 16 16 67 39 r2627G160 r2627G161
private theorem r2627S2592N32 : Budget r2627Packed 2627 r2627Den 2592 32 308 := @join r2627Packed 2627 r2627Den 2592 16 16 172 136 r2627G162 r2627G163
private theorem r2627S2624N32 : Budget r2627Packed 2627 r2627Den 2624 32 182 := @join r2627Packed 2627 r2627Den 2624 16 16 72 110 r2627G164 r2627G165
private theorem r2627S2656N32 : Budget r2627Packed 2627 r2627Den 2656 32 119 := @join r2627Packed 2627 r2627Den 2656 16 16 55 64 r2627G166 r2627G167
private theorem r2627S2688N20 : Budget r2627Packed 2627 r2627Den 2688 20 2 := @join r2627Packed 2627 r2627Den 2688 16 4 2 0 r2627G168 r2627G169
private theorem r2627S2304N64 : Budget r2627Packed 2627 r2627Den 2304 64 4 := @join r2627Packed 2627 r2627Den 2304 32 32 2 2 r2627S2304N32 r2627S2336N32
private theorem r2627S2368N64 : Budget r2627Packed 2627 r2627Den 2368 64 58 := @join r2627Packed 2627 r2627Den 2368 32 32 23 35 r2627S2368N32 r2627S2400N32
private theorem r2627S2432N64 : Budget r2627Packed 2627 r2627Den 2432 64 35 := @join r2627Packed 2627 r2627Den 2432 32 32 20 15 r2627S2432N32 r2627S2464N32
private theorem r2627S2496N64 : Budget r2627Packed 2627 r2627Den 2496 64 65 := @join r2627Packed 2627 r2627Den 2496 32 32 21 44 r2627S2496N32 r2627S2528N32
private theorem r2627S2560N64 : Budget r2627Packed 2627 r2627Den 2560 64 414 := @join r2627Packed 2627 r2627Den 2560 32 32 106 308 r2627S2560N32 r2627S2592N32
private theorem r2627S2624N64 : Budget r2627Packed 2627 r2627Den 2624 64 301 := @join r2627Packed 2627 r2627Den 2624 32 32 182 119 r2627S2624N32 r2627S2656N32
private theorem r2627S2304N128 : Budget r2627Packed 2627 r2627Den 2304 128 62 := @join r2627Packed 2627 r2627Den 2304 64 64 4 58 r2627S2304N64 r2627S2368N64
private theorem r2627S2432N128 : Budget r2627Packed 2627 r2627Den 2432 128 100 := @join r2627Packed 2627 r2627Den 2432 64 64 35 65 r2627S2432N64 r2627S2496N64
private theorem r2627S2560N128 : Budget r2627Packed 2627 r2627Den 2560 128 715 := @join r2627Packed 2627 r2627Den 2560 64 64 414 301 r2627S2560N64 r2627S2624N64
private theorem r2627S2304N256 : Budget r2627Packed 2627 r2627Den 2304 256 162 := @join r2627Packed 2627 r2627Den 2304 128 128 62 100 r2627S2304N128 r2627S2432N128
private theorem r2627S2560N148 : Budget r2627Packed 2627 r2627Den 2560 148 717 := @join r2627Packed 2627 r2627Den 2560 128 20 715 2 r2627S2560N128 r2627S2688N20
private theorem r2627S2304N404 : Budget r2627Packed 2627 r2627Den 2304 404 879 := @join r2627Packed 2627 r2627Den 2304 256 148 162 717 r2627S2304N256 r2627S2560N148
theorem r2627Part3 : Budget r2627Packed 2627 r2627Den 2304 404 879 := r2627S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
