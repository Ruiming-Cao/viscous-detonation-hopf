import Round2uBatch2351Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2351G144 : Budget r2351Packed 2351 r2351Den 2304 16 2 := by decide +kernel
private theorem r2351G145 : Budget r2351Packed 2351 r2351Den 2320 16 16 := by decide +kernel
private theorem r2351G146 : Budget r2351Packed 2351 r2351Den 2336 16 43 := by decide +kernel
private theorem r2351G147 : Budget r2351Packed 2351 r2351Den 2352 16 22 := by decide +kernel
private theorem r2351G148 : Budget r2351Packed 2351 r2351Den 2368 16 7 := by decide +kernel
private theorem r2351G149 : Budget r2351Packed 2351 r2351Den 2384 16 4 := by decide +kernel
private theorem r2351G150 : Budget r2351Packed 2351 r2351Den 2400 16 4 := by decide +kernel
private theorem r2351G151 : Budget r2351Packed 2351 r2351Den 2416 16 5 := by decide +kernel
private theorem r2351G152 : Budget r2351Packed 2351 r2351Den 2432 16 4 := by decide +kernel
private theorem r2351G153 : Budget r2351Packed 2351 r2351Den 2448 16 3 := by decide +kernel
private theorem r2351G154 : Budget r2351Packed 2351 r2351Den 2464 16 3 := by decide +kernel
private theorem r2351G155 : Budget r2351Packed 2351 r2351Den 2480 16 4 := by decide +kernel
private theorem r2351G156 : Budget r2351Packed 2351 r2351Den 2496 16 3 := by decide +kernel
private theorem r2351G157 : Budget r2351Packed 2351 r2351Den 2512 16 5 := by decide +kernel
private theorem r2351G158 : Budget r2351Packed 2351 r2351Den 2528 16 4 := by decide +kernel
private theorem r2351G159 : Budget r2351Packed 2351 r2351Den 2544 16 4 := by decide +kernel
private theorem r2351G160 : Budget r2351Packed 2351 r2351Den 2560 16 6 := by decide +kernel
private theorem r2351G161 : Budget r2351Packed 2351 r2351Den 2576 16 10 := by decide +kernel
private theorem r2351G162 : Budget r2351Packed 2351 r2351Den 2592 16 11 := by decide +kernel
private theorem r2351G163 : Budget r2351Packed 2351 r2351Den 2608 16 11 := by decide +kernel
private theorem r2351G164 : Budget r2351Packed 2351 r2351Den 2624 16 31 := by decide +kernel
private theorem r2351G165 : Budget r2351Packed 2351 r2351Den 2640 16 21 := by decide +kernel
private theorem r2351G166 : Budget r2351Packed 2351 r2351Den 2656 16 37 := by decide +kernel
private theorem r2351G167 : Budget r2351Packed 2351 r2351Den 2672 16 24 := by decide +kernel
private theorem r2351G168 : Budget r2351Packed 2351 r2351Den 2688 16 1 := by decide +kernel
private theorem r2351G169 : Budget r2351Packed 2351 r2351Den 2704 4 0 := by decide +kernel
private theorem r2351S2304N32 : Budget r2351Packed 2351 r2351Den 2304 32 18 := @join r2351Packed 2351 r2351Den 2304 16 16 2 16 r2351G144 r2351G145
private theorem r2351S2336N32 : Budget r2351Packed 2351 r2351Den 2336 32 65 := @join r2351Packed 2351 r2351Den 2336 16 16 43 22 r2351G146 r2351G147
private theorem r2351S2368N32 : Budget r2351Packed 2351 r2351Den 2368 32 11 := @join r2351Packed 2351 r2351Den 2368 16 16 7 4 r2351G148 r2351G149
private theorem r2351S2400N32 : Budget r2351Packed 2351 r2351Den 2400 32 9 := @join r2351Packed 2351 r2351Den 2400 16 16 4 5 r2351G150 r2351G151
private theorem r2351S2432N32 : Budget r2351Packed 2351 r2351Den 2432 32 7 := @join r2351Packed 2351 r2351Den 2432 16 16 4 3 r2351G152 r2351G153
private theorem r2351S2464N32 : Budget r2351Packed 2351 r2351Den 2464 32 7 := @join r2351Packed 2351 r2351Den 2464 16 16 3 4 r2351G154 r2351G155
private theorem r2351S2496N32 : Budget r2351Packed 2351 r2351Den 2496 32 8 := @join r2351Packed 2351 r2351Den 2496 16 16 3 5 r2351G156 r2351G157
private theorem r2351S2528N32 : Budget r2351Packed 2351 r2351Den 2528 32 8 := @join r2351Packed 2351 r2351Den 2528 16 16 4 4 r2351G158 r2351G159
private theorem r2351S2560N32 : Budget r2351Packed 2351 r2351Den 2560 32 16 := @join r2351Packed 2351 r2351Den 2560 16 16 6 10 r2351G160 r2351G161
private theorem r2351S2592N32 : Budget r2351Packed 2351 r2351Den 2592 32 22 := @join r2351Packed 2351 r2351Den 2592 16 16 11 11 r2351G162 r2351G163
private theorem r2351S2624N32 : Budget r2351Packed 2351 r2351Den 2624 32 52 := @join r2351Packed 2351 r2351Den 2624 16 16 31 21 r2351G164 r2351G165
private theorem r2351S2656N32 : Budget r2351Packed 2351 r2351Den 2656 32 61 := @join r2351Packed 2351 r2351Den 2656 16 16 37 24 r2351G166 r2351G167
private theorem r2351S2688N20 : Budget r2351Packed 2351 r2351Den 2688 20 1 := @join r2351Packed 2351 r2351Den 2688 16 4 1 0 r2351G168 r2351G169
private theorem r2351S2304N64 : Budget r2351Packed 2351 r2351Den 2304 64 83 := @join r2351Packed 2351 r2351Den 2304 32 32 18 65 r2351S2304N32 r2351S2336N32
private theorem r2351S2368N64 : Budget r2351Packed 2351 r2351Den 2368 64 20 := @join r2351Packed 2351 r2351Den 2368 32 32 11 9 r2351S2368N32 r2351S2400N32
private theorem r2351S2432N64 : Budget r2351Packed 2351 r2351Den 2432 64 14 := @join r2351Packed 2351 r2351Den 2432 32 32 7 7 r2351S2432N32 r2351S2464N32
private theorem r2351S2496N64 : Budget r2351Packed 2351 r2351Den 2496 64 16 := @join r2351Packed 2351 r2351Den 2496 32 32 8 8 r2351S2496N32 r2351S2528N32
private theorem r2351S2560N64 : Budget r2351Packed 2351 r2351Den 2560 64 38 := @join r2351Packed 2351 r2351Den 2560 32 32 16 22 r2351S2560N32 r2351S2592N32
private theorem r2351S2624N64 : Budget r2351Packed 2351 r2351Den 2624 64 113 := @join r2351Packed 2351 r2351Den 2624 32 32 52 61 r2351S2624N32 r2351S2656N32
private theorem r2351S2304N128 : Budget r2351Packed 2351 r2351Den 2304 128 103 := @join r2351Packed 2351 r2351Den 2304 64 64 83 20 r2351S2304N64 r2351S2368N64
private theorem r2351S2432N128 : Budget r2351Packed 2351 r2351Den 2432 128 30 := @join r2351Packed 2351 r2351Den 2432 64 64 14 16 r2351S2432N64 r2351S2496N64
private theorem r2351S2560N128 : Budget r2351Packed 2351 r2351Den 2560 128 151 := @join r2351Packed 2351 r2351Den 2560 64 64 38 113 r2351S2560N64 r2351S2624N64
private theorem r2351S2304N256 : Budget r2351Packed 2351 r2351Den 2304 256 133 := @join r2351Packed 2351 r2351Den 2304 128 128 103 30 r2351S2304N128 r2351S2432N128
private theorem r2351S2560N148 : Budget r2351Packed 2351 r2351Den 2560 148 152 := @join r2351Packed 2351 r2351Den 2560 128 20 151 1 r2351S2560N128 r2351S2688N20
private theorem r2351S2304N404 : Budget r2351Packed 2351 r2351Den 2304 404 285 := @join r2351Packed 2351 r2351Den 2304 256 148 133 152 r2351S2304N256 r2351S2560N148
theorem r2351Part3 : Budget r2351Packed 2351 r2351Den 2304 404 285 := r2351S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
