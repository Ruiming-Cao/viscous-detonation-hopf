import Round2uBatch2651Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2651G144 : Budget r2651Packed 2651 r2651Den 2304 16 1 := by decide +kernel
private theorem r2651G145 : Budget r2651Packed 2651 r2651Den 2320 16 1 := by decide +kernel
private theorem r2651G146 : Budget r2651Packed 2651 r2651Den 2336 16 1 := by decide +kernel
private theorem r2651G147 : Budget r2651Packed 2651 r2651Den 2352 16 1 := by decide +kernel
private theorem r2651G148 : Budget r2651Packed 2651 r2651Den 2368 16 1 := by decide +kernel
private theorem r2651G149 : Budget r2651Packed 2651 r2651Den 2384 16 26 := by decide +kernel
private theorem r2651G150 : Budget r2651Packed 2651 r2651Den 2400 16 13 := by decide +kernel
private theorem r2651G151 : Budget r2651Packed 2651 r2651Den 2416 16 10 := by decide +kernel
private theorem r2651G152 : Budget r2651Packed 2651 r2651Den 2432 16 13 := by decide +kernel
private theorem r2651G153 : Budget r2651Packed 2651 r2651Den 2448 16 15 := by decide +kernel
private theorem r2651G154 : Budget r2651Packed 2651 r2651Den 2464 16 11 := by decide +kernel
private theorem r2651G155 : Budget r2651Packed 2651 r2651Den 2480 16 7 := by decide +kernel
private theorem r2651G156 : Budget r2651Packed 2651 r2651Den 2496 16 10 := by decide +kernel
private theorem r2651G157 : Budget r2651Packed 2651 r2651Den 2512 16 13 := by decide +kernel
private theorem r2651G158 : Budget r2651Packed 2651 r2651Den 2528 16 15 := by decide +kernel
private theorem r2651G159 : Budget r2651Packed 2651 r2651Den 2544 16 14 := by decide +kernel
private theorem r2651G160 : Budget r2651Packed 2651 r2651Den 2560 16 26 := by decide +kernel
private theorem r2651G161 : Budget r2651Packed 2651 r2651Den 2576 16 50 := by decide +kernel
private theorem r2651G162 : Budget r2651Packed 2651 r2651Den 2592 16 44 := by decide +kernel
private theorem r2651G163 : Budget r2651Packed 2651 r2651Den 2608 16 267 := by decide +kernel
private theorem r2651G164 : Budget r2651Packed 2651 r2651Den 2624 16 194 := by decide +kernel
private theorem r2651G165 : Budget r2651Packed 2651 r2651Den 2640 16 261 := by decide +kernel
private theorem r2651G166 : Budget r2651Packed 2651 r2651Den 2656 16 86 := by decide +kernel
private theorem r2651G167 : Budget r2651Packed 2651 r2651Den 2672 16 63 := by decide +kernel
private theorem r2651G168 : Budget r2651Packed 2651 r2651Den 2688 16 3 := by decide +kernel
private theorem r2651G169 : Budget r2651Packed 2651 r2651Den 2704 4 0 := by decide +kernel
private theorem r2651S2304N32 : Budget r2651Packed 2651 r2651Den 2304 32 2 := @join r2651Packed 2651 r2651Den 2304 16 16 1 1 r2651G144 r2651G145
private theorem r2651S2336N32 : Budget r2651Packed 2651 r2651Den 2336 32 2 := @join r2651Packed 2651 r2651Den 2336 16 16 1 1 r2651G146 r2651G147
private theorem r2651S2368N32 : Budget r2651Packed 2651 r2651Den 2368 32 27 := @join r2651Packed 2651 r2651Den 2368 16 16 1 26 r2651G148 r2651G149
private theorem r2651S2400N32 : Budget r2651Packed 2651 r2651Den 2400 32 23 := @join r2651Packed 2651 r2651Den 2400 16 16 13 10 r2651G150 r2651G151
private theorem r2651S2432N32 : Budget r2651Packed 2651 r2651Den 2432 32 28 := @join r2651Packed 2651 r2651Den 2432 16 16 13 15 r2651G152 r2651G153
private theorem r2651S2464N32 : Budget r2651Packed 2651 r2651Den 2464 32 18 := @join r2651Packed 2651 r2651Den 2464 16 16 11 7 r2651G154 r2651G155
private theorem r2651S2496N32 : Budget r2651Packed 2651 r2651Den 2496 32 23 := @join r2651Packed 2651 r2651Den 2496 16 16 10 13 r2651G156 r2651G157
private theorem r2651S2528N32 : Budget r2651Packed 2651 r2651Den 2528 32 29 := @join r2651Packed 2651 r2651Den 2528 16 16 15 14 r2651G158 r2651G159
private theorem r2651S2560N32 : Budget r2651Packed 2651 r2651Den 2560 32 76 := @join r2651Packed 2651 r2651Den 2560 16 16 26 50 r2651G160 r2651G161
private theorem r2651S2592N32 : Budget r2651Packed 2651 r2651Den 2592 32 311 := @join r2651Packed 2651 r2651Den 2592 16 16 44 267 r2651G162 r2651G163
private theorem r2651S2624N32 : Budget r2651Packed 2651 r2651Den 2624 32 455 := @join r2651Packed 2651 r2651Den 2624 16 16 194 261 r2651G164 r2651G165
private theorem r2651S2656N32 : Budget r2651Packed 2651 r2651Den 2656 32 149 := @join r2651Packed 2651 r2651Den 2656 16 16 86 63 r2651G166 r2651G167
private theorem r2651S2688N20 : Budget r2651Packed 2651 r2651Den 2688 20 3 := @join r2651Packed 2651 r2651Den 2688 16 4 3 0 r2651G168 r2651G169
private theorem r2651S2304N64 : Budget r2651Packed 2651 r2651Den 2304 64 4 := @join r2651Packed 2651 r2651Den 2304 32 32 2 2 r2651S2304N32 r2651S2336N32
private theorem r2651S2368N64 : Budget r2651Packed 2651 r2651Den 2368 64 50 := @join r2651Packed 2651 r2651Den 2368 32 32 27 23 r2651S2368N32 r2651S2400N32
private theorem r2651S2432N64 : Budget r2651Packed 2651 r2651Den 2432 64 46 := @join r2651Packed 2651 r2651Den 2432 32 32 28 18 r2651S2432N32 r2651S2464N32
private theorem r2651S2496N64 : Budget r2651Packed 2651 r2651Den 2496 64 52 := @join r2651Packed 2651 r2651Den 2496 32 32 23 29 r2651S2496N32 r2651S2528N32
private theorem r2651S2560N64 : Budget r2651Packed 2651 r2651Den 2560 64 387 := @join r2651Packed 2651 r2651Den 2560 32 32 76 311 r2651S2560N32 r2651S2592N32
private theorem r2651S2624N64 : Budget r2651Packed 2651 r2651Den 2624 64 604 := @join r2651Packed 2651 r2651Den 2624 32 32 455 149 r2651S2624N32 r2651S2656N32
private theorem r2651S2304N128 : Budget r2651Packed 2651 r2651Den 2304 128 54 := @join r2651Packed 2651 r2651Den 2304 64 64 4 50 r2651S2304N64 r2651S2368N64
private theorem r2651S2432N128 : Budget r2651Packed 2651 r2651Den 2432 128 98 := @join r2651Packed 2651 r2651Den 2432 64 64 46 52 r2651S2432N64 r2651S2496N64
private theorem r2651S2560N128 : Budget r2651Packed 2651 r2651Den 2560 128 991 := @join r2651Packed 2651 r2651Den 2560 64 64 387 604 r2651S2560N64 r2651S2624N64
private theorem r2651S2304N256 : Budget r2651Packed 2651 r2651Den 2304 256 152 := @join r2651Packed 2651 r2651Den 2304 128 128 54 98 r2651S2304N128 r2651S2432N128
private theorem r2651S2560N148 : Budget r2651Packed 2651 r2651Den 2560 148 994 := @join r2651Packed 2651 r2651Den 2560 128 20 991 3 r2651S2560N128 r2651S2688N20
private theorem r2651S2304N404 : Budget r2651Packed 2651 r2651Den 2304 404 1146 := @join r2651Packed 2651 r2651Den 2304 256 148 152 994 r2651S2304N256 r2651S2560N148
theorem r2651Part3 : Budget r2651Packed 2651 r2651Den 2304 404 1146 := r2651S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
