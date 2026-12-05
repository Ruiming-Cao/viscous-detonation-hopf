import Round2uBatch2361Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2361G144 : Budget r2361Packed 2361 r2361Den 2304 16 1 := by decide +kernel
private theorem r2361G145 : Budget r2361Packed 2361 r2361Den 2320 16 1 := by decide +kernel
private theorem r2361G146 : Budget r2361Packed 2361 r2361Den 2336 16 3 := by decide +kernel
private theorem r2361G147 : Budget r2361Packed 2361 r2361Den 2352 16 25 := by decide +kernel
private theorem r2361G148 : Budget r2361Packed 2361 r2361Den 2368 16 35 := by decide +kernel
private theorem r2361G149 : Budget r2361Packed 2361 r2361Den 2384 16 11 := by decide +kernel
private theorem r2361G150 : Budget r2361Packed 2361 r2361Den 2400 16 9 := by decide +kernel
private theorem r2361G151 : Budget r2361Packed 2361 r2361Den 2416 16 6 := by decide +kernel
private theorem r2361G152 : Budget r2361Packed 2361 r2361Den 2432 16 14 := by decide +kernel
private theorem r2361G153 : Budget r2361Packed 2361 r2361Den 2448 16 7 := by decide +kernel
private theorem r2361G154 : Budget r2361Packed 2361 r2361Den 2464 16 9 := by decide +kernel
private theorem r2361G155 : Budget r2361Packed 2361 r2361Den 2480 16 4 := by decide +kernel
private theorem r2361G156 : Budget r2361Packed 2361 r2361Den 2496 16 6 := by decide +kernel
private theorem r2361G157 : Budget r2361Packed 2361 r2361Den 2512 16 9 := by decide +kernel
private theorem r2361G158 : Budget r2361Packed 2361 r2361Den 2528 16 7 := by decide +kernel
private theorem r2361G159 : Budget r2361Packed 2361 r2361Den 2544 16 13 := by decide +kernel
private theorem r2361G160 : Budget r2361Packed 2361 r2361Den 2560 16 25 := by decide +kernel
private theorem r2361G161 : Budget r2361Packed 2361 r2361Den 2576 16 45 := by decide +kernel
private theorem r2361G162 : Budget r2361Packed 2361 r2361Den 2592 16 32 := by decide +kernel
private theorem r2361G163 : Budget r2361Packed 2361 r2361Den 2608 16 64 := by decide +kernel
private theorem r2361G164 : Budget r2361Packed 2361 r2361Den 2624 16 53 := by decide +kernel
private theorem r2361G165 : Budget r2361Packed 2361 r2361Den 2640 16 82 := by decide +kernel
private theorem r2361G166 : Budget r2361Packed 2361 r2361Den 2656 16 63 := by decide +kernel
private theorem r2361G167 : Budget r2361Packed 2361 r2361Den 2672 16 60 := by decide +kernel
private theorem r2361G168 : Budget r2361Packed 2361 r2361Den 2688 16 2 := by decide +kernel
private theorem r2361G169 : Budget r2361Packed 2361 r2361Den 2704 4 0 := by decide +kernel
private theorem r2361S2304N32 : Budget r2361Packed 2361 r2361Den 2304 32 2 := @join r2361Packed 2361 r2361Den 2304 16 16 1 1 r2361G144 r2361G145
private theorem r2361S2336N32 : Budget r2361Packed 2361 r2361Den 2336 32 28 := @join r2361Packed 2361 r2361Den 2336 16 16 3 25 r2361G146 r2361G147
private theorem r2361S2368N32 : Budget r2361Packed 2361 r2361Den 2368 32 46 := @join r2361Packed 2361 r2361Den 2368 16 16 35 11 r2361G148 r2361G149
private theorem r2361S2400N32 : Budget r2361Packed 2361 r2361Den 2400 32 15 := @join r2361Packed 2361 r2361Den 2400 16 16 9 6 r2361G150 r2361G151
private theorem r2361S2432N32 : Budget r2361Packed 2361 r2361Den 2432 32 21 := @join r2361Packed 2361 r2361Den 2432 16 16 14 7 r2361G152 r2361G153
private theorem r2361S2464N32 : Budget r2361Packed 2361 r2361Den 2464 32 13 := @join r2361Packed 2361 r2361Den 2464 16 16 9 4 r2361G154 r2361G155
private theorem r2361S2496N32 : Budget r2361Packed 2361 r2361Den 2496 32 15 := @join r2361Packed 2361 r2361Den 2496 16 16 6 9 r2361G156 r2361G157
private theorem r2361S2528N32 : Budget r2361Packed 2361 r2361Den 2528 32 20 := @join r2361Packed 2361 r2361Den 2528 16 16 7 13 r2361G158 r2361G159
private theorem r2361S2560N32 : Budget r2361Packed 2361 r2361Den 2560 32 70 := @join r2361Packed 2361 r2361Den 2560 16 16 25 45 r2361G160 r2361G161
private theorem r2361S2592N32 : Budget r2361Packed 2361 r2361Den 2592 32 96 := @join r2361Packed 2361 r2361Den 2592 16 16 32 64 r2361G162 r2361G163
private theorem r2361S2624N32 : Budget r2361Packed 2361 r2361Den 2624 32 135 := @join r2361Packed 2361 r2361Den 2624 16 16 53 82 r2361G164 r2361G165
private theorem r2361S2656N32 : Budget r2361Packed 2361 r2361Den 2656 32 123 := @join r2361Packed 2361 r2361Den 2656 16 16 63 60 r2361G166 r2361G167
private theorem r2361S2688N20 : Budget r2361Packed 2361 r2361Den 2688 20 2 := @join r2361Packed 2361 r2361Den 2688 16 4 2 0 r2361G168 r2361G169
private theorem r2361S2304N64 : Budget r2361Packed 2361 r2361Den 2304 64 30 := @join r2361Packed 2361 r2361Den 2304 32 32 2 28 r2361S2304N32 r2361S2336N32
private theorem r2361S2368N64 : Budget r2361Packed 2361 r2361Den 2368 64 61 := @join r2361Packed 2361 r2361Den 2368 32 32 46 15 r2361S2368N32 r2361S2400N32
private theorem r2361S2432N64 : Budget r2361Packed 2361 r2361Den 2432 64 34 := @join r2361Packed 2361 r2361Den 2432 32 32 21 13 r2361S2432N32 r2361S2464N32
private theorem r2361S2496N64 : Budget r2361Packed 2361 r2361Den 2496 64 35 := @join r2361Packed 2361 r2361Den 2496 32 32 15 20 r2361S2496N32 r2361S2528N32
private theorem r2361S2560N64 : Budget r2361Packed 2361 r2361Den 2560 64 166 := @join r2361Packed 2361 r2361Den 2560 32 32 70 96 r2361S2560N32 r2361S2592N32
private theorem r2361S2624N64 : Budget r2361Packed 2361 r2361Den 2624 64 258 := @join r2361Packed 2361 r2361Den 2624 32 32 135 123 r2361S2624N32 r2361S2656N32
private theorem r2361S2304N128 : Budget r2361Packed 2361 r2361Den 2304 128 91 := @join r2361Packed 2361 r2361Den 2304 64 64 30 61 r2361S2304N64 r2361S2368N64
private theorem r2361S2432N128 : Budget r2361Packed 2361 r2361Den 2432 128 69 := @join r2361Packed 2361 r2361Den 2432 64 64 34 35 r2361S2432N64 r2361S2496N64
private theorem r2361S2560N128 : Budget r2361Packed 2361 r2361Den 2560 128 424 := @join r2361Packed 2361 r2361Den 2560 64 64 166 258 r2361S2560N64 r2361S2624N64
private theorem r2361S2304N256 : Budget r2361Packed 2361 r2361Den 2304 256 160 := @join r2361Packed 2361 r2361Den 2304 128 128 91 69 r2361S2304N128 r2361S2432N128
private theorem r2361S2560N148 : Budget r2361Packed 2361 r2361Den 2560 148 426 := @join r2361Packed 2361 r2361Den 2560 128 20 424 2 r2361S2560N128 r2361S2688N20
private theorem r2361S2304N404 : Budget r2361Packed 2361 r2361Den 2304 404 586 := @join r2361Packed 2361 r2361Den 2304 256 148 160 426 r2361S2304N256 r2361S2560N148
theorem r2361Part3 : Budget r2361Packed 2361 r2361Den 2304 404 586 := r2361S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
