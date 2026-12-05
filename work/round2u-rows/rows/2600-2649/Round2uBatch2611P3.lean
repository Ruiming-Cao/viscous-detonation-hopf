import Round2uBatch2611Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2611G144 : Budget r2611Packed 2611 r2611Den 2304 16 1 := by decide +kernel
private theorem r2611G145 : Budget r2611Packed 2611 r2611Den 2320 16 1 := by decide +kernel
private theorem r2611G146 : Budget r2611Packed 2611 r2611Den 2336 16 1 := by decide +kernel
private theorem r2611G147 : Budget r2611Packed 2611 r2611Den 2352 16 1 := by decide +kernel
private theorem r2611G148 : Budget r2611Packed 2611 r2611Den 2368 16 1 := by decide +kernel
private theorem r2611G149 : Budget r2611Packed 2611 r2611Den 2384 16 13 := by decide +kernel
private theorem r2611G150 : Budget r2611Packed 2611 r2611Den 2400 16 10 := by decide +kernel
private theorem r2611G151 : Budget r2611Packed 2611 r2611Den 2416 16 11 := by decide +kernel
private theorem r2611G152 : Budget r2611Packed 2611 r2611Den 2432 16 8 := by decide +kernel
private theorem r2611G153 : Budget r2611Packed 2611 r2611Den 2448 16 7 := by decide +kernel
private theorem r2611G154 : Budget r2611Packed 2611 r2611Den 2464 16 7 := by decide +kernel
private theorem r2611G155 : Budget r2611Packed 2611 r2611Den 2480 16 8 := by decide +kernel
private theorem r2611G156 : Budget r2611Packed 2611 r2611Den 2496 16 9 := by decide +kernel
private theorem r2611G157 : Budget r2611Packed 2611 r2611Den 2512 16 10 := by decide +kernel
private theorem r2611G158 : Budget r2611Packed 2611 r2611Den 2528 16 16 := by decide +kernel
private theorem r2611G159 : Budget r2611Packed 2611 r2611Den 2544 16 33 := by decide +kernel
private theorem r2611G160 : Budget r2611Packed 2611 r2611Den 2560 16 67 := by decide +kernel
private theorem r2611G161 : Budget r2611Packed 2611 r2611Den 2576 16 90 := by decide +kernel
private theorem r2611G162 : Budget r2611Packed 2611 r2611Den 2592 16 195 := by decide +kernel
private theorem r2611G163 : Budget r2611Packed 2611 r2611Den 2608 16 85 := by decide +kernel
private theorem r2611G164 : Budget r2611Packed 2611 r2611Den 2624 16 29 := by decide +kernel
private theorem r2611G165 : Budget r2611Packed 2611 r2611Den 2640 16 56 := by decide +kernel
private theorem r2611G166 : Budget r2611Packed 2611 r2611Den 2656 16 43 := by decide +kernel
private theorem r2611G167 : Budget r2611Packed 2611 r2611Den 2672 16 57 := by decide +kernel
private theorem r2611G168 : Budget r2611Packed 2611 r2611Den 2688 16 2 := by decide +kernel
private theorem r2611G169 : Budget r2611Packed 2611 r2611Den 2704 4 0 := by decide +kernel
private theorem r2611S2304N32 : Budget r2611Packed 2611 r2611Den 2304 32 2 := @join r2611Packed 2611 r2611Den 2304 16 16 1 1 r2611G144 r2611G145
private theorem r2611S2336N32 : Budget r2611Packed 2611 r2611Den 2336 32 2 := @join r2611Packed 2611 r2611Den 2336 16 16 1 1 r2611G146 r2611G147
private theorem r2611S2368N32 : Budget r2611Packed 2611 r2611Den 2368 32 14 := @join r2611Packed 2611 r2611Den 2368 16 16 1 13 r2611G148 r2611G149
private theorem r2611S2400N32 : Budget r2611Packed 2611 r2611Den 2400 32 21 := @join r2611Packed 2611 r2611Den 2400 16 16 10 11 r2611G150 r2611G151
private theorem r2611S2432N32 : Budget r2611Packed 2611 r2611Den 2432 32 15 := @join r2611Packed 2611 r2611Den 2432 16 16 8 7 r2611G152 r2611G153
private theorem r2611S2464N32 : Budget r2611Packed 2611 r2611Den 2464 32 15 := @join r2611Packed 2611 r2611Den 2464 16 16 7 8 r2611G154 r2611G155
private theorem r2611S2496N32 : Budget r2611Packed 2611 r2611Den 2496 32 19 := @join r2611Packed 2611 r2611Den 2496 16 16 9 10 r2611G156 r2611G157
private theorem r2611S2528N32 : Budget r2611Packed 2611 r2611Den 2528 32 49 := @join r2611Packed 2611 r2611Den 2528 16 16 16 33 r2611G158 r2611G159
private theorem r2611S2560N32 : Budget r2611Packed 2611 r2611Den 2560 32 157 := @join r2611Packed 2611 r2611Den 2560 16 16 67 90 r2611G160 r2611G161
private theorem r2611S2592N32 : Budget r2611Packed 2611 r2611Den 2592 32 280 := @join r2611Packed 2611 r2611Den 2592 16 16 195 85 r2611G162 r2611G163
private theorem r2611S2624N32 : Budget r2611Packed 2611 r2611Den 2624 32 85 := @join r2611Packed 2611 r2611Den 2624 16 16 29 56 r2611G164 r2611G165
private theorem r2611S2656N32 : Budget r2611Packed 2611 r2611Den 2656 32 100 := @join r2611Packed 2611 r2611Den 2656 16 16 43 57 r2611G166 r2611G167
private theorem r2611S2688N20 : Budget r2611Packed 2611 r2611Den 2688 20 2 := @join r2611Packed 2611 r2611Den 2688 16 4 2 0 r2611G168 r2611G169
private theorem r2611S2304N64 : Budget r2611Packed 2611 r2611Den 2304 64 4 := @join r2611Packed 2611 r2611Den 2304 32 32 2 2 r2611S2304N32 r2611S2336N32
private theorem r2611S2368N64 : Budget r2611Packed 2611 r2611Den 2368 64 35 := @join r2611Packed 2611 r2611Den 2368 32 32 14 21 r2611S2368N32 r2611S2400N32
private theorem r2611S2432N64 : Budget r2611Packed 2611 r2611Den 2432 64 30 := @join r2611Packed 2611 r2611Den 2432 32 32 15 15 r2611S2432N32 r2611S2464N32
private theorem r2611S2496N64 : Budget r2611Packed 2611 r2611Den 2496 64 68 := @join r2611Packed 2611 r2611Den 2496 32 32 19 49 r2611S2496N32 r2611S2528N32
private theorem r2611S2560N64 : Budget r2611Packed 2611 r2611Den 2560 64 437 := @join r2611Packed 2611 r2611Den 2560 32 32 157 280 r2611S2560N32 r2611S2592N32
private theorem r2611S2624N64 : Budget r2611Packed 2611 r2611Den 2624 64 185 := @join r2611Packed 2611 r2611Den 2624 32 32 85 100 r2611S2624N32 r2611S2656N32
private theorem r2611S2304N128 : Budget r2611Packed 2611 r2611Den 2304 128 39 := @join r2611Packed 2611 r2611Den 2304 64 64 4 35 r2611S2304N64 r2611S2368N64
private theorem r2611S2432N128 : Budget r2611Packed 2611 r2611Den 2432 128 98 := @join r2611Packed 2611 r2611Den 2432 64 64 30 68 r2611S2432N64 r2611S2496N64
private theorem r2611S2560N128 : Budget r2611Packed 2611 r2611Den 2560 128 622 := @join r2611Packed 2611 r2611Den 2560 64 64 437 185 r2611S2560N64 r2611S2624N64
private theorem r2611S2304N256 : Budget r2611Packed 2611 r2611Den 2304 256 137 := @join r2611Packed 2611 r2611Den 2304 128 128 39 98 r2611S2304N128 r2611S2432N128
private theorem r2611S2560N148 : Budget r2611Packed 2611 r2611Den 2560 148 624 := @join r2611Packed 2611 r2611Den 2560 128 20 622 2 r2611S2560N128 r2611S2688N20
private theorem r2611S2304N404 : Budget r2611Packed 2611 r2611Den 2304 404 761 := @join r2611Packed 2611 r2611Den 2304 256 148 137 624 r2611S2304N256 r2611S2560N148
theorem r2611Part3 : Budget r2611Packed 2611 r2611Den 2304 404 761 := r2611S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
