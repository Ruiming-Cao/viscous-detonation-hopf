import Round2uBatch2510Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2510G144 : Budget r2510Packed 2510 r2510Den 2304 16 1 := by decide +kernel
private theorem r2510G145 : Budget r2510Packed 2510 r2510Den 2320 16 1 := by decide +kernel
private theorem r2510G146 : Budget r2510Packed 2510 r2510Den 2336 16 1 := by decide +kernel
private theorem r2510G147 : Budget r2510Packed 2510 r2510Den 2352 16 1 := by decide +kernel
private theorem r2510G148 : Budget r2510Packed 2510 r2510Den 2368 16 4 := by decide +kernel
private theorem r2510G149 : Budget r2510Packed 2510 r2510Den 2384 16 307 := by decide +kernel
private theorem r2510G150 : Budget r2510Packed 2510 r2510Den 2400 16 180 := by decide +kernel
private theorem r2510G151 : Budget r2510Packed 2510 r2510Den 2416 16 227 := by decide +kernel
private theorem r2510G152 : Budget r2510Packed 2510 r2510Den 2432 16 183 := by decide +kernel
private theorem r2510G153 : Budget r2510Packed 2510 r2510Den 2448 16 89 := by decide +kernel
private theorem r2510G154 : Budget r2510Packed 2510 r2510Den 2464 16 81 := by decide +kernel
private theorem r2510G155 : Budget r2510Packed 2510 r2510Den 2480 16 130 := by decide +kernel
private theorem r2510G156 : Budget r2510Packed 2510 r2510Den 2496 16 93 := by decide +kernel
private theorem r2510G157 : Budget r2510Packed 2510 r2510Den 2512 16 78 := by decide +kernel
private theorem r2510G158 : Budget r2510Packed 2510 r2510Den 2528 16 237 := by decide +kernel
private theorem r2510G159 : Budget r2510Packed 2510 r2510Den 2544 16 164 := by decide +kernel
private theorem r2510G160 : Budget r2510Packed 2510 r2510Den 2560 16 117 := by decide +kernel
private theorem r2510G161 : Budget r2510Packed 2510 r2510Den 2576 16 165 := by decide +kernel
private theorem r2510G162 : Budget r2510Packed 2510 r2510Den 2592 16 410 := by decide +kernel
private theorem r2510G163 : Budget r2510Packed 2510 r2510Den 2608 16 405 := by decide +kernel
private theorem r2510G164 : Budget r2510Packed 2510 r2510Den 2624 16 622 := by decide +kernel
private theorem r2510G165 : Budget r2510Packed 2510 r2510Den 2640 16 809 := by decide +kernel
private theorem r2510G166 : Budget r2510Packed 2510 r2510Den 2656 16 1079 := by decide +kernel
private theorem r2510G167 : Budget r2510Packed 2510 r2510Den 2672 16 366 := by decide +kernel
private theorem r2510G168 : Budget r2510Packed 2510 r2510Den 2688 16 25 := by decide +kernel
private theorem r2510G169 : Budget r2510Packed 2510 r2510Den 2704 4 0 := by decide +kernel
private theorem r2510S2304N32 : Budget r2510Packed 2510 r2510Den 2304 32 2 := @join r2510Packed 2510 r2510Den 2304 16 16 1 1 r2510G144 r2510G145
private theorem r2510S2336N32 : Budget r2510Packed 2510 r2510Den 2336 32 2 := @join r2510Packed 2510 r2510Den 2336 16 16 1 1 r2510G146 r2510G147
private theorem r2510S2368N32 : Budget r2510Packed 2510 r2510Den 2368 32 311 := @join r2510Packed 2510 r2510Den 2368 16 16 4 307 r2510G148 r2510G149
private theorem r2510S2400N32 : Budget r2510Packed 2510 r2510Den 2400 32 407 := @join r2510Packed 2510 r2510Den 2400 16 16 180 227 r2510G150 r2510G151
private theorem r2510S2432N32 : Budget r2510Packed 2510 r2510Den 2432 32 272 := @join r2510Packed 2510 r2510Den 2432 16 16 183 89 r2510G152 r2510G153
private theorem r2510S2464N32 : Budget r2510Packed 2510 r2510Den 2464 32 211 := @join r2510Packed 2510 r2510Den 2464 16 16 81 130 r2510G154 r2510G155
private theorem r2510S2496N32 : Budget r2510Packed 2510 r2510Den 2496 32 171 := @join r2510Packed 2510 r2510Den 2496 16 16 93 78 r2510G156 r2510G157
private theorem r2510S2528N32 : Budget r2510Packed 2510 r2510Den 2528 32 401 := @join r2510Packed 2510 r2510Den 2528 16 16 237 164 r2510G158 r2510G159
private theorem r2510S2560N32 : Budget r2510Packed 2510 r2510Den 2560 32 282 := @join r2510Packed 2510 r2510Den 2560 16 16 117 165 r2510G160 r2510G161
private theorem r2510S2592N32 : Budget r2510Packed 2510 r2510Den 2592 32 815 := @join r2510Packed 2510 r2510Den 2592 16 16 410 405 r2510G162 r2510G163
private theorem r2510S2624N32 : Budget r2510Packed 2510 r2510Den 2624 32 1431 := @join r2510Packed 2510 r2510Den 2624 16 16 622 809 r2510G164 r2510G165
private theorem r2510S2656N32 : Budget r2510Packed 2510 r2510Den 2656 32 1445 := @join r2510Packed 2510 r2510Den 2656 16 16 1079 366 r2510G166 r2510G167
private theorem r2510S2688N20 : Budget r2510Packed 2510 r2510Den 2688 20 25 := @join r2510Packed 2510 r2510Den 2688 16 4 25 0 r2510G168 r2510G169
private theorem r2510S2304N64 : Budget r2510Packed 2510 r2510Den 2304 64 4 := @join r2510Packed 2510 r2510Den 2304 32 32 2 2 r2510S2304N32 r2510S2336N32
private theorem r2510S2368N64 : Budget r2510Packed 2510 r2510Den 2368 64 718 := @join r2510Packed 2510 r2510Den 2368 32 32 311 407 r2510S2368N32 r2510S2400N32
private theorem r2510S2432N64 : Budget r2510Packed 2510 r2510Den 2432 64 483 := @join r2510Packed 2510 r2510Den 2432 32 32 272 211 r2510S2432N32 r2510S2464N32
private theorem r2510S2496N64 : Budget r2510Packed 2510 r2510Den 2496 64 572 := @join r2510Packed 2510 r2510Den 2496 32 32 171 401 r2510S2496N32 r2510S2528N32
private theorem r2510S2560N64 : Budget r2510Packed 2510 r2510Den 2560 64 1097 := @join r2510Packed 2510 r2510Den 2560 32 32 282 815 r2510S2560N32 r2510S2592N32
private theorem r2510S2624N64 : Budget r2510Packed 2510 r2510Den 2624 64 2876 := @join r2510Packed 2510 r2510Den 2624 32 32 1431 1445 r2510S2624N32 r2510S2656N32
private theorem r2510S2304N128 : Budget r2510Packed 2510 r2510Den 2304 128 722 := @join r2510Packed 2510 r2510Den 2304 64 64 4 718 r2510S2304N64 r2510S2368N64
private theorem r2510S2432N128 : Budget r2510Packed 2510 r2510Den 2432 128 1055 := @join r2510Packed 2510 r2510Den 2432 64 64 483 572 r2510S2432N64 r2510S2496N64
private theorem r2510S2560N128 : Budget r2510Packed 2510 r2510Den 2560 128 3973 := @join r2510Packed 2510 r2510Den 2560 64 64 1097 2876 r2510S2560N64 r2510S2624N64
private theorem r2510S2304N256 : Budget r2510Packed 2510 r2510Den 2304 256 1777 := @join r2510Packed 2510 r2510Den 2304 128 128 722 1055 r2510S2304N128 r2510S2432N128
private theorem r2510S2560N148 : Budget r2510Packed 2510 r2510Den 2560 148 3998 := @join r2510Packed 2510 r2510Den 2560 128 20 3973 25 r2510S2560N128 r2510S2688N20
private theorem r2510S2304N404 : Budget r2510Packed 2510 r2510Den 2304 404 5775 := @join r2510Packed 2510 r2510Den 2304 256 148 1777 3998 r2510S2304N256 r2510S2560N148
theorem r2510Part3 : Budget r2510Packed 2510 r2510Den 2304 404 5775 := r2510S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
