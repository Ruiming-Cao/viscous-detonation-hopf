import Round2uBatch2433Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2433G144 : Budget r2433Packed 2433 r2433Den 2304 16 1 := by decide +kernel
private theorem r2433G145 : Budget r2433Packed 2433 r2433Den 2320 16 1 := by decide +kernel
private theorem r2433G146 : Budget r2433Packed 2433 r2433Den 2336 16 1 := by decide +kernel
private theorem r2433G147 : Budget r2433Packed 2433 r2433Den 2352 16 1 := by decide +kernel
private theorem r2433G148 : Budget r2433Packed 2433 r2433Den 2368 16 1 := by decide +kernel
private theorem r2433G149 : Budget r2433Packed 2433 r2433Den 2384 16 52 := by decide +kernel
private theorem r2433G150 : Budget r2433Packed 2433 r2433Den 2400 16 69 := by decide +kernel
private theorem r2433G151 : Budget r2433Packed 2433 r2433Den 2416 16 44 := by decide +kernel
private theorem r2433G152 : Budget r2433Packed 2433 r2433Den 2432 16 43 := by decide +kernel
private theorem r2433G153 : Budget r2433Packed 2433 r2433Den 2448 16 37 := by decide +kernel
private theorem r2433G154 : Budget r2433Packed 2433 r2433Den 2464 16 27 := by decide +kernel
private theorem r2433G155 : Budget r2433Packed 2433 r2433Den 2480 16 17 := by decide +kernel
private theorem r2433G156 : Budget r2433Packed 2433 r2433Den 2496 16 34 := by decide +kernel
private theorem r2433G157 : Budget r2433Packed 2433 r2433Den 2512 16 28 := by decide +kernel
private theorem r2433G158 : Budget r2433Packed 2433 r2433Den 2528 16 46 := by decide +kernel
private theorem r2433G159 : Budget r2433Packed 2433 r2433Den 2544 16 93 := by decide +kernel
private theorem r2433G160 : Budget r2433Packed 2433 r2433Den 2560 16 86 := by decide +kernel
private theorem r2433G161 : Budget r2433Packed 2433 r2433Den 2576 16 75 := by decide +kernel
private theorem r2433G162 : Budget r2433Packed 2433 r2433Den 2592 16 58 := by decide +kernel
private theorem r2433G163 : Budget r2433Packed 2433 r2433Den 2608 16 222 := by decide +kernel
private theorem r2433G164 : Budget r2433Packed 2433 r2433Den 2624 16 168 := by decide +kernel
private theorem r2433G165 : Budget r2433Packed 2433 r2433Den 2640 16 199 := by decide +kernel
private theorem r2433G166 : Budget r2433Packed 2433 r2433Den 2656 16 229 := by decide +kernel
private theorem r2433G167 : Budget r2433Packed 2433 r2433Den 2672 16 347 := by decide +kernel
private theorem r2433G168 : Budget r2433Packed 2433 r2433Den 2688 16 8 := by decide +kernel
private theorem r2433G169 : Budget r2433Packed 2433 r2433Den 2704 4 0 := by decide +kernel
private theorem r2433S2304N32 : Budget r2433Packed 2433 r2433Den 2304 32 2 := @join r2433Packed 2433 r2433Den 2304 16 16 1 1 r2433G144 r2433G145
private theorem r2433S2336N32 : Budget r2433Packed 2433 r2433Den 2336 32 2 := @join r2433Packed 2433 r2433Den 2336 16 16 1 1 r2433G146 r2433G147
private theorem r2433S2368N32 : Budget r2433Packed 2433 r2433Den 2368 32 53 := @join r2433Packed 2433 r2433Den 2368 16 16 1 52 r2433G148 r2433G149
private theorem r2433S2400N32 : Budget r2433Packed 2433 r2433Den 2400 32 113 := @join r2433Packed 2433 r2433Den 2400 16 16 69 44 r2433G150 r2433G151
private theorem r2433S2432N32 : Budget r2433Packed 2433 r2433Den 2432 32 80 := @join r2433Packed 2433 r2433Den 2432 16 16 43 37 r2433G152 r2433G153
private theorem r2433S2464N32 : Budget r2433Packed 2433 r2433Den 2464 32 44 := @join r2433Packed 2433 r2433Den 2464 16 16 27 17 r2433G154 r2433G155
private theorem r2433S2496N32 : Budget r2433Packed 2433 r2433Den 2496 32 62 := @join r2433Packed 2433 r2433Den 2496 16 16 34 28 r2433G156 r2433G157
private theorem r2433S2528N32 : Budget r2433Packed 2433 r2433Den 2528 32 139 := @join r2433Packed 2433 r2433Den 2528 16 16 46 93 r2433G158 r2433G159
private theorem r2433S2560N32 : Budget r2433Packed 2433 r2433Den 2560 32 161 := @join r2433Packed 2433 r2433Den 2560 16 16 86 75 r2433G160 r2433G161
private theorem r2433S2592N32 : Budget r2433Packed 2433 r2433Den 2592 32 280 := @join r2433Packed 2433 r2433Den 2592 16 16 58 222 r2433G162 r2433G163
private theorem r2433S2624N32 : Budget r2433Packed 2433 r2433Den 2624 32 367 := @join r2433Packed 2433 r2433Den 2624 16 16 168 199 r2433G164 r2433G165
private theorem r2433S2656N32 : Budget r2433Packed 2433 r2433Den 2656 32 576 := @join r2433Packed 2433 r2433Den 2656 16 16 229 347 r2433G166 r2433G167
private theorem r2433S2688N20 : Budget r2433Packed 2433 r2433Den 2688 20 8 := @join r2433Packed 2433 r2433Den 2688 16 4 8 0 r2433G168 r2433G169
private theorem r2433S2304N64 : Budget r2433Packed 2433 r2433Den 2304 64 4 := @join r2433Packed 2433 r2433Den 2304 32 32 2 2 r2433S2304N32 r2433S2336N32
private theorem r2433S2368N64 : Budget r2433Packed 2433 r2433Den 2368 64 166 := @join r2433Packed 2433 r2433Den 2368 32 32 53 113 r2433S2368N32 r2433S2400N32
private theorem r2433S2432N64 : Budget r2433Packed 2433 r2433Den 2432 64 124 := @join r2433Packed 2433 r2433Den 2432 32 32 80 44 r2433S2432N32 r2433S2464N32
private theorem r2433S2496N64 : Budget r2433Packed 2433 r2433Den 2496 64 201 := @join r2433Packed 2433 r2433Den 2496 32 32 62 139 r2433S2496N32 r2433S2528N32
private theorem r2433S2560N64 : Budget r2433Packed 2433 r2433Den 2560 64 441 := @join r2433Packed 2433 r2433Den 2560 32 32 161 280 r2433S2560N32 r2433S2592N32
private theorem r2433S2624N64 : Budget r2433Packed 2433 r2433Den 2624 64 943 := @join r2433Packed 2433 r2433Den 2624 32 32 367 576 r2433S2624N32 r2433S2656N32
private theorem r2433S2304N128 : Budget r2433Packed 2433 r2433Den 2304 128 170 := @join r2433Packed 2433 r2433Den 2304 64 64 4 166 r2433S2304N64 r2433S2368N64
private theorem r2433S2432N128 : Budget r2433Packed 2433 r2433Den 2432 128 325 := @join r2433Packed 2433 r2433Den 2432 64 64 124 201 r2433S2432N64 r2433S2496N64
private theorem r2433S2560N128 : Budget r2433Packed 2433 r2433Den 2560 128 1384 := @join r2433Packed 2433 r2433Den 2560 64 64 441 943 r2433S2560N64 r2433S2624N64
private theorem r2433S2304N256 : Budget r2433Packed 2433 r2433Den 2304 256 495 := @join r2433Packed 2433 r2433Den 2304 128 128 170 325 r2433S2304N128 r2433S2432N128
private theorem r2433S2560N148 : Budget r2433Packed 2433 r2433Den 2560 148 1392 := @join r2433Packed 2433 r2433Den 2560 128 20 1384 8 r2433S2560N128 r2433S2688N20
private theorem r2433S2304N404 : Budget r2433Packed 2433 r2433Den 2304 404 1887 := @join r2433Packed 2433 r2433Den 2304 256 148 495 1392 r2433S2304N256 r2433S2560N148
theorem r2433Part3 : Budget r2433Packed 2433 r2433Den 2304 404 1887 := r2433S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
