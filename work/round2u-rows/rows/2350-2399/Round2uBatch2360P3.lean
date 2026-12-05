import Round2uBatch2360Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2360G144 : Budget r2360Packed 2360 r2360Den 2304 16 1 := by decide +kernel
private theorem r2360G145 : Budget r2360Packed 2360 r2360Den 2320 16 1 := by decide +kernel
private theorem r2360G146 : Budget r2360Packed 2360 r2360Den 2336 16 1 := by decide +kernel
private theorem r2360G147 : Budget r2360Packed 2360 r2360Den 2352 16 11 := by decide +kernel
private theorem r2360G148 : Budget r2360Packed 2360 r2360Den 2368 16 8 := by decide +kernel
private theorem r2360G149 : Budget r2360Packed 2360 r2360Den 2384 16 4 := by decide +kernel
private theorem r2360G150 : Budget r2360Packed 2360 r2360Den 2400 16 6 := by decide +kernel
private theorem r2360G151 : Budget r2360Packed 2360 r2360Den 2416 16 4 := by decide +kernel
private theorem r2360G152 : Budget r2360Packed 2360 r2360Den 2432 16 4 := by decide +kernel
private theorem r2360G153 : Budget r2360Packed 2360 r2360Den 2448 16 4 := by decide +kernel
private theorem r2360G154 : Budget r2360Packed 2360 r2360Den 2464 16 5 := by decide +kernel
private theorem r2360G155 : Budget r2360Packed 2360 r2360Den 2480 16 3 := by decide +kernel
private theorem r2360G156 : Budget r2360Packed 2360 r2360Den 2496 16 4 := by decide +kernel
private theorem r2360G157 : Budget r2360Packed 2360 r2360Den 2512 16 3 := by decide +kernel
private theorem r2360G158 : Budget r2360Packed 2360 r2360Den 2528 16 6 := by decide +kernel
private theorem r2360G159 : Budget r2360Packed 2360 r2360Den 2544 16 4 := by decide +kernel
private theorem r2360G160 : Budget r2360Packed 2360 r2360Den 2560 16 7 := by decide +kernel
private theorem r2360G161 : Budget r2360Packed 2360 r2360Den 2576 16 7 := by decide +kernel
private theorem r2360G162 : Budget r2360Packed 2360 r2360Den 2592 16 6 := by decide +kernel
private theorem r2360G163 : Budget r2360Packed 2360 r2360Den 2608 16 14 := by decide +kernel
private theorem r2360G164 : Budget r2360Packed 2360 r2360Den 2624 16 15 := by decide +kernel
private theorem r2360G165 : Budget r2360Packed 2360 r2360Den 2640 16 38 := by decide +kernel
private theorem r2360G166 : Budget r2360Packed 2360 r2360Den 2656 16 27 := by decide +kernel
private theorem r2360G167 : Budget r2360Packed 2360 r2360Den 2672 16 29 := by decide +kernel
private theorem r2360G168 : Budget r2360Packed 2360 r2360Den 2688 16 1 := by decide +kernel
private theorem r2360G169 : Budget r2360Packed 2360 r2360Den 2704 4 0 := by decide +kernel
private theorem r2360S2304N32 : Budget r2360Packed 2360 r2360Den 2304 32 2 := @join r2360Packed 2360 r2360Den 2304 16 16 1 1 r2360G144 r2360G145
private theorem r2360S2336N32 : Budget r2360Packed 2360 r2360Den 2336 32 12 := @join r2360Packed 2360 r2360Den 2336 16 16 1 11 r2360G146 r2360G147
private theorem r2360S2368N32 : Budget r2360Packed 2360 r2360Den 2368 32 12 := @join r2360Packed 2360 r2360Den 2368 16 16 8 4 r2360G148 r2360G149
private theorem r2360S2400N32 : Budget r2360Packed 2360 r2360Den 2400 32 10 := @join r2360Packed 2360 r2360Den 2400 16 16 6 4 r2360G150 r2360G151
private theorem r2360S2432N32 : Budget r2360Packed 2360 r2360Den 2432 32 8 := @join r2360Packed 2360 r2360Den 2432 16 16 4 4 r2360G152 r2360G153
private theorem r2360S2464N32 : Budget r2360Packed 2360 r2360Den 2464 32 8 := @join r2360Packed 2360 r2360Den 2464 16 16 5 3 r2360G154 r2360G155
private theorem r2360S2496N32 : Budget r2360Packed 2360 r2360Den 2496 32 7 := @join r2360Packed 2360 r2360Den 2496 16 16 4 3 r2360G156 r2360G157
private theorem r2360S2528N32 : Budget r2360Packed 2360 r2360Den 2528 32 10 := @join r2360Packed 2360 r2360Den 2528 16 16 6 4 r2360G158 r2360G159
private theorem r2360S2560N32 : Budget r2360Packed 2360 r2360Den 2560 32 14 := @join r2360Packed 2360 r2360Den 2560 16 16 7 7 r2360G160 r2360G161
private theorem r2360S2592N32 : Budget r2360Packed 2360 r2360Den 2592 32 20 := @join r2360Packed 2360 r2360Den 2592 16 16 6 14 r2360G162 r2360G163
private theorem r2360S2624N32 : Budget r2360Packed 2360 r2360Den 2624 32 53 := @join r2360Packed 2360 r2360Den 2624 16 16 15 38 r2360G164 r2360G165
private theorem r2360S2656N32 : Budget r2360Packed 2360 r2360Den 2656 32 56 := @join r2360Packed 2360 r2360Den 2656 16 16 27 29 r2360G166 r2360G167
private theorem r2360S2688N20 : Budget r2360Packed 2360 r2360Den 2688 20 1 := @join r2360Packed 2360 r2360Den 2688 16 4 1 0 r2360G168 r2360G169
private theorem r2360S2304N64 : Budget r2360Packed 2360 r2360Den 2304 64 14 := @join r2360Packed 2360 r2360Den 2304 32 32 2 12 r2360S2304N32 r2360S2336N32
private theorem r2360S2368N64 : Budget r2360Packed 2360 r2360Den 2368 64 22 := @join r2360Packed 2360 r2360Den 2368 32 32 12 10 r2360S2368N32 r2360S2400N32
private theorem r2360S2432N64 : Budget r2360Packed 2360 r2360Den 2432 64 16 := @join r2360Packed 2360 r2360Den 2432 32 32 8 8 r2360S2432N32 r2360S2464N32
private theorem r2360S2496N64 : Budget r2360Packed 2360 r2360Den 2496 64 17 := @join r2360Packed 2360 r2360Den 2496 32 32 7 10 r2360S2496N32 r2360S2528N32
private theorem r2360S2560N64 : Budget r2360Packed 2360 r2360Den 2560 64 34 := @join r2360Packed 2360 r2360Den 2560 32 32 14 20 r2360S2560N32 r2360S2592N32
private theorem r2360S2624N64 : Budget r2360Packed 2360 r2360Den 2624 64 109 := @join r2360Packed 2360 r2360Den 2624 32 32 53 56 r2360S2624N32 r2360S2656N32
private theorem r2360S2304N128 : Budget r2360Packed 2360 r2360Den 2304 128 36 := @join r2360Packed 2360 r2360Den 2304 64 64 14 22 r2360S2304N64 r2360S2368N64
private theorem r2360S2432N128 : Budget r2360Packed 2360 r2360Den 2432 128 33 := @join r2360Packed 2360 r2360Den 2432 64 64 16 17 r2360S2432N64 r2360S2496N64
private theorem r2360S2560N128 : Budget r2360Packed 2360 r2360Den 2560 128 143 := @join r2360Packed 2360 r2360Den 2560 64 64 34 109 r2360S2560N64 r2360S2624N64
private theorem r2360S2304N256 : Budget r2360Packed 2360 r2360Den 2304 256 69 := @join r2360Packed 2360 r2360Den 2304 128 128 36 33 r2360S2304N128 r2360S2432N128
private theorem r2360S2560N148 : Budget r2360Packed 2360 r2360Den 2560 148 144 := @join r2360Packed 2360 r2360Den 2560 128 20 143 1 r2360S2560N128 r2360S2688N20
private theorem r2360S2304N404 : Budget r2360Packed 2360 r2360Den 2304 404 213 := @join r2360Packed 2360 r2360Den 2304 256 148 69 144 r2360S2304N256 r2360S2560N148
theorem r2360Part3 : Budget r2360Packed 2360 r2360Den 2304 404 213 := r2360S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
