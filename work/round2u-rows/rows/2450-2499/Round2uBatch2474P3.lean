import Round2uBatch2474Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2474G144 : Budget r2474Packed 2474 r2474Den 2304 16 1 := by decide +kernel
private theorem r2474G145 : Budget r2474Packed 2474 r2474Den 2320 16 1 := by decide +kernel
private theorem r2474G146 : Budget r2474Packed 2474 r2474Den 2336 16 1 := by decide +kernel
private theorem r2474G147 : Budget r2474Packed 2474 r2474Den 2352 16 1 := by decide +kernel
private theorem r2474G148 : Budget r2474Packed 2474 r2474Den 2368 16 5 := by decide +kernel
private theorem r2474G149 : Budget r2474Packed 2474 r2474Den 2384 16 293 := by decide +kernel
private theorem r2474G150 : Budget r2474Packed 2474 r2474Den 2400 16 133 := by decide +kernel
private theorem r2474G151 : Budget r2474Packed 2474 r2474Den 2416 16 155 := by decide +kernel
private theorem r2474G152 : Budget r2474Packed 2474 r2474Den 2432 16 90 := by decide +kernel
private theorem r2474G153 : Budget r2474Packed 2474 r2474Den 2448 16 95 := by decide +kernel
private theorem r2474G154 : Budget r2474Packed 2474 r2474Den 2464 16 148 := by decide +kernel
private theorem r2474G155 : Budget r2474Packed 2474 r2474Den 2480 16 61 := by decide +kernel
private theorem r2474G156 : Budget r2474Packed 2474 r2474Den 2496 16 105 := by decide +kernel
private theorem r2474G157 : Budget r2474Packed 2474 r2474Den 2512 16 99 := by decide +kernel
private theorem r2474G158 : Budget r2474Packed 2474 r2474Den 2528 16 105 := by decide +kernel
private theorem r2474G159 : Budget r2474Packed 2474 r2474Den 2544 16 145 := by decide +kernel
private theorem r2474G160 : Budget r2474Packed 2474 r2474Den 2560 16 178 := by decide +kernel
private theorem r2474G161 : Budget r2474Packed 2474 r2474Den 2576 16 273 := by decide +kernel
private theorem r2474G162 : Budget r2474Packed 2474 r2474Den 2592 16 418 := by decide +kernel
private theorem r2474G163 : Budget r2474Packed 2474 r2474Den 2608 16 426 := by decide +kernel
private theorem r2474G164 : Budget r2474Packed 2474 r2474Den 2624 16 657 := by decide +kernel
private theorem r2474G165 : Budget r2474Packed 2474 r2474Den 2640 16 894 := by decide +kernel
private theorem r2474G166 : Budget r2474Packed 2474 r2474Den 2656 16 958 := by decide +kernel
private theorem r2474G167 : Budget r2474Packed 2474 r2474Den 2672 16 920 := by decide +kernel
private theorem r2474G168 : Budget r2474Packed 2474 r2474Den 2688 16 21 := by decide +kernel
private theorem r2474G169 : Budget r2474Packed 2474 r2474Den 2704 4 0 := by decide +kernel
private theorem r2474S2304N32 : Budget r2474Packed 2474 r2474Den 2304 32 2 := @join r2474Packed 2474 r2474Den 2304 16 16 1 1 r2474G144 r2474G145
private theorem r2474S2336N32 : Budget r2474Packed 2474 r2474Den 2336 32 2 := @join r2474Packed 2474 r2474Den 2336 16 16 1 1 r2474G146 r2474G147
private theorem r2474S2368N32 : Budget r2474Packed 2474 r2474Den 2368 32 298 := @join r2474Packed 2474 r2474Den 2368 16 16 5 293 r2474G148 r2474G149
private theorem r2474S2400N32 : Budget r2474Packed 2474 r2474Den 2400 32 288 := @join r2474Packed 2474 r2474Den 2400 16 16 133 155 r2474G150 r2474G151
private theorem r2474S2432N32 : Budget r2474Packed 2474 r2474Den 2432 32 185 := @join r2474Packed 2474 r2474Den 2432 16 16 90 95 r2474G152 r2474G153
private theorem r2474S2464N32 : Budget r2474Packed 2474 r2474Den 2464 32 209 := @join r2474Packed 2474 r2474Den 2464 16 16 148 61 r2474G154 r2474G155
private theorem r2474S2496N32 : Budget r2474Packed 2474 r2474Den 2496 32 204 := @join r2474Packed 2474 r2474Den 2496 16 16 105 99 r2474G156 r2474G157
private theorem r2474S2528N32 : Budget r2474Packed 2474 r2474Den 2528 32 250 := @join r2474Packed 2474 r2474Den 2528 16 16 105 145 r2474G158 r2474G159
private theorem r2474S2560N32 : Budget r2474Packed 2474 r2474Den 2560 32 451 := @join r2474Packed 2474 r2474Den 2560 16 16 178 273 r2474G160 r2474G161
private theorem r2474S2592N32 : Budget r2474Packed 2474 r2474Den 2592 32 844 := @join r2474Packed 2474 r2474Den 2592 16 16 418 426 r2474G162 r2474G163
private theorem r2474S2624N32 : Budget r2474Packed 2474 r2474Den 2624 32 1551 := @join r2474Packed 2474 r2474Den 2624 16 16 657 894 r2474G164 r2474G165
private theorem r2474S2656N32 : Budget r2474Packed 2474 r2474Den 2656 32 1878 := @join r2474Packed 2474 r2474Den 2656 16 16 958 920 r2474G166 r2474G167
private theorem r2474S2688N20 : Budget r2474Packed 2474 r2474Den 2688 20 21 := @join r2474Packed 2474 r2474Den 2688 16 4 21 0 r2474G168 r2474G169
private theorem r2474S2304N64 : Budget r2474Packed 2474 r2474Den 2304 64 4 := @join r2474Packed 2474 r2474Den 2304 32 32 2 2 r2474S2304N32 r2474S2336N32
private theorem r2474S2368N64 : Budget r2474Packed 2474 r2474Den 2368 64 586 := @join r2474Packed 2474 r2474Den 2368 32 32 298 288 r2474S2368N32 r2474S2400N32
private theorem r2474S2432N64 : Budget r2474Packed 2474 r2474Den 2432 64 394 := @join r2474Packed 2474 r2474Den 2432 32 32 185 209 r2474S2432N32 r2474S2464N32
private theorem r2474S2496N64 : Budget r2474Packed 2474 r2474Den 2496 64 454 := @join r2474Packed 2474 r2474Den 2496 32 32 204 250 r2474S2496N32 r2474S2528N32
private theorem r2474S2560N64 : Budget r2474Packed 2474 r2474Den 2560 64 1295 := @join r2474Packed 2474 r2474Den 2560 32 32 451 844 r2474S2560N32 r2474S2592N32
private theorem r2474S2624N64 : Budget r2474Packed 2474 r2474Den 2624 64 3429 := @join r2474Packed 2474 r2474Den 2624 32 32 1551 1878 r2474S2624N32 r2474S2656N32
private theorem r2474S2304N128 : Budget r2474Packed 2474 r2474Den 2304 128 590 := @join r2474Packed 2474 r2474Den 2304 64 64 4 586 r2474S2304N64 r2474S2368N64
private theorem r2474S2432N128 : Budget r2474Packed 2474 r2474Den 2432 128 848 := @join r2474Packed 2474 r2474Den 2432 64 64 394 454 r2474S2432N64 r2474S2496N64
private theorem r2474S2560N128 : Budget r2474Packed 2474 r2474Den 2560 128 4724 := @join r2474Packed 2474 r2474Den 2560 64 64 1295 3429 r2474S2560N64 r2474S2624N64
private theorem r2474S2304N256 : Budget r2474Packed 2474 r2474Den 2304 256 1438 := @join r2474Packed 2474 r2474Den 2304 128 128 590 848 r2474S2304N128 r2474S2432N128
private theorem r2474S2560N148 : Budget r2474Packed 2474 r2474Den 2560 148 4745 := @join r2474Packed 2474 r2474Den 2560 128 20 4724 21 r2474S2560N128 r2474S2688N20
private theorem r2474S2304N404 : Budget r2474Packed 2474 r2474Den 2304 404 6183 := @join r2474Packed 2474 r2474Den 2304 256 148 1438 4745 r2474S2304N256 r2474S2560N148
theorem r2474Part3 : Budget r2474Packed 2474 r2474Den 2304 404 6183 := r2474S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
