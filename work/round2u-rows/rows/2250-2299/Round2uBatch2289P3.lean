import Round2uBatch2289Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2289G144 : Budget r2289Packed 2289 r2289Den 2304 16 15 := by decide +kernel
private theorem r2289G145 : Budget r2289Packed 2289 r2289Den 2320 16 11 := by decide +kernel
private theorem r2289G146 : Budget r2289Packed 2289 r2289Den 2336 16 6 := by decide +kernel
private theorem r2289G147 : Budget r2289Packed 2289 r2289Den 2352 16 4 := by decide +kernel
private theorem r2289G148 : Budget r2289Packed 2289 r2289Den 2368 16 4 := by decide +kernel
private theorem r2289G149 : Budget r2289Packed 2289 r2289Den 2384 16 2 := by decide +kernel
private theorem r2289G150 : Budget r2289Packed 2289 r2289Den 2400 16 3 := by decide +kernel
private theorem r2289G151 : Budget r2289Packed 2289 r2289Den 2416 16 2 := by decide +kernel
private theorem r2289G152 : Budget r2289Packed 2289 r2289Den 2432 16 2 := by decide +kernel
private theorem r2289G153 : Budget r2289Packed 2289 r2289Den 2448 16 1 := by decide +kernel
private theorem r2289G154 : Budget r2289Packed 2289 r2289Den 2464 16 2 := by decide +kernel
private theorem r2289G155 : Budget r2289Packed 2289 r2289Den 2480 16 1 := by decide +kernel
private theorem r2289G156 : Budget r2289Packed 2289 r2289Den 2496 16 2 := by decide +kernel
private theorem r2289G157 : Budget r2289Packed 2289 r2289Den 2512 16 1 := by decide +kernel
private theorem r2289G158 : Budget r2289Packed 2289 r2289Den 2528 16 1 := by decide +kernel
private theorem r2289G159 : Budget r2289Packed 2289 r2289Den 2544 16 3 := by decide +kernel
private theorem r2289G160 : Budget r2289Packed 2289 r2289Den 2560 16 2 := by decide +kernel
private theorem r2289G161 : Budget r2289Packed 2289 r2289Den 2576 16 5 := by decide +kernel
private theorem r2289G162 : Budget r2289Packed 2289 r2289Den 2592 16 5 := by decide +kernel
private theorem r2289G163 : Budget r2289Packed 2289 r2289Den 2608 16 5 := by decide +kernel
private theorem r2289G164 : Budget r2289Packed 2289 r2289Den 2624 16 4 := by decide +kernel
private theorem r2289G165 : Budget r2289Packed 2289 r2289Den 2640 16 9 := by decide +kernel
private theorem r2289G166 : Budget r2289Packed 2289 r2289Den 2656 16 17 := by decide +kernel
private theorem r2289G167 : Budget r2289Packed 2289 r2289Den 2672 16 11 := by decide +kernel
private theorem r2289G168 : Budget r2289Packed 2289 r2289Den 2688 16 1 := by decide +kernel
private theorem r2289G169 : Budget r2289Packed 2289 r2289Den 2704 4 0 := by decide +kernel
private theorem r2289S2304N32 : Budget r2289Packed 2289 r2289Den 2304 32 26 := @join r2289Packed 2289 r2289Den 2304 16 16 15 11 r2289G144 r2289G145
private theorem r2289S2336N32 : Budget r2289Packed 2289 r2289Den 2336 32 10 := @join r2289Packed 2289 r2289Den 2336 16 16 6 4 r2289G146 r2289G147
private theorem r2289S2368N32 : Budget r2289Packed 2289 r2289Den 2368 32 6 := @join r2289Packed 2289 r2289Den 2368 16 16 4 2 r2289G148 r2289G149
private theorem r2289S2400N32 : Budget r2289Packed 2289 r2289Den 2400 32 5 := @join r2289Packed 2289 r2289Den 2400 16 16 3 2 r2289G150 r2289G151
private theorem r2289S2432N32 : Budget r2289Packed 2289 r2289Den 2432 32 3 := @join r2289Packed 2289 r2289Den 2432 16 16 2 1 r2289G152 r2289G153
private theorem r2289S2464N32 : Budget r2289Packed 2289 r2289Den 2464 32 3 := @join r2289Packed 2289 r2289Den 2464 16 16 2 1 r2289G154 r2289G155
private theorem r2289S2496N32 : Budget r2289Packed 2289 r2289Den 2496 32 3 := @join r2289Packed 2289 r2289Den 2496 16 16 2 1 r2289G156 r2289G157
private theorem r2289S2528N32 : Budget r2289Packed 2289 r2289Den 2528 32 4 := @join r2289Packed 2289 r2289Den 2528 16 16 1 3 r2289G158 r2289G159
private theorem r2289S2560N32 : Budget r2289Packed 2289 r2289Den 2560 32 7 := @join r2289Packed 2289 r2289Den 2560 16 16 2 5 r2289G160 r2289G161
private theorem r2289S2592N32 : Budget r2289Packed 2289 r2289Den 2592 32 10 := @join r2289Packed 2289 r2289Den 2592 16 16 5 5 r2289G162 r2289G163
private theorem r2289S2624N32 : Budget r2289Packed 2289 r2289Den 2624 32 13 := @join r2289Packed 2289 r2289Den 2624 16 16 4 9 r2289G164 r2289G165
private theorem r2289S2656N32 : Budget r2289Packed 2289 r2289Den 2656 32 28 := @join r2289Packed 2289 r2289Den 2656 16 16 17 11 r2289G166 r2289G167
private theorem r2289S2688N20 : Budget r2289Packed 2289 r2289Den 2688 20 1 := @join r2289Packed 2289 r2289Den 2688 16 4 1 0 r2289G168 r2289G169
private theorem r2289S2304N64 : Budget r2289Packed 2289 r2289Den 2304 64 36 := @join r2289Packed 2289 r2289Den 2304 32 32 26 10 r2289S2304N32 r2289S2336N32
private theorem r2289S2368N64 : Budget r2289Packed 2289 r2289Den 2368 64 11 := @join r2289Packed 2289 r2289Den 2368 32 32 6 5 r2289S2368N32 r2289S2400N32
private theorem r2289S2432N64 : Budget r2289Packed 2289 r2289Den 2432 64 6 := @join r2289Packed 2289 r2289Den 2432 32 32 3 3 r2289S2432N32 r2289S2464N32
private theorem r2289S2496N64 : Budget r2289Packed 2289 r2289Den 2496 64 7 := @join r2289Packed 2289 r2289Den 2496 32 32 3 4 r2289S2496N32 r2289S2528N32
private theorem r2289S2560N64 : Budget r2289Packed 2289 r2289Den 2560 64 17 := @join r2289Packed 2289 r2289Den 2560 32 32 7 10 r2289S2560N32 r2289S2592N32
private theorem r2289S2624N64 : Budget r2289Packed 2289 r2289Den 2624 64 41 := @join r2289Packed 2289 r2289Den 2624 32 32 13 28 r2289S2624N32 r2289S2656N32
private theorem r2289S2304N128 : Budget r2289Packed 2289 r2289Den 2304 128 47 := @join r2289Packed 2289 r2289Den 2304 64 64 36 11 r2289S2304N64 r2289S2368N64
private theorem r2289S2432N128 : Budget r2289Packed 2289 r2289Den 2432 128 13 := @join r2289Packed 2289 r2289Den 2432 64 64 6 7 r2289S2432N64 r2289S2496N64
private theorem r2289S2560N128 : Budget r2289Packed 2289 r2289Den 2560 128 58 := @join r2289Packed 2289 r2289Den 2560 64 64 17 41 r2289S2560N64 r2289S2624N64
private theorem r2289S2304N256 : Budget r2289Packed 2289 r2289Den 2304 256 60 := @join r2289Packed 2289 r2289Den 2304 128 128 47 13 r2289S2304N128 r2289S2432N128
private theorem r2289S2560N148 : Budget r2289Packed 2289 r2289Den 2560 148 59 := @join r2289Packed 2289 r2289Den 2560 128 20 58 1 r2289S2560N128 r2289S2688N20
private theorem r2289S2304N404 : Budget r2289Packed 2289 r2289Den 2304 404 119 := @join r2289Packed 2289 r2289Den 2304 256 148 60 59 r2289S2304N256 r2289S2560N148
theorem r2289Part3 : Budget r2289Packed 2289 r2289Den 2304 404 119 := r2289S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
