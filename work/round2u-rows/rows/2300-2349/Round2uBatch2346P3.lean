import Round2uBatch2346Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2346G144 : Budget r2346Packed 2346 r2346Den 2304 16 3 := by decide +kernel
private theorem r2346G145 : Budget r2346Packed 2346 r2346Den 2320 16 15 := by decide +kernel
private theorem r2346G146 : Budget r2346Packed 2346 r2346Den 2336 16 61 := by decide +kernel
private theorem r2346G147 : Budget r2346Packed 2346 r2346Den 2352 16 27 := by decide +kernel
private theorem r2346G148 : Budget r2346Packed 2346 r2346Den 2368 16 23 := by decide +kernel
private theorem r2346G149 : Budget r2346Packed 2346 r2346Den 2384 16 23 := by decide +kernel
private theorem r2346G150 : Budget r2346Packed 2346 r2346Den 2400 16 20 := by decide +kernel
private theorem r2346G151 : Budget r2346Packed 2346 r2346Den 2416 16 13 := by decide +kernel
private theorem r2346G152 : Budget r2346Packed 2346 r2346Den 2432 16 16 := by decide +kernel
private theorem r2346G153 : Budget r2346Packed 2346 r2346Den 2448 16 7 := by decide +kernel
private theorem r2346G154 : Budget r2346Packed 2346 r2346Den 2464 16 5 := by decide +kernel
private theorem r2346G155 : Budget r2346Packed 2346 r2346Den 2480 16 7 := by decide +kernel
private theorem r2346G156 : Budget r2346Packed 2346 r2346Den 2496 16 6 := by decide +kernel
private theorem r2346G157 : Budget r2346Packed 2346 r2346Den 2512 16 8 := by decide +kernel
private theorem r2346G158 : Budget r2346Packed 2346 r2346Den 2528 16 8 := by decide +kernel
private theorem r2346G159 : Budget r2346Packed 2346 r2346Den 2544 16 13 := by decide +kernel
private theorem r2346G160 : Budget r2346Packed 2346 r2346Den 2560 16 10 := by decide +kernel
private theorem r2346G161 : Budget r2346Packed 2346 r2346Den 2576 16 28 := by decide +kernel
private theorem r2346G162 : Budget r2346Packed 2346 r2346Den 2592 16 31 := by decide +kernel
private theorem r2346G163 : Budget r2346Packed 2346 r2346Den 2608 16 41 := by decide +kernel
private theorem r2346G164 : Budget r2346Packed 2346 r2346Den 2624 16 26 := by decide +kernel
private theorem r2346G165 : Budget r2346Packed 2346 r2346Den 2640 16 40 := by decide +kernel
private theorem r2346G166 : Budget r2346Packed 2346 r2346Den 2656 16 99 := by decide +kernel
private theorem r2346G167 : Budget r2346Packed 2346 r2346Den 2672 16 70 := by decide +kernel
private theorem r2346G168 : Budget r2346Packed 2346 r2346Den 2688 16 2 := by decide +kernel
private theorem r2346G169 : Budget r2346Packed 2346 r2346Den 2704 4 0 := by decide +kernel
private theorem r2346S2304N32 : Budget r2346Packed 2346 r2346Den 2304 32 18 := @join r2346Packed 2346 r2346Den 2304 16 16 3 15 r2346G144 r2346G145
private theorem r2346S2336N32 : Budget r2346Packed 2346 r2346Den 2336 32 88 := @join r2346Packed 2346 r2346Den 2336 16 16 61 27 r2346G146 r2346G147
private theorem r2346S2368N32 : Budget r2346Packed 2346 r2346Den 2368 32 46 := @join r2346Packed 2346 r2346Den 2368 16 16 23 23 r2346G148 r2346G149
private theorem r2346S2400N32 : Budget r2346Packed 2346 r2346Den 2400 32 33 := @join r2346Packed 2346 r2346Den 2400 16 16 20 13 r2346G150 r2346G151
private theorem r2346S2432N32 : Budget r2346Packed 2346 r2346Den 2432 32 23 := @join r2346Packed 2346 r2346Den 2432 16 16 16 7 r2346G152 r2346G153
private theorem r2346S2464N32 : Budget r2346Packed 2346 r2346Den 2464 32 12 := @join r2346Packed 2346 r2346Den 2464 16 16 5 7 r2346G154 r2346G155
private theorem r2346S2496N32 : Budget r2346Packed 2346 r2346Den 2496 32 14 := @join r2346Packed 2346 r2346Den 2496 16 16 6 8 r2346G156 r2346G157
private theorem r2346S2528N32 : Budget r2346Packed 2346 r2346Den 2528 32 21 := @join r2346Packed 2346 r2346Den 2528 16 16 8 13 r2346G158 r2346G159
private theorem r2346S2560N32 : Budget r2346Packed 2346 r2346Den 2560 32 38 := @join r2346Packed 2346 r2346Den 2560 16 16 10 28 r2346G160 r2346G161
private theorem r2346S2592N32 : Budget r2346Packed 2346 r2346Den 2592 32 72 := @join r2346Packed 2346 r2346Den 2592 16 16 31 41 r2346G162 r2346G163
private theorem r2346S2624N32 : Budget r2346Packed 2346 r2346Den 2624 32 66 := @join r2346Packed 2346 r2346Den 2624 16 16 26 40 r2346G164 r2346G165
private theorem r2346S2656N32 : Budget r2346Packed 2346 r2346Den 2656 32 169 := @join r2346Packed 2346 r2346Den 2656 16 16 99 70 r2346G166 r2346G167
private theorem r2346S2688N20 : Budget r2346Packed 2346 r2346Den 2688 20 2 := @join r2346Packed 2346 r2346Den 2688 16 4 2 0 r2346G168 r2346G169
private theorem r2346S2304N64 : Budget r2346Packed 2346 r2346Den 2304 64 106 := @join r2346Packed 2346 r2346Den 2304 32 32 18 88 r2346S2304N32 r2346S2336N32
private theorem r2346S2368N64 : Budget r2346Packed 2346 r2346Den 2368 64 79 := @join r2346Packed 2346 r2346Den 2368 32 32 46 33 r2346S2368N32 r2346S2400N32
private theorem r2346S2432N64 : Budget r2346Packed 2346 r2346Den 2432 64 35 := @join r2346Packed 2346 r2346Den 2432 32 32 23 12 r2346S2432N32 r2346S2464N32
private theorem r2346S2496N64 : Budget r2346Packed 2346 r2346Den 2496 64 35 := @join r2346Packed 2346 r2346Den 2496 32 32 14 21 r2346S2496N32 r2346S2528N32
private theorem r2346S2560N64 : Budget r2346Packed 2346 r2346Den 2560 64 110 := @join r2346Packed 2346 r2346Den 2560 32 32 38 72 r2346S2560N32 r2346S2592N32
private theorem r2346S2624N64 : Budget r2346Packed 2346 r2346Den 2624 64 235 := @join r2346Packed 2346 r2346Den 2624 32 32 66 169 r2346S2624N32 r2346S2656N32
private theorem r2346S2304N128 : Budget r2346Packed 2346 r2346Den 2304 128 185 := @join r2346Packed 2346 r2346Den 2304 64 64 106 79 r2346S2304N64 r2346S2368N64
private theorem r2346S2432N128 : Budget r2346Packed 2346 r2346Den 2432 128 70 := @join r2346Packed 2346 r2346Den 2432 64 64 35 35 r2346S2432N64 r2346S2496N64
private theorem r2346S2560N128 : Budget r2346Packed 2346 r2346Den 2560 128 345 := @join r2346Packed 2346 r2346Den 2560 64 64 110 235 r2346S2560N64 r2346S2624N64
private theorem r2346S2304N256 : Budget r2346Packed 2346 r2346Den 2304 256 255 := @join r2346Packed 2346 r2346Den 2304 128 128 185 70 r2346S2304N128 r2346S2432N128
private theorem r2346S2560N148 : Budget r2346Packed 2346 r2346Den 2560 148 347 := @join r2346Packed 2346 r2346Den 2560 128 20 345 2 r2346S2560N128 r2346S2688N20
private theorem r2346S2304N404 : Budget r2346Packed 2346 r2346Den 2304 404 602 := @join r2346Packed 2346 r2346Den 2304 256 148 255 347 r2346S2304N256 r2346S2560N148
theorem r2346Part3 : Budget r2346Packed 2346 r2346Den 2304 404 602 := r2346S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
