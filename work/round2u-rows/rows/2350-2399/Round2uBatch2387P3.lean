import Round2uBatch2387Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2387G144 : Budget r2387Packed 2387 r2387Den 2304 16 1 := by decide +kernel
private theorem r2387G145 : Budget r2387Packed 2387 r2387Den 2320 16 1 := by decide +kernel
private theorem r2387G146 : Budget r2387Packed 2387 r2387Den 2336 16 1 := by decide +kernel
private theorem r2387G147 : Budget r2387Packed 2387 r2387Den 2352 16 7 := by decide +kernel
private theorem r2387G148 : Budget r2387Packed 2387 r2387Den 2368 16 29 := by decide +kernel
private theorem r2387G149 : Budget r2387Packed 2387 r2387Den 2384 16 10 := by decide +kernel
private theorem r2387G150 : Budget r2387Packed 2387 r2387Den 2400 16 9 := by decide +kernel
private theorem r2387G151 : Budget r2387Packed 2387 r2387Den 2416 16 9 := by decide +kernel
private theorem r2387G152 : Budget r2387Packed 2387 r2387Den 2432 16 10 := by decide +kernel
private theorem r2387G153 : Budget r2387Packed 2387 r2387Den 2448 16 6 := by decide +kernel
private theorem r2387G154 : Budget r2387Packed 2387 r2387Den 2464 16 5 := by decide +kernel
private theorem r2387G155 : Budget r2387Packed 2387 r2387Den 2480 16 4 := by decide +kernel
private theorem r2387G156 : Budget r2387Packed 2387 r2387Den 2496 16 11 := by decide +kernel
private theorem r2387G157 : Budget r2387Packed 2387 r2387Den 2512 16 8 := by decide +kernel
private theorem r2387G158 : Budget r2387Packed 2387 r2387Den 2528 16 6 := by decide +kernel
private theorem r2387G159 : Budget r2387Packed 2387 r2387Den 2544 16 8 := by decide +kernel
private theorem r2387G160 : Budget r2387Packed 2387 r2387Den 2560 16 14 := by decide +kernel
private theorem r2387G161 : Budget r2387Packed 2387 r2387Den 2576 16 13 := by decide +kernel
private theorem r2387G162 : Budget r2387Packed 2387 r2387Den 2592 16 25 := by decide +kernel
private theorem r2387G163 : Budget r2387Packed 2387 r2387Den 2608 16 47 := by decide +kernel
private theorem r2387G164 : Budget r2387Packed 2387 r2387Den 2624 16 24 := by decide +kernel
private theorem r2387G165 : Budget r2387Packed 2387 r2387Den 2640 16 93 := by decide +kernel
private theorem r2387G166 : Budget r2387Packed 2387 r2387Den 2656 16 53 := by decide +kernel
private theorem r2387G167 : Budget r2387Packed 2387 r2387Den 2672 16 44 := by decide +kernel
private theorem r2387G168 : Budget r2387Packed 2387 r2387Den 2688 16 3 := by decide +kernel
private theorem r2387G169 : Budget r2387Packed 2387 r2387Den 2704 4 0 := by decide +kernel
private theorem r2387S2304N32 : Budget r2387Packed 2387 r2387Den 2304 32 2 := @join r2387Packed 2387 r2387Den 2304 16 16 1 1 r2387G144 r2387G145
private theorem r2387S2336N32 : Budget r2387Packed 2387 r2387Den 2336 32 8 := @join r2387Packed 2387 r2387Den 2336 16 16 1 7 r2387G146 r2387G147
private theorem r2387S2368N32 : Budget r2387Packed 2387 r2387Den 2368 32 39 := @join r2387Packed 2387 r2387Den 2368 16 16 29 10 r2387G148 r2387G149
private theorem r2387S2400N32 : Budget r2387Packed 2387 r2387Den 2400 32 18 := @join r2387Packed 2387 r2387Den 2400 16 16 9 9 r2387G150 r2387G151
private theorem r2387S2432N32 : Budget r2387Packed 2387 r2387Den 2432 32 16 := @join r2387Packed 2387 r2387Den 2432 16 16 10 6 r2387G152 r2387G153
private theorem r2387S2464N32 : Budget r2387Packed 2387 r2387Den 2464 32 9 := @join r2387Packed 2387 r2387Den 2464 16 16 5 4 r2387G154 r2387G155
private theorem r2387S2496N32 : Budget r2387Packed 2387 r2387Den 2496 32 19 := @join r2387Packed 2387 r2387Den 2496 16 16 11 8 r2387G156 r2387G157
private theorem r2387S2528N32 : Budget r2387Packed 2387 r2387Den 2528 32 14 := @join r2387Packed 2387 r2387Den 2528 16 16 6 8 r2387G158 r2387G159
private theorem r2387S2560N32 : Budget r2387Packed 2387 r2387Den 2560 32 27 := @join r2387Packed 2387 r2387Den 2560 16 16 14 13 r2387G160 r2387G161
private theorem r2387S2592N32 : Budget r2387Packed 2387 r2387Den 2592 32 72 := @join r2387Packed 2387 r2387Den 2592 16 16 25 47 r2387G162 r2387G163
private theorem r2387S2624N32 : Budget r2387Packed 2387 r2387Den 2624 32 117 := @join r2387Packed 2387 r2387Den 2624 16 16 24 93 r2387G164 r2387G165
private theorem r2387S2656N32 : Budget r2387Packed 2387 r2387Den 2656 32 97 := @join r2387Packed 2387 r2387Den 2656 16 16 53 44 r2387G166 r2387G167
private theorem r2387S2688N20 : Budget r2387Packed 2387 r2387Den 2688 20 3 := @join r2387Packed 2387 r2387Den 2688 16 4 3 0 r2387G168 r2387G169
private theorem r2387S2304N64 : Budget r2387Packed 2387 r2387Den 2304 64 10 := @join r2387Packed 2387 r2387Den 2304 32 32 2 8 r2387S2304N32 r2387S2336N32
private theorem r2387S2368N64 : Budget r2387Packed 2387 r2387Den 2368 64 57 := @join r2387Packed 2387 r2387Den 2368 32 32 39 18 r2387S2368N32 r2387S2400N32
private theorem r2387S2432N64 : Budget r2387Packed 2387 r2387Den 2432 64 25 := @join r2387Packed 2387 r2387Den 2432 32 32 16 9 r2387S2432N32 r2387S2464N32
private theorem r2387S2496N64 : Budget r2387Packed 2387 r2387Den 2496 64 33 := @join r2387Packed 2387 r2387Den 2496 32 32 19 14 r2387S2496N32 r2387S2528N32
private theorem r2387S2560N64 : Budget r2387Packed 2387 r2387Den 2560 64 99 := @join r2387Packed 2387 r2387Den 2560 32 32 27 72 r2387S2560N32 r2387S2592N32
private theorem r2387S2624N64 : Budget r2387Packed 2387 r2387Den 2624 64 214 := @join r2387Packed 2387 r2387Den 2624 32 32 117 97 r2387S2624N32 r2387S2656N32
private theorem r2387S2304N128 : Budget r2387Packed 2387 r2387Den 2304 128 67 := @join r2387Packed 2387 r2387Den 2304 64 64 10 57 r2387S2304N64 r2387S2368N64
private theorem r2387S2432N128 : Budget r2387Packed 2387 r2387Den 2432 128 58 := @join r2387Packed 2387 r2387Den 2432 64 64 25 33 r2387S2432N64 r2387S2496N64
private theorem r2387S2560N128 : Budget r2387Packed 2387 r2387Den 2560 128 313 := @join r2387Packed 2387 r2387Den 2560 64 64 99 214 r2387S2560N64 r2387S2624N64
private theorem r2387S2304N256 : Budget r2387Packed 2387 r2387Den 2304 256 125 := @join r2387Packed 2387 r2387Den 2304 128 128 67 58 r2387S2304N128 r2387S2432N128
private theorem r2387S2560N148 : Budget r2387Packed 2387 r2387Den 2560 148 316 := @join r2387Packed 2387 r2387Den 2560 128 20 313 3 r2387S2560N128 r2387S2688N20
private theorem r2387S2304N404 : Budget r2387Packed 2387 r2387Den 2304 404 441 := @join r2387Packed 2387 r2387Den 2304 256 148 125 316 r2387S2304N256 r2387S2560N148
theorem r2387Part3 : Budget r2387Packed 2387 r2387Den 2304 404 441 := r2387S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
