import Round2uBatch2562Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2562G144 : Budget r2562Packed 2562 r2562Den 2304 16 1 := by decide +kernel
private theorem r2562G145 : Budget r2562Packed 2562 r2562Den 2320 16 1 := by decide +kernel
private theorem r2562G146 : Budget r2562Packed 2562 r2562Den 2336 16 1 := by decide +kernel
private theorem r2562G147 : Budget r2562Packed 2562 r2562Den 2352 16 1 := by decide +kernel
private theorem r2562G148 : Budget r2562Packed 2562 r2562Den 2368 16 4 := by decide +kernel
private theorem r2562G149 : Budget r2562Packed 2562 r2562Den 2384 16 283 := by decide +kernel
private theorem r2562G150 : Budget r2562Packed 2562 r2562Den 2400 16 169 := by decide +kernel
private theorem r2562G151 : Budget r2562Packed 2562 r2562Den 2416 16 119 := by decide +kernel
private theorem r2562G152 : Budget r2562Packed 2562 r2562Den 2432 16 107 := by decide +kernel
private theorem r2562G153 : Budget r2562Packed 2562 r2562Den 2448 16 40 := by decide +kernel
private theorem r2562G154 : Budget r2562Packed 2562 r2562Den 2464 16 89 := by decide +kernel
private theorem r2562G155 : Budget r2562Packed 2562 r2562Den 2480 16 70 := by decide +kernel
private theorem r2562G156 : Budget r2562Packed 2562 r2562Den 2496 16 83 := by decide +kernel
private theorem r2562G157 : Budget r2562Packed 2562 r2562Den 2512 16 83 := by decide +kernel
private theorem r2562G158 : Budget r2562Packed 2562 r2562Den 2528 16 155 := by decide +kernel
private theorem r2562G159 : Budget r2562Packed 2562 r2562Den 2544 16 116 := by decide +kernel
private theorem r2562G160 : Budget r2562Packed 2562 r2562Den 2560 16 283 := by decide +kernel
private theorem r2562G161 : Budget r2562Packed 2562 r2562Den 2576 16 192 := by decide +kernel
private theorem r2562G162 : Budget r2562Packed 2562 r2562Den 2592 16 460 := by decide +kernel
private theorem r2562G163 : Budget r2562Packed 2562 r2562Den 2608 16 521 := by decide +kernel
private theorem r2562G164 : Budget r2562Packed 2562 r2562Den 2624 16 255 := by decide +kernel
private theorem r2562G165 : Budget r2562Packed 2562 r2562Den 2640 16 564 := by decide +kernel
private theorem r2562G166 : Budget r2562Packed 2562 r2562Den 2656 16 722 := by decide +kernel
private theorem r2562G167 : Budget r2562Packed 2562 r2562Den 2672 16 388 := by decide +kernel
private theorem r2562G168 : Budget r2562Packed 2562 r2562Den 2688 16 14 := by decide +kernel
private theorem r2562G169 : Budget r2562Packed 2562 r2562Den 2704 4 0 := by decide +kernel
private theorem r2562S2304N32 : Budget r2562Packed 2562 r2562Den 2304 32 2 := @join r2562Packed 2562 r2562Den 2304 16 16 1 1 r2562G144 r2562G145
private theorem r2562S2336N32 : Budget r2562Packed 2562 r2562Den 2336 32 2 := @join r2562Packed 2562 r2562Den 2336 16 16 1 1 r2562G146 r2562G147
private theorem r2562S2368N32 : Budget r2562Packed 2562 r2562Den 2368 32 287 := @join r2562Packed 2562 r2562Den 2368 16 16 4 283 r2562G148 r2562G149
private theorem r2562S2400N32 : Budget r2562Packed 2562 r2562Den 2400 32 288 := @join r2562Packed 2562 r2562Den 2400 16 16 169 119 r2562G150 r2562G151
private theorem r2562S2432N32 : Budget r2562Packed 2562 r2562Den 2432 32 147 := @join r2562Packed 2562 r2562Den 2432 16 16 107 40 r2562G152 r2562G153
private theorem r2562S2464N32 : Budget r2562Packed 2562 r2562Den 2464 32 159 := @join r2562Packed 2562 r2562Den 2464 16 16 89 70 r2562G154 r2562G155
private theorem r2562S2496N32 : Budget r2562Packed 2562 r2562Den 2496 32 166 := @join r2562Packed 2562 r2562Den 2496 16 16 83 83 r2562G156 r2562G157
private theorem r2562S2528N32 : Budget r2562Packed 2562 r2562Den 2528 32 271 := @join r2562Packed 2562 r2562Den 2528 16 16 155 116 r2562G158 r2562G159
private theorem r2562S2560N32 : Budget r2562Packed 2562 r2562Den 2560 32 475 := @join r2562Packed 2562 r2562Den 2560 16 16 283 192 r2562G160 r2562G161
private theorem r2562S2592N32 : Budget r2562Packed 2562 r2562Den 2592 32 981 := @join r2562Packed 2562 r2562Den 2592 16 16 460 521 r2562G162 r2562G163
private theorem r2562S2624N32 : Budget r2562Packed 2562 r2562Den 2624 32 819 := @join r2562Packed 2562 r2562Den 2624 16 16 255 564 r2562G164 r2562G165
private theorem r2562S2656N32 : Budget r2562Packed 2562 r2562Den 2656 32 1110 := @join r2562Packed 2562 r2562Den 2656 16 16 722 388 r2562G166 r2562G167
private theorem r2562S2688N20 : Budget r2562Packed 2562 r2562Den 2688 20 14 := @join r2562Packed 2562 r2562Den 2688 16 4 14 0 r2562G168 r2562G169
private theorem r2562S2304N64 : Budget r2562Packed 2562 r2562Den 2304 64 4 := @join r2562Packed 2562 r2562Den 2304 32 32 2 2 r2562S2304N32 r2562S2336N32
private theorem r2562S2368N64 : Budget r2562Packed 2562 r2562Den 2368 64 575 := @join r2562Packed 2562 r2562Den 2368 32 32 287 288 r2562S2368N32 r2562S2400N32
private theorem r2562S2432N64 : Budget r2562Packed 2562 r2562Den 2432 64 306 := @join r2562Packed 2562 r2562Den 2432 32 32 147 159 r2562S2432N32 r2562S2464N32
private theorem r2562S2496N64 : Budget r2562Packed 2562 r2562Den 2496 64 437 := @join r2562Packed 2562 r2562Den 2496 32 32 166 271 r2562S2496N32 r2562S2528N32
private theorem r2562S2560N64 : Budget r2562Packed 2562 r2562Den 2560 64 1456 := @join r2562Packed 2562 r2562Den 2560 32 32 475 981 r2562S2560N32 r2562S2592N32
private theorem r2562S2624N64 : Budget r2562Packed 2562 r2562Den 2624 64 1929 := @join r2562Packed 2562 r2562Den 2624 32 32 819 1110 r2562S2624N32 r2562S2656N32
private theorem r2562S2304N128 : Budget r2562Packed 2562 r2562Den 2304 128 579 := @join r2562Packed 2562 r2562Den 2304 64 64 4 575 r2562S2304N64 r2562S2368N64
private theorem r2562S2432N128 : Budget r2562Packed 2562 r2562Den 2432 128 743 := @join r2562Packed 2562 r2562Den 2432 64 64 306 437 r2562S2432N64 r2562S2496N64
private theorem r2562S2560N128 : Budget r2562Packed 2562 r2562Den 2560 128 3385 := @join r2562Packed 2562 r2562Den 2560 64 64 1456 1929 r2562S2560N64 r2562S2624N64
private theorem r2562S2304N256 : Budget r2562Packed 2562 r2562Den 2304 256 1322 := @join r2562Packed 2562 r2562Den 2304 128 128 579 743 r2562S2304N128 r2562S2432N128
private theorem r2562S2560N148 : Budget r2562Packed 2562 r2562Den 2560 148 3399 := @join r2562Packed 2562 r2562Den 2560 128 20 3385 14 r2562S2560N128 r2562S2688N20
private theorem r2562S2304N404 : Budget r2562Packed 2562 r2562Den 2304 404 4721 := @join r2562Packed 2562 r2562Den 2304 256 148 1322 3399 r2562S2304N256 r2562S2560N148
theorem r2562Part3 : Budget r2562Packed 2562 r2562Den 2304 404 4721 := r2562S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
