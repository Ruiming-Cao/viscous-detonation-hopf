import Round2uBatch2338Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2338G144 : Budget r2338Packed 2338 r2338Den 2304 16 4 := by decide +kernel
private theorem r2338G145 : Budget r2338Packed 2338 r2338Den 2320 16 35 := by decide +kernel
private theorem r2338G146 : Budget r2338Packed 2338 r2338Den 2336 16 44 := by decide +kernel
private theorem r2338G147 : Budget r2338Packed 2338 r2338Den 2352 16 23 := by decide +kernel
private theorem r2338G148 : Budget r2338Packed 2338 r2338Den 2368 16 24 := by decide +kernel
private theorem r2338G149 : Budget r2338Packed 2338 r2338Den 2384 16 15 := by decide +kernel
private theorem r2338G150 : Budget r2338Packed 2338 r2338Den 2400 16 11 := by decide +kernel
private theorem r2338G151 : Budget r2338Packed 2338 r2338Den 2416 16 8 := by decide +kernel
private theorem r2338G152 : Budget r2338Packed 2338 r2338Den 2432 16 8 := by decide +kernel
private theorem r2338G153 : Budget r2338Packed 2338 r2338Den 2448 16 6 := by decide +kernel
private theorem r2338G154 : Budget r2338Packed 2338 r2338Den 2464 16 6 := by decide +kernel
private theorem r2338G155 : Budget r2338Packed 2338 r2338Den 2480 16 7 := by decide +kernel
private theorem r2338G156 : Budget r2338Packed 2338 r2338Den 2496 16 9 := by decide +kernel
private theorem r2338G157 : Budget r2338Packed 2338 r2338Den 2512 16 9 := by decide +kernel
private theorem r2338G158 : Budget r2338Packed 2338 r2338Den 2528 16 6 := by decide +kernel
private theorem r2338G159 : Budget r2338Packed 2338 r2338Den 2544 16 8 := by decide +kernel
private theorem r2338G160 : Budget r2338Packed 2338 r2338Den 2560 16 27 := by decide +kernel
private theorem r2338G161 : Budget r2338Packed 2338 r2338Den 2576 16 25 := by decide +kernel
private theorem r2338G162 : Budget r2338Packed 2338 r2338Den 2592 16 20 := by decide +kernel
private theorem r2338G163 : Budget r2338Packed 2338 r2338Den 2608 16 33 := by decide +kernel
private theorem r2338G164 : Budget r2338Packed 2338 r2338Den 2624 16 35 := by decide +kernel
private theorem r2338G165 : Budget r2338Packed 2338 r2338Den 2640 16 43 := by decide +kernel
private theorem r2338G166 : Budget r2338Packed 2338 r2338Den 2656 16 83 := by decide +kernel
private theorem r2338G167 : Budget r2338Packed 2338 r2338Den 2672 16 83 := by decide +kernel
private theorem r2338G168 : Budget r2338Packed 2338 r2338Den 2688 16 2 := by decide +kernel
private theorem r2338G169 : Budget r2338Packed 2338 r2338Den 2704 4 0 := by decide +kernel
private theorem r2338S2304N32 : Budget r2338Packed 2338 r2338Den 2304 32 39 := @join r2338Packed 2338 r2338Den 2304 16 16 4 35 r2338G144 r2338G145
private theorem r2338S2336N32 : Budget r2338Packed 2338 r2338Den 2336 32 67 := @join r2338Packed 2338 r2338Den 2336 16 16 44 23 r2338G146 r2338G147
private theorem r2338S2368N32 : Budget r2338Packed 2338 r2338Den 2368 32 39 := @join r2338Packed 2338 r2338Den 2368 16 16 24 15 r2338G148 r2338G149
private theorem r2338S2400N32 : Budget r2338Packed 2338 r2338Den 2400 32 19 := @join r2338Packed 2338 r2338Den 2400 16 16 11 8 r2338G150 r2338G151
private theorem r2338S2432N32 : Budget r2338Packed 2338 r2338Den 2432 32 14 := @join r2338Packed 2338 r2338Den 2432 16 16 8 6 r2338G152 r2338G153
private theorem r2338S2464N32 : Budget r2338Packed 2338 r2338Den 2464 32 13 := @join r2338Packed 2338 r2338Den 2464 16 16 6 7 r2338G154 r2338G155
private theorem r2338S2496N32 : Budget r2338Packed 2338 r2338Den 2496 32 18 := @join r2338Packed 2338 r2338Den 2496 16 16 9 9 r2338G156 r2338G157
private theorem r2338S2528N32 : Budget r2338Packed 2338 r2338Den 2528 32 14 := @join r2338Packed 2338 r2338Den 2528 16 16 6 8 r2338G158 r2338G159
private theorem r2338S2560N32 : Budget r2338Packed 2338 r2338Den 2560 32 52 := @join r2338Packed 2338 r2338Den 2560 16 16 27 25 r2338G160 r2338G161
private theorem r2338S2592N32 : Budget r2338Packed 2338 r2338Den 2592 32 53 := @join r2338Packed 2338 r2338Den 2592 16 16 20 33 r2338G162 r2338G163
private theorem r2338S2624N32 : Budget r2338Packed 2338 r2338Den 2624 32 78 := @join r2338Packed 2338 r2338Den 2624 16 16 35 43 r2338G164 r2338G165
private theorem r2338S2656N32 : Budget r2338Packed 2338 r2338Den 2656 32 166 := @join r2338Packed 2338 r2338Den 2656 16 16 83 83 r2338G166 r2338G167
private theorem r2338S2688N20 : Budget r2338Packed 2338 r2338Den 2688 20 2 := @join r2338Packed 2338 r2338Den 2688 16 4 2 0 r2338G168 r2338G169
private theorem r2338S2304N64 : Budget r2338Packed 2338 r2338Den 2304 64 106 := @join r2338Packed 2338 r2338Den 2304 32 32 39 67 r2338S2304N32 r2338S2336N32
private theorem r2338S2368N64 : Budget r2338Packed 2338 r2338Den 2368 64 58 := @join r2338Packed 2338 r2338Den 2368 32 32 39 19 r2338S2368N32 r2338S2400N32
private theorem r2338S2432N64 : Budget r2338Packed 2338 r2338Den 2432 64 27 := @join r2338Packed 2338 r2338Den 2432 32 32 14 13 r2338S2432N32 r2338S2464N32
private theorem r2338S2496N64 : Budget r2338Packed 2338 r2338Den 2496 64 32 := @join r2338Packed 2338 r2338Den 2496 32 32 18 14 r2338S2496N32 r2338S2528N32
private theorem r2338S2560N64 : Budget r2338Packed 2338 r2338Den 2560 64 105 := @join r2338Packed 2338 r2338Den 2560 32 32 52 53 r2338S2560N32 r2338S2592N32
private theorem r2338S2624N64 : Budget r2338Packed 2338 r2338Den 2624 64 244 := @join r2338Packed 2338 r2338Den 2624 32 32 78 166 r2338S2624N32 r2338S2656N32
private theorem r2338S2304N128 : Budget r2338Packed 2338 r2338Den 2304 128 164 := @join r2338Packed 2338 r2338Den 2304 64 64 106 58 r2338S2304N64 r2338S2368N64
private theorem r2338S2432N128 : Budget r2338Packed 2338 r2338Den 2432 128 59 := @join r2338Packed 2338 r2338Den 2432 64 64 27 32 r2338S2432N64 r2338S2496N64
private theorem r2338S2560N128 : Budget r2338Packed 2338 r2338Den 2560 128 349 := @join r2338Packed 2338 r2338Den 2560 64 64 105 244 r2338S2560N64 r2338S2624N64
private theorem r2338S2304N256 : Budget r2338Packed 2338 r2338Den 2304 256 223 := @join r2338Packed 2338 r2338Den 2304 128 128 164 59 r2338S2304N128 r2338S2432N128
private theorem r2338S2560N148 : Budget r2338Packed 2338 r2338Den 2560 148 351 := @join r2338Packed 2338 r2338Den 2560 128 20 349 2 r2338S2560N128 r2338S2688N20
private theorem r2338S2304N404 : Budget r2338Packed 2338 r2338Den 2304 404 574 := @join r2338Packed 2338 r2338Den 2304 256 148 223 351 r2338S2304N256 r2338S2560N148
theorem r2338Part3 : Budget r2338Packed 2338 r2338Den 2304 404 574 := r2338S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
