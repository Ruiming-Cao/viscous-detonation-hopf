import Round2uBatch2363Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2363G144 : Budget r2363Packed 2363 r2363Den 2304 16 1 := by decide +kernel
private theorem r2363G145 : Budget r2363Packed 2363 r2363Den 2320 16 4 := by decide +kernel
private theorem r2363G146 : Budget r2363Packed 2363 r2363Den 2336 16 10 := by decide +kernel
private theorem r2363G147 : Budget r2363Packed 2363 r2363Den 2352 16 16 := by decide +kernel
private theorem r2363G148 : Budget r2363Packed 2363 r2363Den 2368 16 10 := by decide +kernel
private theorem r2363G149 : Budget r2363Packed 2363 r2363Den 2384 16 5 := by decide +kernel
private theorem r2363G150 : Budget r2363Packed 2363 r2363Den 2400 16 7 := by decide +kernel
private theorem r2363G151 : Budget r2363Packed 2363 r2363Den 2416 16 5 := by decide +kernel
private theorem r2363G152 : Budget r2363Packed 2363 r2363Den 2432 16 7 := by decide +kernel
private theorem r2363G153 : Budget r2363Packed 2363 r2363Den 2448 16 6 := by decide +kernel
private theorem r2363G154 : Budget r2363Packed 2363 r2363Den 2464 16 4 := by decide +kernel
private theorem r2363G155 : Budget r2363Packed 2363 r2363Den 2480 16 4 := by decide +kernel
private theorem r2363G156 : Budget r2363Packed 2363 r2363Den 2496 16 6 := by decide +kernel
private theorem r2363G157 : Budget r2363Packed 2363 r2363Den 2512 16 4 := by decide +kernel
private theorem r2363G158 : Budget r2363Packed 2363 r2363Den 2528 16 6 := by decide +kernel
private theorem r2363G159 : Budget r2363Packed 2363 r2363Den 2544 16 5 := by decide +kernel
private theorem r2363G160 : Budget r2363Packed 2363 r2363Den 2560 16 7 := by decide +kernel
private theorem r2363G161 : Budget r2363Packed 2363 r2363Den 2576 16 8 := by decide +kernel
private theorem r2363G162 : Budget r2363Packed 2363 r2363Den 2592 16 7 := by decide +kernel
private theorem r2363G163 : Budget r2363Packed 2363 r2363Den 2608 16 30 := by decide +kernel
private theorem r2363G164 : Budget r2363Packed 2363 r2363Den 2624 16 19 := by decide +kernel
private theorem r2363G165 : Budget r2363Packed 2363 r2363Den 2640 16 36 := by decide +kernel
private theorem r2363G166 : Budget r2363Packed 2363 r2363Den 2656 16 40 := by decide +kernel
private theorem r2363G167 : Budget r2363Packed 2363 r2363Den 2672 16 29 := by decide +kernel
private theorem r2363G168 : Budget r2363Packed 2363 r2363Den 2688 16 1 := by decide +kernel
private theorem r2363G169 : Budget r2363Packed 2363 r2363Den 2704 4 0 := by decide +kernel
private theorem r2363S2304N32 : Budget r2363Packed 2363 r2363Den 2304 32 5 := @join r2363Packed 2363 r2363Den 2304 16 16 1 4 r2363G144 r2363G145
private theorem r2363S2336N32 : Budget r2363Packed 2363 r2363Den 2336 32 26 := @join r2363Packed 2363 r2363Den 2336 16 16 10 16 r2363G146 r2363G147
private theorem r2363S2368N32 : Budget r2363Packed 2363 r2363Den 2368 32 15 := @join r2363Packed 2363 r2363Den 2368 16 16 10 5 r2363G148 r2363G149
private theorem r2363S2400N32 : Budget r2363Packed 2363 r2363Den 2400 32 12 := @join r2363Packed 2363 r2363Den 2400 16 16 7 5 r2363G150 r2363G151
private theorem r2363S2432N32 : Budget r2363Packed 2363 r2363Den 2432 32 13 := @join r2363Packed 2363 r2363Den 2432 16 16 7 6 r2363G152 r2363G153
private theorem r2363S2464N32 : Budget r2363Packed 2363 r2363Den 2464 32 8 := @join r2363Packed 2363 r2363Den 2464 16 16 4 4 r2363G154 r2363G155
private theorem r2363S2496N32 : Budget r2363Packed 2363 r2363Den 2496 32 10 := @join r2363Packed 2363 r2363Den 2496 16 16 6 4 r2363G156 r2363G157
private theorem r2363S2528N32 : Budget r2363Packed 2363 r2363Den 2528 32 11 := @join r2363Packed 2363 r2363Den 2528 16 16 6 5 r2363G158 r2363G159
private theorem r2363S2560N32 : Budget r2363Packed 2363 r2363Den 2560 32 15 := @join r2363Packed 2363 r2363Den 2560 16 16 7 8 r2363G160 r2363G161
private theorem r2363S2592N32 : Budget r2363Packed 2363 r2363Den 2592 32 37 := @join r2363Packed 2363 r2363Den 2592 16 16 7 30 r2363G162 r2363G163
private theorem r2363S2624N32 : Budget r2363Packed 2363 r2363Den 2624 32 55 := @join r2363Packed 2363 r2363Den 2624 16 16 19 36 r2363G164 r2363G165
private theorem r2363S2656N32 : Budget r2363Packed 2363 r2363Den 2656 32 69 := @join r2363Packed 2363 r2363Den 2656 16 16 40 29 r2363G166 r2363G167
private theorem r2363S2688N20 : Budget r2363Packed 2363 r2363Den 2688 20 1 := @join r2363Packed 2363 r2363Den 2688 16 4 1 0 r2363G168 r2363G169
private theorem r2363S2304N64 : Budget r2363Packed 2363 r2363Den 2304 64 31 := @join r2363Packed 2363 r2363Den 2304 32 32 5 26 r2363S2304N32 r2363S2336N32
private theorem r2363S2368N64 : Budget r2363Packed 2363 r2363Den 2368 64 27 := @join r2363Packed 2363 r2363Den 2368 32 32 15 12 r2363S2368N32 r2363S2400N32
private theorem r2363S2432N64 : Budget r2363Packed 2363 r2363Den 2432 64 21 := @join r2363Packed 2363 r2363Den 2432 32 32 13 8 r2363S2432N32 r2363S2464N32
private theorem r2363S2496N64 : Budget r2363Packed 2363 r2363Den 2496 64 21 := @join r2363Packed 2363 r2363Den 2496 32 32 10 11 r2363S2496N32 r2363S2528N32
private theorem r2363S2560N64 : Budget r2363Packed 2363 r2363Den 2560 64 52 := @join r2363Packed 2363 r2363Den 2560 32 32 15 37 r2363S2560N32 r2363S2592N32
private theorem r2363S2624N64 : Budget r2363Packed 2363 r2363Den 2624 64 124 := @join r2363Packed 2363 r2363Den 2624 32 32 55 69 r2363S2624N32 r2363S2656N32
private theorem r2363S2304N128 : Budget r2363Packed 2363 r2363Den 2304 128 58 := @join r2363Packed 2363 r2363Den 2304 64 64 31 27 r2363S2304N64 r2363S2368N64
private theorem r2363S2432N128 : Budget r2363Packed 2363 r2363Den 2432 128 42 := @join r2363Packed 2363 r2363Den 2432 64 64 21 21 r2363S2432N64 r2363S2496N64
private theorem r2363S2560N128 : Budget r2363Packed 2363 r2363Den 2560 128 176 := @join r2363Packed 2363 r2363Den 2560 64 64 52 124 r2363S2560N64 r2363S2624N64
private theorem r2363S2304N256 : Budget r2363Packed 2363 r2363Den 2304 256 100 := @join r2363Packed 2363 r2363Den 2304 128 128 58 42 r2363S2304N128 r2363S2432N128
private theorem r2363S2560N148 : Budget r2363Packed 2363 r2363Den 2560 148 177 := @join r2363Packed 2363 r2363Den 2560 128 20 176 1 r2363S2560N128 r2363S2688N20
private theorem r2363S2304N404 : Budget r2363Packed 2363 r2363Den 2304 404 277 := @join r2363Packed 2363 r2363Den 2304 256 148 100 177 r2363S2304N256 r2363S2560N148
theorem r2363Part3 : Budget r2363Packed 2363 r2363Den 2304 404 277 := r2363S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
