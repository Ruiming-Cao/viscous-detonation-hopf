import Round2uBatch0361Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0361G144 : Budget r0361Packed 361 r0361Den 2304 16 1 := by decide +kernel
private theorem r0361G145 : Budget r0361Packed 361 r0361Den 2320 16 1 := by decide +kernel
private theorem r0361G146 : Budget r0361Packed 361 r0361Den 2336 16 1 := by decide +kernel
private theorem r0361G147 : Budget r0361Packed 361 r0361Den 2352 16 1 := by decide +kernel
private theorem r0361G148 : Budget r0361Packed 361 r0361Den 2368 16 1 := by decide +kernel
private theorem r0361G149 : Budget r0361Packed 361 r0361Den 2384 16 1 := by decide +kernel
private theorem r0361G150 : Budget r0361Packed 361 r0361Den 2400 16 1 := by decide +kernel
private theorem r0361G151 : Budget r0361Packed 361 r0361Den 2416 16 1 := by decide +kernel
private theorem r0361G152 : Budget r0361Packed 361 r0361Den 2432 16 1 := by decide +kernel
private theorem r0361G153 : Budget r0361Packed 361 r0361Den 2448 16 1 := by decide +kernel
private theorem r0361G154 : Budget r0361Packed 361 r0361Den 2464 16 1 := by decide +kernel
private theorem r0361G155 : Budget r0361Packed 361 r0361Den 2480 16 1 := by decide +kernel
private theorem r0361G156 : Budget r0361Packed 361 r0361Den 2496 16 1 := by decide +kernel
private theorem r0361G157 : Budget r0361Packed 361 r0361Den 2512 16 1 := by decide +kernel
private theorem r0361G158 : Budget r0361Packed 361 r0361Den 2528 16 1 := by decide +kernel
private theorem r0361G159 : Budget r0361Packed 361 r0361Den 2544 16 1 := by decide +kernel
private theorem r0361G160 : Budget r0361Packed 361 r0361Den 2560 16 1 := by decide +kernel
private theorem r0361G161 : Budget r0361Packed 361 r0361Den 2576 16 1 := by decide +kernel
private theorem r0361G162 : Budget r0361Packed 361 r0361Den 2592 16 1 := by decide +kernel
private theorem r0361G163 : Budget r0361Packed 361 r0361Den 2608 16 1 := by decide +kernel
private theorem r0361G164 : Budget r0361Packed 361 r0361Den 2624 16 1 := by decide +kernel
private theorem r0361G165 : Budget r0361Packed 361 r0361Den 2640 16 1 := by decide +kernel
private theorem r0361G166 : Budget r0361Packed 361 r0361Den 2656 16 1 := by decide +kernel
private theorem r0361G167 : Budget r0361Packed 361 r0361Den 2672 16 1 := by decide +kernel
private theorem r0361G168 : Budget r0361Packed 361 r0361Den 2688 16 1 := by decide +kernel
private theorem r0361G169 : Budget r0361Packed 361 r0361Den 2704 4 0 := by decide +kernel
private theorem r0361S2304N32 : Budget r0361Packed 361 r0361Den 2304 32 2 := @join r0361Packed 361 r0361Den 2304 16 16 1 1 r0361G144 r0361G145
private theorem r0361S2336N32 : Budget r0361Packed 361 r0361Den 2336 32 2 := @join r0361Packed 361 r0361Den 2336 16 16 1 1 r0361G146 r0361G147
private theorem r0361S2368N32 : Budget r0361Packed 361 r0361Den 2368 32 2 := @join r0361Packed 361 r0361Den 2368 16 16 1 1 r0361G148 r0361G149
private theorem r0361S2400N32 : Budget r0361Packed 361 r0361Den 2400 32 2 := @join r0361Packed 361 r0361Den 2400 16 16 1 1 r0361G150 r0361G151
private theorem r0361S2432N32 : Budget r0361Packed 361 r0361Den 2432 32 2 := @join r0361Packed 361 r0361Den 2432 16 16 1 1 r0361G152 r0361G153
private theorem r0361S2464N32 : Budget r0361Packed 361 r0361Den 2464 32 2 := @join r0361Packed 361 r0361Den 2464 16 16 1 1 r0361G154 r0361G155
private theorem r0361S2496N32 : Budget r0361Packed 361 r0361Den 2496 32 2 := @join r0361Packed 361 r0361Den 2496 16 16 1 1 r0361G156 r0361G157
private theorem r0361S2528N32 : Budget r0361Packed 361 r0361Den 2528 32 2 := @join r0361Packed 361 r0361Den 2528 16 16 1 1 r0361G158 r0361G159
private theorem r0361S2560N32 : Budget r0361Packed 361 r0361Den 2560 32 2 := @join r0361Packed 361 r0361Den 2560 16 16 1 1 r0361G160 r0361G161
private theorem r0361S2592N32 : Budget r0361Packed 361 r0361Den 2592 32 2 := @join r0361Packed 361 r0361Den 2592 16 16 1 1 r0361G162 r0361G163
private theorem r0361S2624N32 : Budget r0361Packed 361 r0361Den 2624 32 2 := @join r0361Packed 361 r0361Den 2624 16 16 1 1 r0361G164 r0361G165
private theorem r0361S2656N32 : Budget r0361Packed 361 r0361Den 2656 32 2 := @join r0361Packed 361 r0361Den 2656 16 16 1 1 r0361G166 r0361G167
private theorem r0361S2688N20 : Budget r0361Packed 361 r0361Den 2688 20 1 := @join r0361Packed 361 r0361Den 2688 16 4 1 0 r0361G168 r0361G169
private theorem r0361S2304N64 : Budget r0361Packed 361 r0361Den 2304 64 4 := @join r0361Packed 361 r0361Den 2304 32 32 2 2 r0361S2304N32 r0361S2336N32
private theorem r0361S2368N64 : Budget r0361Packed 361 r0361Den 2368 64 4 := @join r0361Packed 361 r0361Den 2368 32 32 2 2 r0361S2368N32 r0361S2400N32
private theorem r0361S2432N64 : Budget r0361Packed 361 r0361Den 2432 64 4 := @join r0361Packed 361 r0361Den 2432 32 32 2 2 r0361S2432N32 r0361S2464N32
private theorem r0361S2496N64 : Budget r0361Packed 361 r0361Den 2496 64 4 := @join r0361Packed 361 r0361Den 2496 32 32 2 2 r0361S2496N32 r0361S2528N32
private theorem r0361S2560N64 : Budget r0361Packed 361 r0361Den 2560 64 4 := @join r0361Packed 361 r0361Den 2560 32 32 2 2 r0361S2560N32 r0361S2592N32
private theorem r0361S2624N64 : Budget r0361Packed 361 r0361Den 2624 64 4 := @join r0361Packed 361 r0361Den 2624 32 32 2 2 r0361S2624N32 r0361S2656N32
private theorem r0361S2304N128 : Budget r0361Packed 361 r0361Den 2304 128 8 := @join r0361Packed 361 r0361Den 2304 64 64 4 4 r0361S2304N64 r0361S2368N64
private theorem r0361S2432N128 : Budget r0361Packed 361 r0361Den 2432 128 8 := @join r0361Packed 361 r0361Den 2432 64 64 4 4 r0361S2432N64 r0361S2496N64
private theorem r0361S2560N128 : Budget r0361Packed 361 r0361Den 2560 128 8 := @join r0361Packed 361 r0361Den 2560 64 64 4 4 r0361S2560N64 r0361S2624N64
private theorem r0361S2304N256 : Budget r0361Packed 361 r0361Den 2304 256 16 := @join r0361Packed 361 r0361Den 2304 128 128 8 8 r0361S2304N128 r0361S2432N128
private theorem r0361S2560N148 : Budget r0361Packed 361 r0361Den 2560 148 9 := @join r0361Packed 361 r0361Den 2560 128 20 8 1 r0361S2560N128 r0361S2688N20
private theorem r0361S2304N404 : Budget r0361Packed 361 r0361Den 2304 404 25 := @join r0361Packed 361 r0361Den 2304 256 148 16 9 r0361S2304N256 r0361S2560N148
theorem r0361Part3 : Budget r0361Packed 361 r0361Den 2304 404 25 := r0361S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
