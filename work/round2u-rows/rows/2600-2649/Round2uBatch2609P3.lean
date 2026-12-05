import Round2uBatch2609Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2609G144 : Budget r2609Packed 2609 r2609Den 2304 16 1 := by decide +kernel
private theorem r2609G145 : Budget r2609Packed 2609 r2609Den 2320 16 1 := by decide +kernel
private theorem r2609G146 : Budget r2609Packed 2609 r2609Den 2336 16 1 := by decide +kernel
private theorem r2609G147 : Budget r2609Packed 2609 r2609Den 2352 16 1 := by decide +kernel
private theorem r2609G148 : Budget r2609Packed 2609 r2609Den 2368 16 1 := by decide +kernel
private theorem r2609G149 : Budget r2609Packed 2609 r2609Den 2384 16 73 := by decide +kernel
private theorem r2609G150 : Budget r2609Packed 2609 r2609Den 2400 16 43 := by decide +kernel
private theorem r2609G151 : Budget r2609Packed 2609 r2609Den 2416 16 47 := by decide +kernel
private theorem r2609G152 : Budget r2609Packed 2609 r2609Den 2432 16 40 := by decide +kernel
private theorem r2609G153 : Budget r2609Packed 2609 r2609Den 2448 16 47 := by decide +kernel
private theorem r2609G154 : Budget r2609Packed 2609 r2609Den 2464 16 30 := by decide +kernel
private theorem r2609G155 : Budget r2609Packed 2609 r2609Den 2480 16 17 := by decide +kernel
private theorem r2609G156 : Budget r2609Packed 2609 r2609Den 2496 16 19 := by decide +kernel
private theorem r2609G157 : Budget r2609Packed 2609 r2609Den 2512 16 60 := by decide +kernel
private theorem r2609G158 : Budget r2609Packed 2609 r2609Den 2528 16 45 := by decide +kernel
private theorem r2609G159 : Budget r2609Packed 2609 r2609Den 2544 16 62 := by decide +kernel
private theorem r2609G160 : Budget r2609Packed 2609 r2609Den 2560 16 51 := by decide +kernel
private theorem r2609G161 : Budget r2609Packed 2609 r2609Den 2576 16 108 := by decide +kernel
private theorem r2609G162 : Budget r2609Packed 2609 r2609Den 2592 16 169 := by decide +kernel
private theorem r2609G163 : Budget r2609Packed 2609 r2609Den 2608 16 102 := by decide +kernel
private theorem r2609G164 : Budget r2609Packed 2609 r2609Den 2624 16 158 := by decide +kernel
private theorem r2609G165 : Budget r2609Packed 2609 r2609Den 2640 16 282 := by decide +kernel
private theorem r2609G166 : Budget r2609Packed 2609 r2609Den 2656 16 371 := by decide +kernel
private theorem r2609G167 : Budget r2609Packed 2609 r2609Den 2672 16 162 := by decide +kernel
private theorem r2609G168 : Budget r2609Packed 2609 r2609Den 2688 16 8 := by decide +kernel
private theorem r2609G169 : Budget r2609Packed 2609 r2609Den 2704 4 0 := by decide +kernel
private theorem r2609S2304N32 : Budget r2609Packed 2609 r2609Den 2304 32 2 := @join r2609Packed 2609 r2609Den 2304 16 16 1 1 r2609G144 r2609G145
private theorem r2609S2336N32 : Budget r2609Packed 2609 r2609Den 2336 32 2 := @join r2609Packed 2609 r2609Den 2336 16 16 1 1 r2609G146 r2609G147
private theorem r2609S2368N32 : Budget r2609Packed 2609 r2609Den 2368 32 74 := @join r2609Packed 2609 r2609Den 2368 16 16 1 73 r2609G148 r2609G149
private theorem r2609S2400N32 : Budget r2609Packed 2609 r2609Den 2400 32 90 := @join r2609Packed 2609 r2609Den 2400 16 16 43 47 r2609G150 r2609G151
private theorem r2609S2432N32 : Budget r2609Packed 2609 r2609Den 2432 32 87 := @join r2609Packed 2609 r2609Den 2432 16 16 40 47 r2609G152 r2609G153
private theorem r2609S2464N32 : Budget r2609Packed 2609 r2609Den 2464 32 47 := @join r2609Packed 2609 r2609Den 2464 16 16 30 17 r2609G154 r2609G155
private theorem r2609S2496N32 : Budget r2609Packed 2609 r2609Den 2496 32 79 := @join r2609Packed 2609 r2609Den 2496 16 16 19 60 r2609G156 r2609G157
private theorem r2609S2528N32 : Budget r2609Packed 2609 r2609Den 2528 32 107 := @join r2609Packed 2609 r2609Den 2528 16 16 45 62 r2609G158 r2609G159
private theorem r2609S2560N32 : Budget r2609Packed 2609 r2609Den 2560 32 159 := @join r2609Packed 2609 r2609Den 2560 16 16 51 108 r2609G160 r2609G161
private theorem r2609S2592N32 : Budget r2609Packed 2609 r2609Den 2592 32 271 := @join r2609Packed 2609 r2609Den 2592 16 16 169 102 r2609G162 r2609G163
private theorem r2609S2624N32 : Budget r2609Packed 2609 r2609Den 2624 32 440 := @join r2609Packed 2609 r2609Den 2624 16 16 158 282 r2609G164 r2609G165
private theorem r2609S2656N32 : Budget r2609Packed 2609 r2609Den 2656 32 533 := @join r2609Packed 2609 r2609Den 2656 16 16 371 162 r2609G166 r2609G167
private theorem r2609S2688N20 : Budget r2609Packed 2609 r2609Den 2688 20 8 := @join r2609Packed 2609 r2609Den 2688 16 4 8 0 r2609G168 r2609G169
private theorem r2609S2304N64 : Budget r2609Packed 2609 r2609Den 2304 64 4 := @join r2609Packed 2609 r2609Den 2304 32 32 2 2 r2609S2304N32 r2609S2336N32
private theorem r2609S2368N64 : Budget r2609Packed 2609 r2609Den 2368 64 164 := @join r2609Packed 2609 r2609Den 2368 32 32 74 90 r2609S2368N32 r2609S2400N32
private theorem r2609S2432N64 : Budget r2609Packed 2609 r2609Den 2432 64 134 := @join r2609Packed 2609 r2609Den 2432 32 32 87 47 r2609S2432N32 r2609S2464N32
private theorem r2609S2496N64 : Budget r2609Packed 2609 r2609Den 2496 64 186 := @join r2609Packed 2609 r2609Den 2496 32 32 79 107 r2609S2496N32 r2609S2528N32
private theorem r2609S2560N64 : Budget r2609Packed 2609 r2609Den 2560 64 430 := @join r2609Packed 2609 r2609Den 2560 32 32 159 271 r2609S2560N32 r2609S2592N32
private theorem r2609S2624N64 : Budget r2609Packed 2609 r2609Den 2624 64 973 := @join r2609Packed 2609 r2609Den 2624 32 32 440 533 r2609S2624N32 r2609S2656N32
private theorem r2609S2304N128 : Budget r2609Packed 2609 r2609Den 2304 128 168 := @join r2609Packed 2609 r2609Den 2304 64 64 4 164 r2609S2304N64 r2609S2368N64
private theorem r2609S2432N128 : Budget r2609Packed 2609 r2609Den 2432 128 320 := @join r2609Packed 2609 r2609Den 2432 64 64 134 186 r2609S2432N64 r2609S2496N64
private theorem r2609S2560N128 : Budget r2609Packed 2609 r2609Den 2560 128 1403 := @join r2609Packed 2609 r2609Den 2560 64 64 430 973 r2609S2560N64 r2609S2624N64
private theorem r2609S2304N256 : Budget r2609Packed 2609 r2609Den 2304 256 488 := @join r2609Packed 2609 r2609Den 2304 128 128 168 320 r2609S2304N128 r2609S2432N128
private theorem r2609S2560N148 : Budget r2609Packed 2609 r2609Den 2560 148 1411 := @join r2609Packed 2609 r2609Den 2560 128 20 1403 8 r2609S2560N128 r2609S2688N20
private theorem r2609S2304N404 : Budget r2609Packed 2609 r2609Den 2304 404 1899 := @join r2609Packed 2609 r2609Den 2304 256 148 488 1411 r2609S2304N256 r2609S2560N148
theorem r2609Part3 : Budget r2609Packed 2609 r2609Den 2304 404 1899 := r2609S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
