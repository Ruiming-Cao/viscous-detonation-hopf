import Round2uBatch2492Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2492G144 : Budget r2492Packed 2492 r2492Den 2304 16 1 := by decide +kernel
private theorem r2492G145 : Budget r2492Packed 2492 r2492Den 2320 16 1 := by decide +kernel
private theorem r2492G146 : Budget r2492Packed 2492 r2492Den 2336 16 1 := by decide +kernel
private theorem r2492G147 : Budget r2492Packed 2492 r2492Den 2352 16 1 := by decide +kernel
private theorem r2492G148 : Budget r2492Packed 2492 r2492Den 2368 16 2 := by decide +kernel
private theorem r2492G149 : Budget r2492Packed 2492 r2492Den 2384 16 35 := by decide +kernel
private theorem r2492G150 : Budget r2492Packed 2492 r2492Den 2400 16 42 := by decide +kernel
private theorem r2492G151 : Budget r2492Packed 2492 r2492Den 2416 16 35 := by decide +kernel
private theorem r2492G152 : Budget r2492Packed 2492 r2492Den 2432 16 13 := by decide +kernel
private theorem r2492G153 : Budget r2492Packed 2492 r2492Den 2448 16 9 := by decide +kernel
private theorem r2492G154 : Budget r2492Packed 2492 r2492Den 2464 16 18 := by decide +kernel
private theorem r2492G155 : Budget r2492Packed 2492 r2492Den 2480 16 18 := by decide +kernel
private theorem r2492G156 : Budget r2492Packed 2492 r2492Den 2496 16 18 := by decide +kernel
private theorem r2492G157 : Budget r2492Packed 2492 r2492Den 2512 16 28 := by decide +kernel
private theorem r2492G158 : Budget r2492Packed 2492 r2492Den 2528 16 26 := by decide +kernel
private theorem r2492G159 : Budget r2492Packed 2492 r2492Den 2544 16 32 := by decide +kernel
private theorem r2492G160 : Budget r2492Packed 2492 r2492Den 2560 16 64 := by decide +kernel
private theorem r2492G161 : Budget r2492Packed 2492 r2492Den 2576 16 33 := by decide +kernel
private theorem r2492G162 : Budget r2492Packed 2492 r2492Den 2592 16 112 := by decide +kernel
private theorem r2492G163 : Budget r2492Packed 2492 r2492Den 2608 16 89 := by decide +kernel
private theorem r2492G164 : Budget r2492Packed 2492 r2492Den 2624 16 130 := by decide +kernel
private theorem r2492G165 : Budget r2492Packed 2492 r2492Den 2640 16 145 := by decide +kernel
private theorem r2492G166 : Budget r2492Packed 2492 r2492Den 2656 16 167 := by decide +kernel
private theorem r2492G167 : Budget r2492Packed 2492 r2492Den 2672 16 168 := by decide +kernel
private theorem r2492G168 : Budget r2492Packed 2492 r2492Den 2688 16 4 := by decide +kernel
private theorem r2492G169 : Budget r2492Packed 2492 r2492Den 2704 4 0 := by decide +kernel
private theorem r2492S2304N32 : Budget r2492Packed 2492 r2492Den 2304 32 2 := @join r2492Packed 2492 r2492Den 2304 16 16 1 1 r2492G144 r2492G145
private theorem r2492S2336N32 : Budget r2492Packed 2492 r2492Den 2336 32 2 := @join r2492Packed 2492 r2492Den 2336 16 16 1 1 r2492G146 r2492G147
private theorem r2492S2368N32 : Budget r2492Packed 2492 r2492Den 2368 32 37 := @join r2492Packed 2492 r2492Den 2368 16 16 2 35 r2492G148 r2492G149
private theorem r2492S2400N32 : Budget r2492Packed 2492 r2492Den 2400 32 77 := @join r2492Packed 2492 r2492Den 2400 16 16 42 35 r2492G150 r2492G151
private theorem r2492S2432N32 : Budget r2492Packed 2492 r2492Den 2432 32 22 := @join r2492Packed 2492 r2492Den 2432 16 16 13 9 r2492G152 r2492G153
private theorem r2492S2464N32 : Budget r2492Packed 2492 r2492Den 2464 32 36 := @join r2492Packed 2492 r2492Den 2464 16 16 18 18 r2492G154 r2492G155
private theorem r2492S2496N32 : Budget r2492Packed 2492 r2492Den 2496 32 46 := @join r2492Packed 2492 r2492Den 2496 16 16 18 28 r2492G156 r2492G157
private theorem r2492S2528N32 : Budget r2492Packed 2492 r2492Den 2528 32 58 := @join r2492Packed 2492 r2492Den 2528 16 16 26 32 r2492G158 r2492G159
private theorem r2492S2560N32 : Budget r2492Packed 2492 r2492Den 2560 32 97 := @join r2492Packed 2492 r2492Den 2560 16 16 64 33 r2492G160 r2492G161
private theorem r2492S2592N32 : Budget r2492Packed 2492 r2492Den 2592 32 201 := @join r2492Packed 2492 r2492Den 2592 16 16 112 89 r2492G162 r2492G163
private theorem r2492S2624N32 : Budget r2492Packed 2492 r2492Den 2624 32 275 := @join r2492Packed 2492 r2492Den 2624 16 16 130 145 r2492G164 r2492G165
private theorem r2492S2656N32 : Budget r2492Packed 2492 r2492Den 2656 32 335 := @join r2492Packed 2492 r2492Den 2656 16 16 167 168 r2492G166 r2492G167
private theorem r2492S2688N20 : Budget r2492Packed 2492 r2492Den 2688 20 4 := @join r2492Packed 2492 r2492Den 2688 16 4 4 0 r2492G168 r2492G169
private theorem r2492S2304N64 : Budget r2492Packed 2492 r2492Den 2304 64 4 := @join r2492Packed 2492 r2492Den 2304 32 32 2 2 r2492S2304N32 r2492S2336N32
private theorem r2492S2368N64 : Budget r2492Packed 2492 r2492Den 2368 64 114 := @join r2492Packed 2492 r2492Den 2368 32 32 37 77 r2492S2368N32 r2492S2400N32
private theorem r2492S2432N64 : Budget r2492Packed 2492 r2492Den 2432 64 58 := @join r2492Packed 2492 r2492Den 2432 32 32 22 36 r2492S2432N32 r2492S2464N32
private theorem r2492S2496N64 : Budget r2492Packed 2492 r2492Den 2496 64 104 := @join r2492Packed 2492 r2492Den 2496 32 32 46 58 r2492S2496N32 r2492S2528N32
private theorem r2492S2560N64 : Budget r2492Packed 2492 r2492Den 2560 64 298 := @join r2492Packed 2492 r2492Den 2560 32 32 97 201 r2492S2560N32 r2492S2592N32
private theorem r2492S2624N64 : Budget r2492Packed 2492 r2492Den 2624 64 610 := @join r2492Packed 2492 r2492Den 2624 32 32 275 335 r2492S2624N32 r2492S2656N32
private theorem r2492S2304N128 : Budget r2492Packed 2492 r2492Den 2304 128 118 := @join r2492Packed 2492 r2492Den 2304 64 64 4 114 r2492S2304N64 r2492S2368N64
private theorem r2492S2432N128 : Budget r2492Packed 2492 r2492Den 2432 128 162 := @join r2492Packed 2492 r2492Den 2432 64 64 58 104 r2492S2432N64 r2492S2496N64
private theorem r2492S2560N128 : Budget r2492Packed 2492 r2492Den 2560 128 908 := @join r2492Packed 2492 r2492Den 2560 64 64 298 610 r2492S2560N64 r2492S2624N64
private theorem r2492S2304N256 : Budget r2492Packed 2492 r2492Den 2304 256 280 := @join r2492Packed 2492 r2492Den 2304 128 128 118 162 r2492S2304N128 r2492S2432N128
private theorem r2492S2560N148 : Budget r2492Packed 2492 r2492Den 2560 148 912 := @join r2492Packed 2492 r2492Den 2560 128 20 908 4 r2492S2560N128 r2492S2688N20
private theorem r2492S2304N404 : Budget r2492Packed 2492 r2492Den 2304 404 1192 := @join r2492Packed 2492 r2492Den 2304 256 148 280 912 r2492S2304N256 r2492S2560N148
theorem r2492Part3 : Budget r2492Packed 2492 r2492Den 2304 404 1192 := r2492S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
