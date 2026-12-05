import Round2uBatch2353Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2353G144 : Budget r2353Packed 2353 r2353Den 2304 16 1 := by decide +kernel
private theorem r2353G145 : Budget r2353Packed 2353 r2353Den 2320 16 1 := by decide +kernel
private theorem r2353G146 : Budget r2353Packed 2353 r2353Den 2336 16 14 := by decide +kernel
private theorem r2353G147 : Budget r2353Packed 2353 r2353Den 2352 16 25 := by decide +kernel
private theorem r2353G148 : Budget r2353Packed 2353 r2353Den 2368 16 20 := by decide +kernel
private theorem r2353G149 : Budget r2353Packed 2353 r2353Den 2384 16 11 := by decide +kernel
private theorem r2353G150 : Budget r2353Packed 2353 r2353Den 2400 16 9 := by decide +kernel
private theorem r2353G151 : Budget r2353Packed 2353 r2353Den 2416 16 6 := by decide +kernel
private theorem r2353G152 : Budget r2353Packed 2353 r2353Den 2432 16 10 := by decide +kernel
private theorem r2353G153 : Budget r2353Packed 2353 r2353Den 2448 16 7 := by decide +kernel
private theorem r2353G154 : Budget r2353Packed 2353 r2353Den 2464 16 4 := by decide +kernel
private theorem r2353G155 : Budget r2353Packed 2353 r2353Den 2480 16 6 := by decide +kernel
private theorem r2353G156 : Budget r2353Packed 2353 r2353Den 2496 16 4 := by decide +kernel
private theorem r2353G157 : Budget r2353Packed 2353 r2353Den 2512 16 5 := by decide +kernel
private theorem r2353G158 : Budget r2353Packed 2353 r2353Den 2528 16 9 := by decide +kernel
private theorem r2353G159 : Budget r2353Packed 2353 r2353Den 2544 16 12 := by decide +kernel
private theorem r2353G160 : Budget r2353Packed 2353 r2353Den 2560 16 13 := by decide +kernel
private theorem r2353G161 : Budget r2353Packed 2353 r2353Den 2576 16 23 := by decide +kernel
private theorem r2353G162 : Budget r2353Packed 2353 r2353Den 2592 16 29 := by decide +kernel
private theorem r2353G163 : Budget r2353Packed 2353 r2353Den 2608 16 21 := by decide +kernel
private theorem r2353G164 : Budget r2353Packed 2353 r2353Den 2624 16 49 := by decide +kernel
private theorem r2353G165 : Budget r2353Packed 2353 r2353Den 2640 16 43 := by decide +kernel
private theorem r2353G166 : Budget r2353Packed 2353 r2353Den 2656 16 47 := by decide +kernel
private theorem r2353G167 : Budget r2353Packed 2353 r2353Den 2672 16 32 := by decide +kernel
private theorem r2353G168 : Budget r2353Packed 2353 r2353Den 2688 16 2 := by decide +kernel
private theorem r2353G169 : Budget r2353Packed 2353 r2353Den 2704 4 0 := by decide +kernel
private theorem r2353S2304N32 : Budget r2353Packed 2353 r2353Den 2304 32 2 := @join r2353Packed 2353 r2353Den 2304 16 16 1 1 r2353G144 r2353G145
private theorem r2353S2336N32 : Budget r2353Packed 2353 r2353Den 2336 32 39 := @join r2353Packed 2353 r2353Den 2336 16 16 14 25 r2353G146 r2353G147
private theorem r2353S2368N32 : Budget r2353Packed 2353 r2353Den 2368 32 31 := @join r2353Packed 2353 r2353Den 2368 16 16 20 11 r2353G148 r2353G149
private theorem r2353S2400N32 : Budget r2353Packed 2353 r2353Den 2400 32 15 := @join r2353Packed 2353 r2353Den 2400 16 16 9 6 r2353G150 r2353G151
private theorem r2353S2432N32 : Budget r2353Packed 2353 r2353Den 2432 32 17 := @join r2353Packed 2353 r2353Den 2432 16 16 10 7 r2353G152 r2353G153
private theorem r2353S2464N32 : Budget r2353Packed 2353 r2353Den 2464 32 10 := @join r2353Packed 2353 r2353Den 2464 16 16 4 6 r2353G154 r2353G155
private theorem r2353S2496N32 : Budget r2353Packed 2353 r2353Den 2496 32 9 := @join r2353Packed 2353 r2353Den 2496 16 16 4 5 r2353G156 r2353G157
private theorem r2353S2528N32 : Budget r2353Packed 2353 r2353Den 2528 32 21 := @join r2353Packed 2353 r2353Den 2528 16 16 9 12 r2353G158 r2353G159
private theorem r2353S2560N32 : Budget r2353Packed 2353 r2353Den 2560 32 36 := @join r2353Packed 2353 r2353Den 2560 16 16 13 23 r2353G160 r2353G161
private theorem r2353S2592N32 : Budget r2353Packed 2353 r2353Den 2592 32 50 := @join r2353Packed 2353 r2353Den 2592 16 16 29 21 r2353G162 r2353G163
private theorem r2353S2624N32 : Budget r2353Packed 2353 r2353Den 2624 32 92 := @join r2353Packed 2353 r2353Den 2624 16 16 49 43 r2353G164 r2353G165
private theorem r2353S2656N32 : Budget r2353Packed 2353 r2353Den 2656 32 79 := @join r2353Packed 2353 r2353Den 2656 16 16 47 32 r2353G166 r2353G167
private theorem r2353S2688N20 : Budget r2353Packed 2353 r2353Den 2688 20 2 := @join r2353Packed 2353 r2353Den 2688 16 4 2 0 r2353G168 r2353G169
private theorem r2353S2304N64 : Budget r2353Packed 2353 r2353Den 2304 64 41 := @join r2353Packed 2353 r2353Den 2304 32 32 2 39 r2353S2304N32 r2353S2336N32
private theorem r2353S2368N64 : Budget r2353Packed 2353 r2353Den 2368 64 46 := @join r2353Packed 2353 r2353Den 2368 32 32 31 15 r2353S2368N32 r2353S2400N32
private theorem r2353S2432N64 : Budget r2353Packed 2353 r2353Den 2432 64 27 := @join r2353Packed 2353 r2353Den 2432 32 32 17 10 r2353S2432N32 r2353S2464N32
private theorem r2353S2496N64 : Budget r2353Packed 2353 r2353Den 2496 64 30 := @join r2353Packed 2353 r2353Den 2496 32 32 9 21 r2353S2496N32 r2353S2528N32
private theorem r2353S2560N64 : Budget r2353Packed 2353 r2353Den 2560 64 86 := @join r2353Packed 2353 r2353Den 2560 32 32 36 50 r2353S2560N32 r2353S2592N32
private theorem r2353S2624N64 : Budget r2353Packed 2353 r2353Den 2624 64 171 := @join r2353Packed 2353 r2353Den 2624 32 32 92 79 r2353S2624N32 r2353S2656N32
private theorem r2353S2304N128 : Budget r2353Packed 2353 r2353Den 2304 128 87 := @join r2353Packed 2353 r2353Den 2304 64 64 41 46 r2353S2304N64 r2353S2368N64
private theorem r2353S2432N128 : Budget r2353Packed 2353 r2353Den 2432 128 57 := @join r2353Packed 2353 r2353Den 2432 64 64 27 30 r2353S2432N64 r2353S2496N64
private theorem r2353S2560N128 : Budget r2353Packed 2353 r2353Den 2560 128 257 := @join r2353Packed 2353 r2353Den 2560 64 64 86 171 r2353S2560N64 r2353S2624N64
private theorem r2353S2304N256 : Budget r2353Packed 2353 r2353Den 2304 256 144 := @join r2353Packed 2353 r2353Den 2304 128 128 87 57 r2353S2304N128 r2353S2432N128
private theorem r2353S2560N148 : Budget r2353Packed 2353 r2353Den 2560 148 259 := @join r2353Packed 2353 r2353Den 2560 128 20 257 2 r2353S2560N128 r2353S2688N20
private theorem r2353S2304N404 : Budget r2353Packed 2353 r2353Den 2304 404 403 := @join r2353Packed 2353 r2353Den 2304 256 148 144 259 r2353S2304N256 r2353S2560N148
theorem r2353Part3 : Budget r2353Packed 2353 r2353Den 2304 404 403 := r2353S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
