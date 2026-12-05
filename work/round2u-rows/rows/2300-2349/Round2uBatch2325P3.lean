import Round2uBatch2325Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2325G144 : Budget r2325Packed 2325 r2325Den 2304 16 7 := by decide +kernel
private theorem r2325G145 : Budget r2325Packed 2325 r2325Den 2320 16 36 := by decide +kernel
private theorem r2325G146 : Budget r2325Packed 2325 r2325Den 2336 16 16 := by decide +kernel
private theorem r2325G147 : Budget r2325Packed 2325 r2325Den 2352 16 13 := by decide +kernel
private theorem r2325G148 : Budget r2325Packed 2325 r2325Den 2368 16 11 := by decide +kernel
private theorem r2325G149 : Budget r2325Packed 2325 r2325Den 2384 16 6 := by decide +kernel
private theorem r2325G150 : Budget r2325Packed 2325 r2325Den 2400 16 5 := by decide +kernel
private theorem r2325G151 : Budget r2325Packed 2325 r2325Den 2416 16 4 := by decide +kernel
private theorem r2325G152 : Budget r2325Packed 2325 r2325Den 2432 16 5 := by decide +kernel
private theorem r2325G153 : Budget r2325Packed 2325 r2325Den 2448 16 3 := by decide +kernel
private theorem r2325G154 : Budget r2325Packed 2325 r2325Den 2464 16 2 := by decide +kernel
private theorem r2325G155 : Budget r2325Packed 2325 r2325Den 2480 16 3 := by decide +kernel
private theorem r2325G156 : Budget r2325Packed 2325 r2325Den 2496 16 4 := by decide +kernel
private theorem r2325G157 : Budget r2325Packed 2325 r2325Den 2512 16 6 := by decide +kernel
private theorem r2325G158 : Budget r2325Packed 2325 r2325Den 2528 16 5 := by decide +kernel
private theorem r2325G159 : Budget r2325Packed 2325 r2325Den 2544 16 4 := by decide +kernel
private theorem r2325G160 : Budget r2325Packed 2325 r2325Den 2560 16 8 := by decide +kernel
private theorem r2325G161 : Budget r2325Packed 2325 r2325Den 2576 16 9 := by decide +kernel
private theorem r2325G162 : Budget r2325Packed 2325 r2325Den 2592 16 13 := by decide +kernel
private theorem r2325G163 : Budget r2325Packed 2325 r2325Den 2608 16 8 := by decide +kernel
private theorem r2325G164 : Budget r2325Packed 2325 r2325Den 2624 16 14 := by decide +kernel
private theorem r2325G165 : Budget r2325Packed 2325 r2325Den 2640 16 28 := by decide +kernel
private theorem r2325G166 : Budget r2325Packed 2325 r2325Den 2656 16 24 := by decide +kernel
private theorem r2325G167 : Budget r2325Packed 2325 r2325Den 2672 16 27 := by decide +kernel
private theorem r2325G168 : Budget r2325Packed 2325 r2325Den 2688 16 1 := by decide +kernel
private theorem r2325G169 : Budget r2325Packed 2325 r2325Den 2704 4 0 := by decide +kernel
private theorem r2325S2304N32 : Budget r2325Packed 2325 r2325Den 2304 32 43 := @join r2325Packed 2325 r2325Den 2304 16 16 7 36 r2325G144 r2325G145
private theorem r2325S2336N32 : Budget r2325Packed 2325 r2325Den 2336 32 29 := @join r2325Packed 2325 r2325Den 2336 16 16 16 13 r2325G146 r2325G147
private theorem r2325S2368N32 : Budget r2325Packed 2325 r2325Den 2368 32 17 := @join r2325Packed 2325 r2325Den 2368 16 16 11 6 r2325G148 r2325G149
private theorem r2325S2400N32 : Budget r2325Packed 2325 r2325Den 2400 32 9 := @join r2325Packed 2325 r2325Den 2400 16 16 5 4 r2325G150 r2325G151
private theorem r2325S2432N32 : Budget r2325Packed 2325 r2325Den 2432 32 8 := @join r2325Packed 2325 r2325Den 2432 16 16 5 3 r2325G152 r2325G153
private theorem r2325S2464N32 : Budget r2325Packed 2325 r2325Den 2464 32 5 := @join r2325Packed 2325 r2325Den 2464 16 16 2 3 r2325G154 r2325G155
private theorem r2325S2496N32 : Budget r2325Packed 2325 r2325Den 2496 32 10 := @join r2325Packed 2325 r2325Den 2496 16 16 4 6 r2325G156 r2325G157
private theorem r2325S2528N32 : Budget r2325Packed 2325 r2325Den 2528 32 9 := @join r2325Packed 2325 r2325Den 2528 16 16 5 4 r2325G158 r2325G159
private theorem r2325S2560N32 : Budget r2325Packed 2325 r2325Den 2560 32 17 := @join r2325Packed 2325 r2325Den 2560 16 16 8 9 r2325G160 r2325G161
private theorem r2325S2592N32 : Budget r2325Packed 2325 r2325Den 2592 32 21 := @join r2325Packed 2325 r2325Den 2592 16 16 13 8 r2325G162 r2325G163
private theorem r2325S2624N32 : Budget r2325Packed 2325 r2325Den 2624 32 42 := @join r2325Packed 2325 r2325Den 2624 16 16 14 28 r2325G164 r2325G165
private theorem r2325S2656N32 : Budget r2325Packed 2325 r2325Den 2656 32 51 := @join r2325Packed 2325 r2325Den 2656 16 16 24 27 r2325G166 r2325G167
private theorem r2325S2688N20 : Budget r2325Packed 2325 r2325Den 2688 20 1 := @join r2325Packed 2325 r2325Den 2688 16 4 1 0 r2325G168 r2325G169
private theorem r2325S2304N64 : Budget r2325Packed 2325 r2325Den 2304 64 72 := @join r2325Packed 2325 r2325Den 2304 32 32 43 29 r2325S2304N32 r2325S2336N32
private theorem r2325S2368N64 : Budget r2325Packed 2325 r2325Den 2368 64 26 := @join r2325Packed 2325 r2325Den 2368 32 32 17 9 r2325S2368N32 r2325S2400N32
private theorem r2325S2432N64 : Budget r2325Packed 2325 r2325Den 2432 64 13 := @join r2325Packed 2325 r2325Den 2432 32 32 8 5 r2325S2432N32 r2325S2464N32
private theorem r2325S2496N64 : Budget r2325Packed 2325 r2325Den 2496 64 19 := @join r2325Packed 2325 r2325Den 2496 32 32 10 9 r2325S2496N32 r2325S2528N32
private theorem r2325S2560N64 : Budget r2325Packed 2325 r2325Den 2560 64 38 := @join r2325Packed 2325 r2325Den 2560 32 32 17 21 r2325S2560N32 r2325S2592N32
private theorem r2325S2624N64 : Budget r2325Packed 2325 r2325Den 2624 64 93 := @join r2325Packed 2325 r2325Den 2624 32 32 42 51 r2325S2624N32 r2325S2656N32
private theorem r2325S2304N128 : Budget r2325Packed 2325 r2325Den 2304 128 98 := @join r2325Packed 2325 r2325Den 2304 64 64 72 26 r2325S2304N64 r2325S2368N64
private theorem r2325S2432N128 : Budget r2325Packed 2325 r2325Den 2432 128 32 := @join r2325Packed 2325 r2325Den 2432 64 64 13 19 r2325S2432N64 r2325S2496N64
private theorem r2325S2560N128 : Budget r2325Packed 2325 r2325Den 2560 128 131 := @join r2325Packed 2325 r2325Den 2560 64 64 38 93 r2325S2560N64 r2325S2624N64
private theorem r2325S2304N256 : Budget r2325Packed 2325 r2325Den 2304 256 130 := @join r2325Packed 2325 r2325Den 2304 128 128 98 32 r2325S2304N128 r2325S2432N128
private theorem r2325S2560N148 : Budget r2325Packed 2325 r2325Den 2560 148 132 := @join r2325Packed 2325 r2325Den 2560 128 20 131 1 r2325S2560N128 r2325S2688N20
private theorem r2325S2304N404 : Budget r2325Packed 2325 r2325Den 2304 404 262 := @join r2325Packed 2325 r2325Den 2304 256 148 130 132 r2325S2304N256 r2325S2560N148
theorem r2325Part3 : Budget r2325Packed 2325 r2325Den 2304 404 262 := r2325S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
