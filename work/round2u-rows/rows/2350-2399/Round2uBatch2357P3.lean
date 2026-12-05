import Round2uBatch2357Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2357G144 : Budget r2357Packed 2357 r2357Den 2304 16 1 := by decide +kernel
private theorem r2357G145 : Budget r2357Packed 2357 r2357Den 2320 16 1 := by decide +kernel
private theorem r2357G146 : Budget r2357Packed 2357 r2357Den 2336 16 4 := by decide +kernel
private theorem r2357G147 : Budget r2357Packed 2357 r2357Den 2352 16 27 := by decide +kernel
private theorem r2357G148 : Budget r2357Packed 2357 r2357Den 2368 16 22 := by decide +kernel
private theorem r2357G149 : Budget r2357Packed 2357 r2357Den 2384 16 10 := by decide +kernel
private theorem r2357G150 : Budget r2357Packed 2357 r2357Den 2400 16 8 := by decide +kernel
private theorem r2357G151 : Budget r2357Packed 2357 r2357Den 2416 16 11 := by decide +kernel
private theorem r2357G152 : Budget r2357Packed 2357 r2357Den 2432 16 8 := by decide +kernel
private theorem r2357G153 : Budget r2357Packed 2357 r2357Den 2448 16 4 := by decide +kernel
private theorem r2357G154 : Budget r2357Packed 2357 r2357Den 2464 16 8 := by decide +kernel
private theorem r2357G155 : Budget r2357Packed 2357 r2357Den 2480 16 8 := by decide +kernel
private theorem r2357G156 : Budget r2357Packed 2357 r2357Den 2496 16 10 := by decide +kernel
private theorem r2357G157 : Budget r2357Packed 2357 r2357Den 2512 16 10 := by decide +kernel
private theorem r2357G158 : Budget r2357Packed 2357 r2357Den 2528 16 5 := by decide +kernel
private theorem r2357G159 : Budget r2357Packed 2357 r2357Den 2544 16 16 := by decide +kernel
private theorem r2357G160 : Budget r2357Packed 2357 r2357Den 2560 16 18 := by decide +kernel
private theorem r2357G161 : Budget r2357Packed 2357 r2357Den 2576 16 19 := by decide +kernel
private theorem r2357G162 : Budget r2357Packed 2357 r2357Den 2592 16 23 := by decide +kernel
private theorem r2357G163 : Budget r2357Packed 2357 r2357Den 2608 16 33 := by decide +kernel
private theorem r2357G164 : Budget r2357Packed 2357 r2357Den 2624 16 43 := by decide +kernel
private theorem r2357G165 : Budget r2357Packed 2357 r2357Den 2640 16 60 := by decide +kernel
private theorem r2357G166 : Budget r2357Packed 2357 r2357Den 2656 16 77 := by decide +kernel
private theorem r2357G167 : Budget r2357Packed 2357 r2357Den 2672 16 56 := by decide +kernel
private theorem r2357G168 : Budget r2357Packed 2357 r2357Den 2688 16 2 := by decide +kernel
private theorem r2357G169 : Budget r2357Packed 2357 r2357Den 2704 4 0 := by decide +kernel
private theorem r2357S2304N32 : Budget r2357Packed 2357 r2357Den 2304 32 2 := @join r2357Packed 2357 r2357Den 2304 16 16 1 1 r2357G144 r2357G145
private theorem r2357S2336N32 : Budget r2357Packed 2357 r2357Den 2336 32 31 := @join r2357Packed 2357 r2357Den 2336 16 16 4 27 r2357G146 r2357G147
private theorem r2357S2368N32 : Budget r2357Packed 2357 r2357Den 2368 32 32 := @join r2357Packed 2357 r2357Den 2368 16 16 22 10 r2357G148 r2357G149
private theorem r2357S2400N32 : Budget r2357Packed 2357 r2357Den 2400 32 19 := @join r2357Packed 2357 r2357Den 2400 16 16 8 11 r2357G150 r2357G151
private theorem r2357S2432N32 : Budget r2357Packed 2357 r2357Den 2432 32 12 := @join r2357Packed 2357 r2357Den 2432 16 16 8 4 r2357G152 r2357G153
private theorem r2357S2464N32 : Budget r2357Packed 2357 r2357Den 2464 32 16 := @join r2357Packed 2357 r2357Den 2464 16 16 8 8 r2357G154 r2357G155
private theorem r2357S2496N32 : Budget r2357Packed 2357 r2357Den 2496 32 20 := @join r2357Packed 2357 r2357Den 2496 16 16 10 10 r2357G156 r2357G157
private theorem r2357S2528N32 : Budget r2357Packed 2357 r2357Den 2528 32 21 := @join r2357Packed 2357 r2357Den 2528 16 16 5 16 r2357G158 r2357G159
private theorem r2357S2560N32 : Budget r2357Packed 2357 r2357Den 2560 32 37 := @join r2357Packed 2357 r2357Den 2560 16 16 18 19 r2357G160 r2357G161
private theorem r2357S2592N32 : Budget r2357Packed 2357 r2357Den 2592 32 56 := @join r2357Packed 2357 r2357Den 2592 16 16 23 33 r2357G162 r2357G163
private theorem r2357S2624N32 : Budget r2357Packed 2357 r2357Den 2624 32 103 := @join r2357Packed 2357 r2357Den 2624 16 16 43 60 r2357G164 r2357G165
private theorem r2357S2656N32 : Budget r2357Packed 2357 r2357Den 2656 32 133 := @join r2357Packed 2357 r2357Den 2656 16 16 77 56 r2357G166 r2357G167
private theorem r2357S2688N20 : Budget r2357Packed 2357 r2357Den 2688 20 2 := @join r2357Packed 2357 r2357Den 2688 16 4 2 0 r2357G168 r2357G169
private theorem r2357S2304N64 : Budget r2357Packed 2357 r2357Den 2304 64 33 := @join r2357Packed 2357 r2357Den 2304 32 32 2 31 r2357S2304N32 r2357S2336N32
private theorem r2357S2368N64 : Budget r2357Packed 2357 r2357Den 2368 64 51 := @join r2357Packed 2357 r2357Den 2368 32 32 32 19 r2357S2368N32 r2357S2400N32
private theorem r2357S2432N64 : Budget r2357Packed 2357 r2357Den 2432 64 28 := @join r2357Packed 2357 r2357Den 2432 32 32 12 16 r2357S2432N32 r2357S2464N32
private theorem r2357S2496N64 : Budget r2357Packed 2357 r2357Den 2496 64 41 := @join r2357Packed 2357 r2357Den 2496 32 32 20 21 r2357S2496N32 r2357S2528N32
private theorem r2357S2560N64 : Budget r2357Packed 2357 r2357Den 2560 64 93 := @join r2357Packed 2357 r2357Den 2560 32 32 37 56 r2357S2560N32 r2357S2592N32
private theorem r2357S2624N64 : Budget r2357Packed 2357 r2357Den 2624 64 236 := @join r2357Packed 2357 r2357Den 2624 32 32 103 133 r2357S2624N32 r2357S2656N32
private theorem r2357S2304N128 : Budget r2357Packed 2357 r2357Den 2304 128 84 := @join r2357Packed 2357 r2357Den 2304 64 64 33 51 r2357S2304N64 r2357S2368N64
private theorem r2357S2432N128 : Budget r2357Packed 2357 r2357Den 2432 128 69 := @join r2357Packed 2357 r2357Den 2432 64 64 28 41 r2357S2432N64 r2357S2496N64
private theorem r2357S2560N128 : Budget r2357Packed 2357 r2357Den 2560 128 329 := @join r2357Packed 2357 r2357Den 2560 64 64 93 236 r2357S2560N64 r2357S2624N64
private theorem r2357S2304N256 : Budget r2357Packed 2357 r2357Den 2304 256 153 := @join r2357Packed 2357 r2357Den 2304 128 128 84 69 r2357S2304N128 r2357S2432N128
private theorem r2357S2560N148 : Budget r2357Packed 2357 r2357Den 2560 148 331 := @join r2357Packed 2357 r2357Den 2560 128 20 329 2 r2357S2560N128 r2357S2688N20
private theorem r2357S2304N404 : Budget r2357Packed 2357 r2357Den 2304 404 484 := @join r2357Packed 2357 r2357Den 2304 256 148 153 331 r2357S2304N256 r2357S2560N148
theorem r2357Part3 : Budget r2357Packed 2357 r2357Den 2304 404 484 := r2357S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
