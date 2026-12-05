import Round2uBatch2381Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2381G144 : Budget r2381Packed 2381 r2381Den 2304 16 1 := by decide +kernel
private theorem r2381G145 : Budget r2381Packed 2381 r2381Den 2320 16 1 := by decide +kernel
private theorem r2381G146 : Budget r2381Packed 2381 r2381Den 2336 16 1 := by decide +kernel
private theorem r2381G147 : Budget r2381Packed 2381 r2381Den 2352 16 3 := by decide +kernel
private theorem r2381G148 : Budget r2381Packed 2381 r2381Den 2368 16 20 := by decide +kernel
private theorem r2381G149 : Budget r2381Packed 2381 r2381Den 2384 16 23 := by decide +kernel
private theorem r2381G150 : Budget r2381Packed 2381 r2381Den 2400 16 19 := by decide +kernel
private theorem r2381G151 : Budget r2381Packed 2381 r2381Den 2416 16 28 := by decide +kernel
private theorem r2381G152 : Budget r2381Packed 2381 r2381Den 2432 16 20 := by decide +kernel
private theorem r2381G153 : Budget r2381Packed 2381 r2381Den 2448 16 16 := by decide +kernel
private theorem r2381G154 : Budget r2381Packed 2381 r2381Den 2464 16 10 := by decide +kernel
private theorem r2381G155 : Budget r2381Packed 2381 r2381Den 2480 16 8 := by decide +kernel
private theorem r2381G156 : Budget r2381Packed 2381 r2381Den 2496 16 17 := by decide +kernel
private theorem r2381G157 : Budget r2381Packed 2381 r2381Den 2512 16 18 := by decide +kernel
private theorem r2381G158 : Budget r2381Packed 2381 r2381Den 2528 16 16 := by decide +kernel
private theorem r2381G159 : Budget r2381Packed 2381 r2381Den 2544 16 17 := by decide +kernel
private theorem r2381G160 : Budget r2381Packed 2381 r2381Den 2560 16 32 := by decide +kernel
private theorem r2381G161 : Budget r2381Packed 2381 r2381Den 2576 16 21 := by decide +kernel
private theorem r2381G162 : Budget r2381Packed 2381 r2381Den 2592 16 30 := by decide +kernel
private theorem r2381G163 : Budget r2381Packed 2381 r2381Den 2608 16 49 := by decide +kernel
private theorem r2381G164 : Budget r2381Packed 2381 r2381Den 2624 16 53 := by decide +kernel
private theorem r2381G165 : Budget r2381Packed 2381 r2381Den 2640 16 90 := by decide +kernel
private theorem r2381G166 : Budget r2381Packed 2381 r2381Den 2656 16 108 := by decide +kernel
private theorem r2381G167 : Budget r2381Packed 2381 r2381Den 2672 16 58 := by decide +kernel
private theorem r2381G168 : Budget r2381Packed 2381 r2381Den 2688 16 3 := by decide +kernel
private theorem r2381G169 : Budget r2381Packed 2381 r2381Den 2704 4 0 := by decide +kernel
private theorem r2381S2304N32 : Budget r2381Packed 2381 r2381Den 2304 32 2 := @join r2381Packed 2381 r2381Den 2304 16 16 1 1 r2381G144 r2381G145
private theorem r2381S2336N32 : Budget r2381Packed 2381 r2381Den 2336 32 4 := @join r2381Packed 2381 r2381Den 2336 16 16 1 3 r2381G146 r2381G147
private theorem r2381S2368N32 : Budget r2381Packed 2381 r2381Den 2368 32 43 := @join r2381Packed 2381 r2381Den 2368 16 16 20 23 r2381G148 r2381G149
private theorem r2381S2400N32 : Budget r2381Packed 2381 r2381Den 2400 32 47 := @join r2381Packed 2381 r2381Den 2400 16 16 19 28 r2381G150 r2381G151
private theorem r2381S2432N32 : Budget r2381Packed 2381 r2381Den 2432 32 36 := @join r2381Packed 2381 r2381Den 2432 16 16 20 16 r2381G152 r2381G153
private theorem r2381S2464N32 : Budget r2381Packed 2381 r2381Den 2464 32 18 := @join r2381Packed 2381 r2381Den 2464 16 16 10 8 r2381G154 r2381G155
private theorem r2381S2496N32 : Budget r2381Packed 2381 r2381Den 2496 32 35 := @join r2381Packed 2381 r2381Den 2496 16 16 17 18 r2381G156 r2381G157
private theorem r2381S2528N32 : Budget r2381Packed 2381 r2381Den 2528 32 33 := @join r2381Packed 2381 r2381Den 2528 16 16 16 17 r2381G158 r2381G159
private theorem r2381S2560N32 : Budget r2381Packed 2381 r2381Den 2560 32 53 := @join r2381Packed 2381 r2381Den 2560 16 16 32 21 r2381G160 r2381G161
private theorem r2381S2592N32 : Budget r2381Packed 2381 r2381Den 2592 32 79 := @join r2381Packed 2381 r2381Den 2592 16 16 30 49 r2381G162 r2381G163
private theorem r2381S2624N32 : Budget r2381Packed 2381 r2381Den 2624 32 143 := @join r2381Packed 2381 r2381Den 2624 16 16 53 90 r2381G164 r2381G165
private theorem r2381S2656N32 : Budget r2381Packed 2381 r2381Den 2656 32 166 := @join r2381Packed 2381 r2381Den 2656 16 16 108 58 r2381G166 r2381G167
private theorem r2381S2688N20 : Budget r2381Packed 2381 r2381Den 2688 20 3 := @join r2381Packed 2381 r2381Den 2688 16 4 3 0 r2381G168 r2381G169
private theorem r2381S2304N64 : Budget r2381Packed 2381 r2381Den 2304 64 6 := @join r2381Packed 2381 r2381Den 2304 32 32 2 4 r2381S2304N32 r2381S2336N32
private theorem r2381S2368N64 : Budget r2381Packed 2381 r2381Den 2368 64 90 := @join r2381Packed 2381 r2381Den 2368 32 32 43 47 r2381S2368N32 r2381S2400N32
private theorem r2381S2432N64 : Budget r2381Packed 2381 r2381Den 2432 64 54 := @join r2381Packed 2381 r2381Den 2432 32 32 36 18 r2381S2432N32 r2381S2464N32
private theorem r2381S2496N64 : Budget r2381Packed 2381 r2381Den 2496 64 68 := @join r2381Packed 2381 r2381Den 2496 32 32 35 33 r2381S2496N32 r2381S2528N32
private theorem r2381S2560N64 : Budget r2381Packed 2381 r2381Den 2560 64 132 := @join r2381Packed 2381 r2381Den 2560 32 32 53 79 r2381S2560N32 r2381S2592N32
private theorem r2381S2624N64 : Budget r2381Packed 2381 r2381Den 2624 64 309 := @join r2381Packed 2381 r2381Den 2624 32 32 143 166 r2381S2624N32 r2381S2656N32
private theorem r2381S2304N128 : Budget r2381Packed 2381 r2381Den 2304 128 96 := @join r2381Packed 2381 r2381Den 2304 64 64 6 90 r2381S2304N64 r2381S2368N64
private theorem r2381S2432N128 : Budget r2381Packed 2381 r2381Den 2432 128 122 := @join r2381Packed 2381 r2381Den 2432 64 64 54 68 r2381S2432N64 r2381S2496N64
private theorem r2381S2560N128 : Budget r2381Packed 2381 r2381Den 2560 128 441 := @join r2381Packed 2381 r2381Den 2560 64 64 132 309 r2381S2560N64 r2381S2624N64
private theorem r2381S2304N256 : Budget r2381Packed 2381 r2381Den 2304 256 218 := @join r2381Packed 2381 r2381Den 2304 128 128 96 122 r2381S2304N128 r2381S2432N128
private theorem r2381S2560N148 : Budget r2381Packed 2381 r2381Den 2560 148 444 := @join r2381Packed 2381 r2381Den 2560 128 20 441 3 r2381S2560N128 r2381S2688N20
private theorem r2381S2304N404 : Budget r2381Packed 2381 r2381Den 2304 404 662 := @join r2381Packed 2381 r2381Den 2304 256 148 218 444 r2381S2304N256 r2381S2560N148
theorem r2381Part3 : Budget r2381Packed 2381 r2381Den 2304 404 662 := r2381S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
