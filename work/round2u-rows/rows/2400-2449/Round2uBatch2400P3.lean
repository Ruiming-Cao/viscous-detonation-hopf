import Round2uBatch2400Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2400G144 : Budget r2400Packed 2400 r2400Den 2304 16 1 := by decide +kernel
private theorem r2400G145 : Budget r2400Packed 2400 r2400Den 2320 16 1 := by decide +kernel
private theorem r2400G146 : Budget r2400Packed 2400 r2400Den 2336 16 1 := by decide +kernel
private theorem r2400G147 : Budget r2400Packed 2400 r2400Den 2352 16 1 := by decide +kernel
private theorem r2400G148 : Budget r2400Packed 2400 r2400Den 2368 16 1 := by decide +kernel
private theorem r2400G149 : Budget r2400Packed 2400 r2400Den 2384 16 14 := by decide +kernel
private theorem r2400G150 : Budget r2400Packed 2400 r2400Den 2400 16 10 := by decide +kernel
private theorem r2400G151 : Budget r2400Packed 2400 r2400Den 2416 16 10 := by decide +kernel
private theorem r2400G152 : Budget r2400Packed 2400 r2400Den 2432 16 8 := by decide +kernel
private theorem r2400G153 : Budget r2400Packed 2400 r2400Den 2448 16 8 := by decide +kernel
private theorem r2400G154 : Budget r2400Packed 2400 r2400Den 2464 16 7 := by decide +kernel
private theorem r2400G155 : Budget r2400Packed 2400 r2400Den 2480 16 6 := by decide +kernel
private theorem r2400G156 : Budget r2400Packed 2400 r2400Den 2496 16 7 := by decide +kernel
private theorem r2400G157 : Budget r2400Packed 2400 r2400Den 2512 16 9 := by decide +kernel
private theorem r2400G158 : Budget r2400Packed 2400 r2400Den 2528 16 7 := by decide +kernel
private theorem r2400G159 : Budget r2400Packed 2400 r2400Den 2544 16 18 := by decide +kernel
private theorem r2400G160 : Budget r2400Packed 2400 r2400Den 2560 16 30 := by decide +kernel
private theorem r2400G161 : Budget r2400Packed 2400 r2400Den 2576 16 31 := by decide +kernel
private theorem r2400G162 : Budget r2400Packed 2400 r2400Den 2592 16 27 := by decide +kernel
private theorem r2400G163 : Budget r2400Packed 2400 r2400Den 2608 16 27 := by decide +kernel
private theorem r2400G164 : Budget r2400Packed 2400 r2400Den 2624 16 71 := by decide +kernel
private theorem r2400G165 : Budget r2400Packed 2400 r2400Den 2640 16 53 := by decide +kernel
private theorem r2400G166 : Budget r2400Packed 2400 r2400Den 2656 16 56 := by decide +kernel
private theorem r2400G167 : Budget r2400Packed 2400 r2400Den 2672 16 62 := by decide +kernel
private theorem r2400G168 : Budget r2400Packed 2400 r2400Den 2688 16 2 := by decide +kernel
private theorem r2400G169 : Budget r2400Packed 2400 r2400Den 2704 4 0 := by decide +kernel
private theorem r2400S2304N32 : Budget r2400Packed 2400 r2400Den 2304 32 2 := @join r2400Packed 2400 r2400Den 2304 16 16 1 1 r2400G144 r2400G145
private theorem r2400S2336N32 : Budget r2400Packed 2400 r2400Den 2336 32 2 := @join r2400Packed 2400 r2400Den 2336 16 16 1 1 r2400G146 r2400G147
private theorem r2400S2368N32 : Budget r2400Packed 2400 r2400Den 2368 32 15 := @join r2400Packed 2400 r2400Den 2368 16 16 1 14 r2400G148 r2400G149
private theorem r2400S2400N32 : Budget r2400Packed 2400 r2400Den 2400 32 20 := @join r2400Packed 2400 r2400Den 2400 16 16 10 10 r2400G150 r2400G151
private theorem r2400S2432N32 : Budget r2400Packed 2400 r2400Den 2432 32 16 := @join r2400Packed 2400 r2400Den 2432 16 16 8 8 r2400G152 r2400G153
private theorem r2400S2464N32 : Budget r2400Packed 2400 r2400Den 2464 32 13 := @join r2400Packed 2400 r2400Den 2464 16 16 7 6 r2400G154 r2400G155
private theorem r2400S2496N32 : Budget r2400Packed 2400 r2400Den 2496 32 16 := @join r2400Packed 2400 r2400Den 2496 16 16 7 9 r2400G156 r2400G157
private theorem r2400S2528N32 : Budget r2400Packed 2400 r2400Den 2528 32 25 := @join r2400Packed 2400 r2400Den 2528 16 16 7 18 r2400G158 r2400G159
private theorem r2400S2560N32 : Budget r2400Packed 2400 r2400Den 2560 32 61 := @join r2400Packed 2400 r2400Den 2560 16 16 30 31 r2400G160 r2400G161
private theorem r2400S2592N32 : Budget r2400Packed 2400 r2400Den 2592 32 54 := @join r2400Packed 2400 r2400Den 2592 16 16 27 27 r2400G162 r2400G163
private theorem r2400S2624N32 : Budget r2400Packed 2400 r2400Den 2624 32 124 := @join r2400Packed 2400 r2400Den 2624 16 16 71 53 r2400G164 r2400G165
private theorem r2400S2656N32 : Budget r2400Packed 2400 r2400Den 2656 32 118 := @join r2400Packed 2400 r2400Den 2656 16 16 56 62 r2400G166 r2400G167
private theorem r2400S2688N20 : Budget r2400Packed 2400 r2400Den 2688 20 2 := @join r2400Packed 2400 r2400Den 2688 16 4 2 0 r2400G168 r2400G169
private theorem r2400S2304N64 : Budget r2400Packed 2400 r2400Den 2304 64 4 := @join r2400Packed 2400 r2400Den 2304 32 32 2 2 r2400S2304N32 r2400S2336N32
private theorem r2400S2368N64 : Budget r2400Packed 2400 r2400Den 2368 64 35 := @join r2400Packed 2400 r2400Den 2368 32 32 15 20 r2400S2368N32 r2400S2400N32
private theorem r2400S2432N64 : Budget r2400Packed 2400 r2400Den 2432 64 29 := @join r2400Packed 2400 r2400Den 2432 32 32 16 13 r2400S2432N32 r2400S2464N32
private theorem r2400S2496N64 : Budget r2400Packed 2400 r2400Den 2496 64 41 := @join r2400Packed 2400 r2400Den 2496 32 32 16 25 r2400S2496N32 r2400S2528N32
private theorem r2400S2560N64 : Budget r2400Packed 2400 r2400Den 2560 64 115 := @join r2400Packed 2400 r2400Den 2560 32 32 61 54 r2400S2560N32 r2400S2592N32
private theorem r2400S2624N64 : Budget r2400Packed 2400 r2400Den 2624 64 242 := @join r2400Packed 2400 r2400Den 2624 32 32 124 118 r2400S2624N32 r2400S2656N32
private theorem r2400S2304N128 : Budget r2400Packed 2400 r2400Den 2304 128 39 := @join r2400Packed 2400 r2400Den 2304 64 64 4 35 r2400S2304N64 r2400S2368N64
private theorem r2400S2432N128 : Budget r2400Packed 2400 r2400Den 2432 128 70 := @join r2400Packed 2400 r2400Den 2432 64 64 29 41 r2400S2432N64 r2400S2496N64
private theorem r2400S2560N128 : Budget r2400Packed 2400 r2400Den 2560 128 357 := @join r2400Packed 2400 r2400Den 2560 64 64 115 242 r2400S2560N64 r2400S2624N64
private theorem r2400S2304N256 : Budget r2400Packed 2400 r2400Den 2304 256 109 := @join r2400Packed 2400 r2400Den 2304 128 128 39 70 r2400S2304N128 r2400S2432N128
private theorem r2400S2560N148 : Budget r2400Packed 2400 r2400Den 2560 148 359 := @join r2400Packed 2400 r2400Den 2560 128 20 357 2 r2400S2560N128 r2400S2688N20
private theorem r2400S2304N404 : Budget r2400Packed 2400 r2400Den 2304 404 468 := @join r2400Packed 2400 r2400Den 2304 256 148 109 359 r2400S2304N256 r2400S2560N148
theorem r2400Part3 : Budget r2400Packed 2400 r2400Den 2304 404 468 := r2400S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
