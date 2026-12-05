import Round2uBatch2373Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2373G144 : Budget r2373Packed 2373 r2373Den 2304 16 1 := by decide +kernel
private theorem r2373G145 : Budget r2373Packed 2373 r2373Den 2320 16 1 := by decide +kernel
private theorem r2373G146 : Budget r2373Packed 2373 r2373Den 2336 16 1 := by decide +kernel
private theorem r2373G147 : Budget r2373Packed 2373 r2373Den 2352 16 9 := by decide +kernel
private theorem r2373G148 : Budget r2373Packed 2373 r2373Den 2368 16 40 := by decide +kernel
private theorem r2373G149 : Budget r2373Packed 2373 r2373Den 2384 16 18 := by decide +kernel
private theorem r2373G150 : Budget r2373Packed 2373 r2373Den 2400 16 17 := by decide +kernel
private theorem r2373G151 : Budget r2373Packed 2373 r2373Den 2416 16 12 := by decide +kernel
private theorem r2373G152 : Budget r2373Packed 2373 r2373Den 2432 16 12 := by decide +kernel
private theorem r2373G153 : Budget r2373Packed 2373 r2373Den 2448 16 11 := by decide +kernel
private theorem r2373G154 : Budget r2373Packed 2373 r2373Den 2464 16 9 := by decide +kernel
private theorem r2373G155 : Budget r2373Packed 2373 r2373Den 2480 16 6 := by decide +kernel
private theorem r2373G156 : Budget r2373Packed 2373 r2373Den 2496 16 13 := by decide +kernel
private theorem r2373G157 : Budget r2373Packed 2373 r2373Den 2512 16 8 := by decide +kernel
private theorem r2373G158 : Budget r2373Packed 2373 r2373Den 2528 16 15 := by decide +kernel
private theorem r2373G159 : Budget r2373Packed 2373 r2373Den 2544 16 18 := by decide +kernel
private theorem r2373G160 : Budget r2373Packed 2373 r2373Den 2560 16 17 := by decide +kernel
private theorem r2373G161 : Budget r2373Packed 2373 r2373Den 2576 16 32 := by decide +kernel
private theorem r2373G162 : Budget r2373Packed 2373 r2373Den 2592 16 51 := by decide +kernel
private theorem r2373G163 : Budget r2373Packed 2373 r2373Den 2608 16 19 := by decide +kernel
private theorem r2373G164 : Budget r2373Packed 2373 r2373Den 2624 16 48 := by decide +kernel
private theorem r2373G165 : Budget r2373Packed 2373 r2373Den 2640 16 54 := by decide +kernel
private theorem r2373G166 : Budget r2373Packed 2373 r2373Den 2656 16 89 := by decide +kernel
private theorem r2373G167 : Budget r2373Packed 2373 r2373Den 2672 16 99 := by decide +kernel
private theorem r2373G168 : Budget r2373Packed 2373 r2373Den 2688 16 2 := by decide +kernel
private theorem r2373G169 : Budget r2373Packed 2373 r2373Den 2704 4 0 := by decide +kernel
private theorem r2373S2304N32 : Budget r2373Packed 2373 r2373Den 2304 32 2 := @join r2373Packed 2373 r2373Den 2304 16 16 1 1 r2373G144 r2373G145
private theorem r2373S2336N32 : Budget r2373Packed 2373 r2373Den 2336 32 10 := @join r2373Packed 2373 r2373Den 2336 16 16 1 9 r2373G146 r2373G147
private theorem r2373S2368N32 : Budget r2373Packed 2373 r2373Den 2368 32 58 := @join r2373Packed 2373 r2373Den 2368 16 16 40 18 r2373G148 r2373G149
private theorem r2373S2400N32 : Budget r2373Packed 2373 r2373Den 2400 32 29 := @join r2373Packed 2373 r2373Den 2400 16 16 17 12 r2373G150 r2373G151
private theorem r2373S2432N32 : Budget r2373Packed 2373 r2373Den 2432 32 23 := @join r2373Packed 2373 r2373Den 2432 16 16 12 11 r2373G152 r2373G153
private theorem r2373S2464N32 : Budget r2373Packed 2373 r2373Den 2464 32 15 := @join r2373Packed 2373 r2373Den 2464 16 16 9 6 r2373G154 r2373G155
private theorem r2373S2496N32 : Budget r2373Packed 2373 r2373Den 2496 32 21 := @join r2373Packed 2373 r2373Den 2496 16 16 13 8 r2373G156 r2373G157
private theorem r2373S2528N32 : Budget r2373Packed 2373 r2373Den 2528 32 33 := @join r2373Packed 2373 r2373Den 2528 16 16 15 18 r2373G158 r2373G159
private theorem r2373S2560N32 : Budget r2373Packed 2373 r2373Den 2560 32 49 := @join r2373Packed 2373 r2373Den 2560 16 16 17 32 r2373G160 r2373G161
private theorem r2373S2592N32 : Budget r2373Packed 2373 r2373Den 2592 32 70 := @join r2373Packed 2373 r2373Den 2592 16 16 51 19 r2373G162 r2373G163
private theorem r2373S2624N32 : Budget r2373Packed 2373 r2373Den 2624 32 102 := @join r2373Packed 2373 r2373Den 2624 16 16 48 54 r2373G164 r2373G165
private theorem r2373S2656N32 : Budget r2373Packed 2373 r2373Den 2656 32 188 := @join r2373Packed 2373 r2373Den 2656 16 16 89 99 r2373G166 r2373G167
private theorem r2373S2688N20 : Budget r2373Packed 2373 r2373Den 2688 20 2 := @join r2373Packed 2373 r2373Den 2688 16 4 2 0 r2373G168 r2373G169
private theorem r2373S2304N64 : Budget r2373Packed 2373 r2373Den 2304 64 12 := @join r2373Packed 2373 r2373Den 2304 32 32 2 10 r2373S2304N32 r2373S2336N32
private theorem r2373S2368N64 : Budget r2373Packed 2373 r2373Den 2368 64 87 := @join r2373Packed 2373 r2373Den 2368 32 32 58 29 r2373S2368N32 r2373S2400N32
private theorem r2373S2432N64 : Budget r2373Packed 2373 r2373Den 2432 64 38 := @join r2373Packed 2373 r2373Den 2432 32 32 23 15 r2373S2432N32 r2373S2464N32
private theorem r2373S2496N64 : Budget r2373Packed 2373 r2373Den 2496 64 54 := @join r2373Packed 2373 r2373Den 2496 32 32 21 33 r2373S2496N32 r2373S2528N32
private theorem r2373S2560N64 : Budget r2373Packed 2373 r2373Den 2560 64 119 := @join r2373Packed 2373 r2373Den 2560 32 32 49 70 r2373S2560N32 r2373S2592N32
private theorem r2373S2624N64 : Budget r2373Packed 2373 r2373Den 2624 64 290 := @join r2373Packed 2373 r2373Den 2624 32 32 102 188 r2373S2624N32 r2373S2656N32
private theorem r2373S2304N128 : Budget r2373Packed 2373 r2373Den 2304 128 99 := @join r2373Packed 2373 r2373Den 2304 64 64 12 87 r2373S2304N64 r2373S2368N64
private theorem r2373S2432N128 : Budget r2373Packed 2373 r2373Den 2432 128 92 := @join r2373Packed 2373 r2373Den 2432 64 64 38 54 r2373S2432N64 r2373S2496N64
private theorem r2373S2560N128 : Budget r2373Packed 2373 r2373Den 2560 128 409 := @join r2373Packed 2373 r2373Den 2560 64 64 119 290 r2373S2560N64 r2373S2624N64
private theorem r2373S2304N256 : Budget r2373Packed 2373 r2373Den 2304 256 191 := @join r2373Packed 2373 r2373Den 2304 128 128 99 92 r2373S2304N128 r2373S2432N128
private theorem r2373S2560N148 : Budget r2373Packed 2373 r2373Den 2560 148 411 := @join r2373Packed 2373 r2373Den 2560 128 20 409 2 r2373S2560N128 r2373S2688N20
private theorem r2373S2304N404 : Budget r2373Packed 2373 r2373Den 2304 404 602 := @join r2373Packed 2373 r2373Den 2304 256 148 191 411 r2373S2304N256 r2373S2560N148
theorem r2373Part3 : Budget r2373Packed 2373 r2373Den 2304 404 602 := r2373S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
