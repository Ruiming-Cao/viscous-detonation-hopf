import Round2uBatch2313Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2313G144 : Budget r2313Packed 2313 r2313Den 2304 16 13 := by decide +kernel
private theorem r2313G145 : Budget r2313Packed 2313 r2313Den 2320 16 37 := by decide +kernel
private theorem r2313G146 : Budget r2313Packed 2313 r2313Den 2336 16 9 := by decide +kernel
private theorem r2313G147 : Budget r2313Packed 2313 r2313Den 2352 16 9 := by decide +kernel
private theorem r2313G148 : Budget r2313Packed 2313 r2313Den 2368 16 10 := by decide +kernel
private theorem r2313G149 : Budget r2313Packed 2313 r2313Den 2384 16 3 := by decide +kernel
private theorem r2313G150 : Budget r2313Packed 2313 r2313Den 2400 16 4 := by decide +kernel
private theorem r2313G151 : Budget r2313Packed 2313 r2313Den 2416 16 4 := by decide +kernel
private theorem r2313G152 : Budget r2313Packed 2313 r2313Den 2432 16 3 := by decide +kernel
private theorem r2313G153 : Budget r2313Packed 2313 r2313Den 2448 16 3 := by decide +kernel
private theorem r2313G154 : Budget r2313Packed 2313 r2313Den 2464 16 2 := by decide +kernel
private theorem r2313G155 : Budget r2313Packed 2313 r2313Den 2480 16 2 := by decide +kernel
private theorem r2313G156 : Budget r2313Packed 2313 r2313Den 2496 16 2 := by decide +kernel
private theorem r2313G157 : Budget r2313Packed 2313 r2313Den 2512 16 2 := by decide +kernel
private theorem r2313G158 : Budget r2313Packed 2313 r2313Den 2528 16 2 := by decide +kernel
private theorem r2313G159 : Budget r2313Packed 2313 r2313Den 2544 16 5 := by decide +kernel
private theorem r2313G160 : Budget r2313Packed 2313 r2313Den 2560 16 9 := by decide +kernel
private theorem r2313G161 : Budget r2313Packed 2313 r2313Den 2576 16 7 := by decide +kernel
private theorem r2313G162 : Budget r2313Packed 2313 r2313Den 2592 16 9 := by decide +kernel
private theorem r2313G163 : Budget r2313Packed 2313 r2313Den 2608 16 10 := by decide +kernel
private theorem r2313G164 : Budget r2313Packed 2313 r2313Den 2624 16 9 := by decide +kernel
private theorem r2313G165 : Budget r2313Packed 2313 r2313Den 2640 16 16 := by decide +kernel
private theorem r2313G166 : Budget r2313Packed 2313 r2313Den 2656 16 16 := by decide +kernel
private theorem r2313G167 : Budget r2313Packed 2313 r2313Den 2672 16 17 := by decide +kernel
private theorem r2313G168 : Budget r2313Packed 2313 r2313Den 2688 16 1 := by decide +kernel
private theorem r2313G169 : Budget r2313Packed 2313 r2313Den 2704 4 0 := by decide +kernel
private theorem r2313S2304N32 : Budget r2313Packed 2313 r2313Den 2304 32 50 := @join r2313Packed 2313 r2313Den 2304 16 16 13 37 r2313G144 r2313G145
private theorem r2313S2336N32 : Budget r2313Packed 2313 r2313Den 2336 32 18 := @join r2313Packed 2313 r2313Den 2336 16 16 9 9 r2313G146 r2313G147
private theorem r2313S2368N32 : Budget r2313Packed 2313 r2313Den 2368 32 13 := @join r2313Packed 2313 r2313Den 2368 16 16 10 3 r2313G148 r2313G149
private theorem r2313S2400N32 : Budget r2313Packed 2313 r2313Den 2400 32 8 := @join r2313Packed 2313 r2313Den 2400 16 16 4 4 r2313G150 r2313G151
private theorem r2313S2432N32 : Budget r2313Packed 2313 r2313Den 2432 32 6 := @join r2313Packed 2313 r2313Den 2432 16 16 3 3 r2313G152 r2313G153
private theorem r2313S2464N32 : Budget r2313Packed 2313 r2313Den 2464 32 4 := @join r2313Packed 2313 r2313Den 2464 16 16 2 2 r2313G154 r2313G155
private theorem r2313S2496N32 : Budget r2313Packed 2313 r2313Den 2496 32 4 := @join r2313Packed 2313 r2313Den 2496 16 16 2 2 r2313G156 r2313G157
private theorem r2313S2528N32 : Budget r2313Packed 2313 r2313Den 2528 32 7 := @join r2313Packed 2313 r2313Den 2528 16 16 2 5 r2313G158 r2313G159
private theorem r2313S2560N32 : Budget r2313Packed 2313 r2313Den 2560 32 16 := @join r2313Packed 2313 r2313Den 2560 16 16 9 7 r2313G160 r2313G161
private theorem r2313S2592N32 : Budget r2313Packed 2313 r2313Den 2592 32 19 := @join r2313Packed 2313 r2313Den 2592 16 16 9 10 r2313G162 r2313G163
private theorem r2313S2624N32 : Budget r2313Packed 2313 r2313Den 2624 32 25 := @join r2313Packed 2313 r2313Den 2624 16 16 9 16 r2313G164 r2313G165
private theorem r2313S2656N32 : Budget r2313Packed 2313 r2313Den 2656 32 33 := @join r2313Packed 2313 r2313Den 2656 16 16 16 17 r2313G166 r2313G167
private theorem r2313S2688N20 : Budget r2313Packed 2313 r2313Den 2688 20 1 := @join r2313Packed 2313 r2313Den 2688 16 4 1 0 r2313G168 r2313G169
private theorem r2313S2304N64 : Budget r2313Packed 2313 r2313Den 2304 64 68 := @join r2313Packed 2313 r2313Den 2304 32 32 50 18 r2313S2304N32 r2313S2336N32
private theorem r2313S2368N64 : Budget r2313Packed 2313 r2313Den 2368 64 21 := @join r2313Packed 2313 r2313Den 2368 32 32 13 8 r2313S2368N32 r2313S2400N32
private theorem r2313S2432N64 : Budget r2313Packed 2313 r2313Den 2432 64 10 := @join r2313Packed 2313 r2313Den 2432 32 32 6 4 r2313S2432N32 r2313S2464N32
private theorem r2313S2496N64 : Budget r2313Packed 2313 r2313Den 2496 64 11 := @join r2313Packed 2313 r2313Den 2496 32 32 4 7 r2313S2496N32 r2313S2528N32
private theorem r2313S2560N64 : Budget r2313Packed 2313 r2313Den 2560 64 35 := @join r2313Packed 2313 r2313Den 2560 32 32 16 19 r2313S2560N32 r2313S2592N32
private theorem r2313S2624N64 : Budget r2313Packed 2313 r2313Den 2624 64 58 := @join r2313Packed 2313 r2313Den 2624 32 32 25 33 r2313S2624N32 r2313S2656N32
private theorem r2313S2304N128 : Budget r2313Packed 2313 r2313Den 2304 128 89 := @join r2313Packed 2313 r2313Den 2304 64 64 68 21 r2313S2304N64 r2313S2368N64
private theorem r2313S2432N128 : Budget r2313Packed 2313 r2313Den 2432 128 21 := @join r2313Packed 2313 r2313Den 2432 64 64 10 11 r2313S2432N64 r2313S2496N64
private theorem r2313S2560N128 : Budget r2313Packed 2313 r2313Den 2560 128 93 := @join r2313Packed 2313 r2313Den 2560 64 64 35 58 r2313S2560N64 r2313S2624N64
private theorem r2313S2304N256 : Budget r2313Packed 2313 r2313Den 2304 256 110 := @join r2313Packed 2313 r2313Den 2304 128 128 89 21 r2313S2304N128 r2313S2432N128
private theorem r2313S2560N148 : Budget r2313Packed 2313 r2313Den 2560 148 94 := @join r2313Packed 2313 r2313Den 2560 128 20 93 1 r2313S2560N128 r2313S2688N20
private theorem r2313S2304N404 : Budget r2313Packed 2313 r2313Den 2304 404 204 := @join r2313Packed 2313 r2313Den 2304 256 148 110 94 r2313S2304N256 r2313S2560N148
theorem r2313Part3 : Budget r2313Packed 2313 r2313Den 2304 404 204 := r2313S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
