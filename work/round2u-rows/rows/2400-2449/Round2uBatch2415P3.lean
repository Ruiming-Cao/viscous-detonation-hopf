import Round2uBatch2415Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2415G144 : Budget r2415Packed 2415 r2415Den 2304 16 1 := by decide +kernel
private theorem r2415G145 : Budget r2415Packed 2415 r2415Den 2320 16 1 := by decide +kernel
private theorem r2415G146 : Budget r2415Packed 2415 r2415Den 2336 16 1 := by decide +kernel
private theorem r2415G147 : Budget r2415Packed 2415 r2415Den 2352 16 1 := by decide +kernel
private theorem r2415G148 : Budget r2415Packed 2415 r2415Den 2368 16 3 := by decide +kernel
private theorem r2415G149 : Budget r2415Packed 2415 r2415Den 2384 16 29 := by decide +kernel
private theorem r2415G150 : Budget r2415Packed 2415 r2415Den 2400 16 50 := by decide +kernel
private theorem r2415G151 : Budget r2415Packed 2415 r2415Den 2416 16 13 := by decide +kernel
private theorem r2415G152 : Budget r2415Packed 2415 r2415Den 2432 16 23 := by decide +kernel
private theorem r2415G153 : Budget r2415Packed 2415 r2415Den 2448 16 9 := by decide +kernel
private theorem r2415G154 : Budget r2415Packed 2415 r2415Den 2464 16 12 := by decide +kernel
private theorem r2415G155 : Budget r2415Packed 2415 r2415Den 2480 16 13 := by decide +kernel
private theorem r2415G156 : Budget r2415Packed 2415 r2415Den 2496 16 16 := by decide +kernel
private theorem r2415G157 : Budget r2415Packed 2415 r2415Den 2512 16 19 := by decide +kernel
private theorem r2415G158 : Budget r2415Packed 2415 r2415Den 2528 16 13 := by decide +kernel
private theorem r2415G159 : Budget r2415Packed 2415 r2415Den 2544 16 24 := by decide +kernel
private theorem r2415G160 : Budget r2415Packed 2415 r2415Den 2560 16 43 := by decide +kernel
private theorem r2415G161 : Budget r2415Packed 2415 r2415Den 2576 16 36 := by decide +kernel
private theorem r2415G162 : Budget r2415Packed 2415 r2415Den 2592 16 59 := by decide +kernel
private theorem r2415G163 : Budget r2415Packed 2415 r2415Den 2608 16 41 := by decide +kernel
private theorem r2415G164 : Budget r2415Packed 2415 r2415Den 2624 16 39 := by decide +kernel
private theorem r2415G165 : Budget r2415Packed 2415 r2415Den 2640 16 122 := by decide +kernel
private theorem r2415G166 : Budget r2415Packed 2415 r2415Den 2656 16 146 := by decide +kernel
private theorem r2415G167 : Budget r2415Packed 2415 r2415Den 2672 16 105 := by decide +kernel
private theorem r2415G168 : Budget r2415Packed 2415 r2415Den 2688 16 4 := by decide +kernel
private theorem r2415G169 : Budget r2415Packed 2415 r2415Den 2704 4 0 := by decide +kernel
private theorem r2415S2304N32 : Budget r2415Packed 2415 r2415Den 2304 32 2 := @join r2415Packed 2415 r2415Den 2304 16 16 1 1 r2415G144 r2415G145
private theorem r2415S2336N32 : Budget r2415Packed 2415 r2415Den 2336 32 2 := @join r2415Packed 2415 r2415Den 2336 16 16 1 1 r2415G146 r2415G147
private theorem r2415S2368N32 : Budget r2415Packed 2415 r2415Den 2368 32 32 := @join r2415Packed 2415 r2415Den 2368 16 16 3 29 r2415G148 r2415G149
private theorem r2415S2400N32 : Budget r2415Packed 2415 r2415Den 2400 32 63 := @join r2415Packed 2415 r2415Den 2400 16 16 50 13 r2415G150 r2415G151
private theorem r2415S2432N32 : Budget r2415Packed 2415 r2415Den 2432 32 32 := @join r2415Packed 2415 r2415Den 2432 16 16 23 9 r2415G152 r2415G153
private theorem r2415S2464N32 : Budget r2415Packed 2415 r2415Den 2464 32 25 := @join r2415Packed 2415 r2415Den 2464 16 16 12 13 r2415G154 r2415G155
private theorem r2415S2496N32 : Budget r2415Packed 2415 r2415Den 2496 32 35 := @join r2415Packed 2415 r2415Den 2496 16 16 16 19 r2415G156 r2415G157
private theorem r2415S2528N32 : Budget r2415Packed 2415 r2415Den 2528 32 37 := @join r2415Packed 2415 r2415Den 2528 16 16 13 24 r2415G158 r2415G159
private theorem r2415S2560N32 : Budget r2415Packed 2415 r2415Den 2560 32 79 := @join r2415Packed 2415 r2415Den 2560 16 16 43 36 r2415G160 r2415G161
private theorem r2415S2592N32 : Budget r2415Packed 2415 r2415Den 2592 32 100 := @join r2415Packed 2415 r2415Den 2592 16 16 59 41 r2415G162 r2415G163
private theorem r2415S2624N32 : Budget r2415Packed 2415 r2415Den 2624 32 161 := @join r2415Packed 2415 r2415Den 2624 16 16 39 122 r2415G164 r2415G165
private theorem r2415S2656N32 : Budget r2415Packed 2415 r2415Den 2656 32 251 := @join r2415Packed 2415 r2415Den 2656 16 16 146 105 r2415G166 r2415G167
private theorem r2415S2688N20 : Budget r2415Packed 2415 r2415Den 2688 20 4 := @join r2415Packed 2415 r2415Den 2688 16 4 4 0 r2415G168 r2415G169
private theorem r2415S2304N64 : Budget r2415Packed 2415 r2415Den 2304 64 4 := @join r2415Packed 2415 r2415Den 2304 32 32 2 2 r2415S2304N32 r2415S2336N32
private theorem r2415S2368N64 : Budget r2415Packed 2415 r2415Den 2368 64 95 := @join r2415Packed 2415 r2415Den 2368 32 32 32 63 r2415S2368N32 r2415S2400N32
private theorem r2415S2432N64 : Budget r2415Packed 2415 r2415Den 2432 64 57 := @join r2415Packed 2415 r2415Den 2432 32 32 32 25 r2415S2432N32 r2415S2464N32
private theorem r2415S2496N64 : Budget r2415Packed 2415 r2415Den 2496 64 72 := @join r2415Packed 2415 r2415Den 2496 32 32 35 37 r2415S2496N32 r2415S2528N32
private theorem r2415S2560N64 : Budget r2415Packed 2415 r2415Den 2560 64 179 := @join r2415Packed 2415 r2415Den 2560 32 32 79 100 r2415S2560N32 r2415S2592N32
private theorem r2415S2624N64 : Budget r2415Packed 2415 r2415Den 2624 64 412 := @join r2415Packed 2415 r2415Den 2624 32 32 161 251 r2415S2624N32 r2415S2656N32
private theorem r2415S2304N128 : Budget r2415Packed 2415 r2415Den 2304 128 99 := @join r2415Packed 2415 r2415Den 2304 64 64 4 95 r2415S2304N64 r2415S2368N64
private theorem r2415S2432N128 : Budget r2415Packed 2415 r2415Den 2432 128 129 := @join r2415Packed 2415 r2415Den 2432 64 64 57 72 r2415S2432N64 r2415S2496N64
private theorem r2415S2560N128 : Budget r2415Packed 2415 r2415Den 2560 128 591 := @join r2415Packed 2415 r2415Den 2560 64 64 179 412 r2415S2560N64 r2415S2624N64
private theorem r2415S2304N256 : Budget r2415Packed 2415 r2415Den 2304 256 228 := @join r2415Packed 2415 r2415Den 2304 128 128 99 129 r2415S2304N128 r2415S2432N128
private theorem r2415S2560N148 : Budget r2415Packed 2415 r2415Den 2560 148 595 := @join r2415Packed 2415 r2415Den 2560 128 20 591 4 r2415S2560N128 r2415S2688N20
private theorem r2415S2304N404 : Budget r2415Packed 2415 r2415Den 2304 404 823 := @join r2415Packed 2415 r2415Den 2304 256 148 228 595 r2415S2304N256 r2415S2560N148
theorem r2415Part3 : Budget r2415Packed 2415 r2415Den 2304 404 823 := r2415S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
