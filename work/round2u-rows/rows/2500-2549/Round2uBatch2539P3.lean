import Round2uBatch2539Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2539G144 : Budget r2539Packed 2539 r2539Den 2304 16 1 := by decide +kernel
private theorem r2539G145 : Budget r2539Packed 2539 r2539Den 2320 16 1 := by decide +kernel
private theorem r2539G146 : Budget r2539Packed 2539 r2539Den 2336 16 1 := by decide +kernel
private theorem r2539G147 : Budget r2539Packed 2539 r2539Den 2352 16 1 := by decide +kernel
private theorem r2539G148 : Budget r2539Packed 2539 r2539Den 2368 16 1 := by decide +kernel
private theorem r2539G149 : Budget r2539Packed 2539 r2539Den 2384 16 32 := by decide +kernel
private theorem r2539G150 : Budget r2539Packed 2539 r2539Den 2400 16 15 := by decide +kernel
private theorem r2539G151 : Budget r2539Packed 2539 r2539Den 2416 16 12 := by decide +kernel
private theorem r2539G152 : Budget r2539Packed 2539 r2539Den 2432 16 10 := by decide +kernel
private theorem r2539G153 : Budget r2539Packed 2539 r2539Den 2448 16 10 := by decide +kernel
private theorem r2539G154 : Budget r2539Packed 2539 r2539Den 2464 16 11 := by decide +kernel
private theorem r2539G155 : Budget r2539Packed 2539 r2539Den 2480 16 17 := by decide +kernel
private theorem r2539G156 : Budget r2539Packed 2539 r2539Den 2496 16 39 := by decide +kernel
private theorem r2539G157 : Budget r2539Packed 2539 r2539Den 2512 16 137 := by decide +kernel
private theorem r2539G158 : Budget r2539Packed 2539 r2539Den 2528 16 73 := by decide +kernel
private theorem r2539G159 : Budget r2539Packed 2539 r2539Den 2544 16 12 := by decide +kernel
private theorem r2539G160 : Budget r2539Packed 2539 r2539Den 2560 16 39 := by decide +kernel
private theorem r2539G161 : Budget r2539Packed 2539 r2539Den 2576 16 36 := by decide +kernel
private theorem r2539G162 : Budget r2539Packed 2539 r2539Den 2592 16 26 := by decide +kernel
private theorem r2539G163 : Budget r2539Packed 2539 r2539Den 2608 16 38 := by decide +kernel
private theorem r2539G164 : Budget r2539Packed 2539 r2539Den 2624 16 66 := by decide +kernel
private theorem r2539G165 : Budget r2539Packed 2539 r2539Den 2640 16 78 := by decide +kernel
private theorem r2539G166 : Budget r2539Packed 2539 r2539Den 2656 16 121 := by decide +kernel
private theorem r2539G167 : Budget r2539Packed 2539 r2539Den 2672 16 107 := by decide +kernel
private theorem r2539G168 : Budget r2539Packed 2539 r2539Den 2688 16 3 := by decide +kernel
private theorem r2539G169 : Budget r2539Packed 2539 r2539Den 2704 4 0 := by decide +kernel
private theorem r2539S2304N32 : Budget r2539Packed 2539 r2539Den 2304 32 2 := @join r2539Packed 2539 r2539Den 2304 16 16 1 1 r2539G144 r2539G145
private theorem r2539S2336N32 : Budget r2539Packed 2539 r2539Den 2336 32 2 := @join r2539Packed 2539 r2539Den 2336 16 16 1 1 r2539G146 r2539G147
private theorem r2539S2368N32 : Budget r2539Packed 2539 r2539Den 2368 32 33 := @join r2539Packed 2539 r2539Den 2368 16 16 1 32 r2539G148 r2539G149
private theorem r2539S2400N32 : Budget r2539Packed 2539 r2539Den 2400 32 27 := @join r2539Packed 2539 r2539Den 2400 16 16 15 12 r2539G150 r2539G151
private theorem r2539S2432N32 : Budget r2539Packed 2539 r2539Den 2432 32 20 := @join r2539Packed 2539 r2539Den 2432 16 16 10 10 r2539G152 r2539G153
private theorem r2539S2464N32 : Budget r2539Packed 2539 r2539Den 2464 32 28 := @join r2539Packed 2539 r2539Den 2464 16 16 11 17 r2539G154 r2539G155
private theorem r2539S2496N32 : Budget r2539Packed 2539 r2539Den 2496 32 176 := @join r2539Packed 2539 r2539Den 2496 16 16 39 137 r2539G156 r2539G157
private theorem r2539S2528N32 : Budget r2539Packed 2539 r2539Den 2528 32 85 := @join r2539Packed 2539 r2539Den 2528 16 16 73 12 r2539G158 r2539G159
private theorem r2539S2560N32 : Budget r2539Packed 2539 r2539Den 2560 32 75 := @join r2539Packed 2539 r2539Den 2560 16 16 39 36 r2539G160 r2539G161
private theorem r2539S2592N32 : Budget r2539Packed 2539 r2539Den 2592 32 64 := @join r2539Packed 2539 r2539Den 2592 16 16 26 38 r2539G162 r2539G163
private theorem r2539S2624N32 : Budget r2539Packed 2539 r2539Den 2624 32 144 := @join r2539Packed 2539 r2539Den 2624 16 16 66 78 r2539G164 r2539G165
private theorem r2539S2656N32 : Budget r2539Packed 2539 r2539Den 2656 32 228 := @join r2539Packed 2539 r2539Den 2656 16 16 121 107 r2539G166 r2539G167
private theorem r2539S2688N20 : Budget r2539Packed 2539 r2539Den 2688 20 3 := @join r2539Packed 2539 r2539Den 2688 16 4 3 0 r2539G168 r2539G169
private theorem r2539S2304N64 : Budget r2539Packed 2539 r2539Den 2304 64 4 := @join r2539Packed 2539 r2539Den 2304 32 32 2 2 r2539S2304N32 r2539S2336N32
private theorem r2539S2368N64 : Budget r2539Packed 2539 r2539Den 2368 64 60 := @join r2539Packed 2539 r2539Den 2368 32 32 33 27 r2539S2368N32 r2539S2400N32
private theorem r2539S2432N64 : Budget r2539Packed 2539 r2539Den 2432 64 48 := @join r2539Packed 2539 r2539Den 2432 32 32 20 28 r2539S2432N32 r2539S2464N32
private theorem r2539S2496N64 : Budget r2539Packed 2539 r2539Den 2496 64 261 := @join r2539Packed 2539 r2539Den 2496 32 32 176 85 r2539S2496N32 r2539S2528N32
private theorem r2539S2560N64 : Budget r2539Packed 2539 r2539Den 2560 64 139 := @join r2539Packed 2539 r2539Den 2560 32 32 75 64 r2539S2560N32 r2539S2592N32
private theorem r2539S2624N64 : Budget r2539Packed 2539 r2539Den 2624 64 372 := @join r2539Packed 2539 r2539Den 2624 32 32 144 228 r2539S2624N32 r2539S2656N32
private theorem r2539S2304N128 : Budget r2539Packed 2539 r2539Den 2304 128 64 := @join r2539Packed 2539 r2539Den 2304 64 64 4 60 r2539S2304N64 r2539S2368N64
private theorem r2539S2432N128 : Budget r2539Packed 2539 r2539Den 2432 128 309 := @join r2539Packed 2539 r2539Den 2432 64 64 48 261 r2539S2432N64 r2539S2496N64
private theorem r2539S2560N128 : Budget r2539Packed 2539 r2539Den 2560 128 511 := @join r2539Packed 2539 r2539Den 2560 64 64 139 372 r2539S2560N64 r2539S2624N64
private theorem r2539S2304N256 : Budget r2539Packed 2539 r2539Den 2304 256 373 := @join r2539Packed 2539 r2539Den 2304 128 128 64 309 r2539S2304N128 r2539S2432N128
private theorem r2539S2560N148 : Budget r2539Packed 2539 r2539Den 2560 148 514 := @join r2539Packed 2539 r2539Den 2560 128 20 511 3 r2539S2560N128 r2539S2688N20
private theorem r2539S2304N404 : Budget r2539Packed 2539 r2539Den 2304 404 887 := @join r2539Packed 2539 r2539Den 2304 256 148 373 514 r2539S2304N256 r2539S2560N148
theorem r2539Part3 : Budget r2539Packed 2539 r2539Den 2304 404 887 := r2539S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
