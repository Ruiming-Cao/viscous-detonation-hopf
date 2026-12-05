import Round2uBatch2321Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2321G144 : Budget r2321Packed 2321 r2321Den 2304 16 11 := by decide +kernel
private theorem r2321G145 : Budget r2321Packed 2321 r2321Den 2320 16 19 := by decide +kernel
private theorem r2321G146 : Budget r2321Packed 2321 r2321Den 2336 16 9 := by decide +kernel
private theorem r2321G147 : Budget r2321Packed 2321 r2321Den 2352 16 9 := by decide +kernel
private theorem r2321G148 : Budget r2321Packed 2321 r2321Den 2368 16 5 := by decide +kernel
private theorem r2321G149 : Budget r2321Packed 2321 r2321Den 2384 16 6 := by decide +kernel
private theorem r2321G150 : Budget r2321Packed 2321 r2321Den 2400 16 4 := by decide +kernel
private theorem r2321G151 : Budget r2321Packed 2321 r2321Den 2416 16 4 := by decide +kernel
private theorem r2321G152 : Budget r2321Packed 2321 r2321Den 2432 16 5 := by decide +kernel
private theorem r2321G153 : Budget r2321Packed 2321 r2321Den 2448 16 4 := by decide +kernel
private theorem r2321G154 : Budget r2321Packed 2321 r2321Den 2464 16 2 := by decide +kernel
private theorem r2321G155 : Budget r2321Packed 2321 r2321Den 2480 16 2 := by decide +kernel
private theorem r2321G156 : Budget r2321Packed 2321 r2321Den 2496 16 3 := by decide +kernel
private theorem r2321G157 : Budget r2321Packed 2321 r2321Den 2512 16 3 := by decide +kernel
private theorem r2321G158 : Budget r2321Packed 2321 r2321Den 2528 16 3 := by decide +kernel
private theorem r2321G159 : Budget r2321Packed 2321 r2321Den 2544 16 4 := by decide +kernel
private theorem r2321G160 : Budget r2321Packed 2321 r2321Den 2560 16 8 := by decide +kernel
private theorem r2321G161 : Budget r2321Packed 2321 r2321Den 2576 16 5 := by decide +kernel
private theorem r2321G162 : Budget r2321Packed 2321 r2321Den 2592 16 14 := by decide +kernel
private theorem r2321G163 : Budget r2321Packed 2321 r2321Den 2608 16 14 := by decide +kernel
private theorem r2321G164 : Budget r2321Packed 2321 r2321Den 2624 16 13 := by decide +kernel
private theorem r2321G165 : Budget r2321Packed 2321 r2321Den 2640 16 22 := by decide +kernel
private theorem r2321G166 : Budget r2321Packed 2321 r2321Den 2656 16 36 := by decide +kernel
private theorem r2321G167 : Budget r2321Packed 2321 r2321Den 2672 16 29 := by decide +kernel
private theorem r2321G168 : Budget r2321Packed 2321 r2321Den 2688 16 1 := by decide +kernel
private theorem r2321G169 : Budget r2321Packed 2321 r2321Den 2704 4 0 := by decide +kernel
private theorem r2321S2304N32 : Budget r2321Packed 2321 r2321Den 2304 32 30 := @join r2321Packed 2321 r2321Den 2304 16 16 11 19 r2321G144 r2321G145
private theorem r2321S2336N32 : Budget r2321Packed 2321 r2321Den 2336 32 18 := @join r2321Packed 2321 r2321Den 2336 16 16 9 9 r2321G146 r2321G147
private theorem r2321S2368N32 : Budget r2321Packed 2321 r2321Den 2368 32 11 := @join r2321Packed 2321 r2321Den 2368 16 16 5 6 r2321G148 r2321G149
private theorem r2321S2400N32 : Budget r2321Packed 2321 r2321Den 2400 32 8 := @join r2321Packed 2321 r2321Den 2400 16 16 4 4 r2321G150 r2321G151
private theorem r2321S2432N32 : Budget r2321Packed 2321 r2321Den 2432 32 9 := @join r2321Packed 2321 r2321Den 2432 16 16 5 4 r2321G152 r2321G153
private theorem r2321S2464N32 : Budget r2321Packed 2321 r2321Den 2464 32 4 := @join r2321Packed 2321 r2321Den 2464 16 16 2 2 r2321G154 r2321G155
private theorem r2321S2496N32 : Budget r2321Packed 2321 r2321Den 2496 32 6 := @join r2321Packed 2321 r2321Den 2496 16 16 3 3 r2321G156 r2321G157
private theorem r2321S2528N32 : Budget r2321Packed 2321 r2321Den 2528 32 7 := @join r2321Packed 2321 r2321Den 2528 16 16 3 4 r2321G158 r2321G159
private theorem r2321S2560N32 : Budget r2321Packed 2321 r2321Den 2560 32 13 := @join r2321Packed 2321 r2321Den 2560 16 16 8 5 r2321G160 r2321G161
private theorem r2321S2592N32 : Budget r2321Packed 2321 r2321Den 2592 32 28 := @join r2321Packed 2321 r2321Den 2592 16 16 14 14 r2321G162 r2321G163
private theorem r2321S2624N32 : Budget r2321Packed 2321 r2321Den 2624 32 35 := @join r2321Packed 2321 r2321Den 2624 16 16 13 22 r2321G164 r2321G165
private theorem r2321S2656N32 : Budget r2321Packed 2321 r2321Den 2656 32 65 := @join r2321Packed 2321 r2321Den 2656 16 16 36 29 r2321G166 r2321G167
private theorem r2321S2688N20 : Budget r2321Packed 2321 r2321Den 2688 20 1 := @join r2321Packed 2321 r2321Den 2688 16 4 1 0 r2321G168 r2321G169
private theorem r2321S2304N64 : Budget r2321Packed 2321 r2321Den 2304 64 48 := @join r2321Packed 2321 r2321Den 2304 32 32 30 18 r2321S2304N32 r2321S2336N32
private theorem r2321S2368N64 : Budget r2321Packed 2321 r2321Den 2368 64 19 := @join r2321Packed 2321 r2321Den 2368 32 32 11 8 r2321S2368N32 r2321S2400N32
private theorem r2321S2432N64 : Budget r2321Packed 2321 r2321Den 2432 64 13 := @join r2321Packed 2321 r2321Den 2432 32 32 9 4 r2321S2432N32 r2321S2464N32
private theorem r2321S2496N64 : Budget r2321Packed 2321 r2321Den 2496 64 13 := @join r2321Packed 2321 r2321Den 2496 32 32 6 7 r2321S2496N32 r2321S2528N32
private theorem r2321S2560N64 : Budget r2321Packed 2321 r2321Den 2560 64 41 := @join r2321Packed 2321 r2321Den 2560 32 32 13 28 r2321S2560N32 r2321S2592N32
private theorem r2321S2624N64 : Budget r2321Packed 2321 r2321Den 2624 64 100 := @join r2321Packed 2321 r2321Den 2624 32 32 35 65 r2321S2624N32 r2321S2656N32
private theorem r2321S2304N128 : Budget r2321Packed 2321 r2321Den 2304 128 67 := @join r2321Packed 2321 r2321Den 2304 64 64 48 19 r2321S2304N64 r2321S2368N64
private theorem r2321S2432N128 : Budget r2321Packed 2321 r2321Den 2432 128 26 := @join r2321Packed 2321 r2321Den 2432 64 64 13 13 r2321S2432N64 r2321S2496N64
private theorem r2321S2560N128 : Budget r2321Packed 2321 r2321Den 2560 128 141 := @join r2321Packed 2321 r2321Den 2560 64 64 41 100 r2321S2560N64 r2321S2624N64
private theorem r2321S2304N256 : Budget r2321Packed 2321 r2321Den 2304 256 93 := @join r2321Packed 2321 r2321Den 2304 128 128 67 26 r2321S2304N128 r2321S2432N128
private theorem r2321S2560N148 : Budget r2321Packed 2321 r2321Den 2560 148 142 := @join r2321Packed 2321 r2321Den 2560 128 20 141 1 r2321S2560N128 r2321S2688N20
private theorem r2321S2304N404 : Budget r2321Packed 2321 r2321Den 2304 404 235 := @join r2321Packed 2321 r2321Den 2304 256 148 93 142 r2321S2304N256 r2321S2560N148
theorem r2321Part3 : Budget r2321Packed 2321 r2321Den 2304 404 235 := r2321S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
