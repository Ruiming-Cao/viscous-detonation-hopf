import Round2uBatch2530Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2530G144 : Budget r2530Packed 2530 r2530Den 2304 16 1 := by decide +kernel
private theorem r2530G145 : Budget r2530Packed 2530 r2530Den 2320 16 1 := by decide +kernel
private theorem r2530G146 : Budget r2530Packed 2530 r2530Den 2336 16 1 := by decide +kernel
private theorem r2530G147 : Budget r2530Packed 2530 r2530Den 2352 16 1 := by decide +kernel
private theorem r2530G148 : Budget r2530Packed 2530 r2530Den 2368 16 4 := by decide +kernel
private theorem r2530G149 : Budget r2530Packed 2530 r2530Den 2384 16 365 := by decide +kernel
private theorem r2530G150 : Budget r2530Packed 2530 r2530Den 2400 16 155 := by decide +kernel
private theorem r2530G151 : Budget r2530Packed 2530 r2530Den 2416 16 155 := by decide +kernel
private theorem r2530G152 : Budget r2530Packed 2530 r2530Den 2432 16 138 := by decide +kernel
private theorem r2530G153 : Budget r2530Packed 2530 r2530Den 2448 16 126 := by decide +kernel
private theorem r2530G154 : Budget r2530Packed 2530 r2530Den 2464 16 49 := by decide +kernel
private theorem r2530G155 : Budget r2530Packed 2530 r2530Den 2480 16 104 := by decide +kernel
private theorem r2530G156 : Budget r2530Packed 2530 r2530Den 2496 16 111 := by decide +kernel
private theorem r2530G157 : Budget r2530Packed 2530 r2530Den 2512 16 116 := by decide +kernel
private theorem r2530G158 : Budget r2530Packed 2530 r2530Den 2528 16 163 := by decide +kernel
private theorem r2530G159 : Budget r2530Packed 2530 r2530Den 2544 16 133 := by decide +kernel
private theorem r2530G160 : Budget r2530Packed 2530 r2530Den 2560 16 191 := by decide +kernel
private theorem r2530G161 : Budget r2530Packed 2530 r2530Den 2576 16 322 := by decide +kernel
private theorem r2530G162 : Budget r2530Packed 2530 r2530Den 2592 16 305 := by decide +kernel
private theorem r2530G163 : Budget r2530Packed 2530 r2530Den 2608 16 556 := by decide +kernel
private theorem r2530G164 : Budget r2530Packed 2530 r2530Den 2624 16 516 := by decide +kernel
private theorem r2530G165 : Budget r2530Packed 2530 r2530Den 2640 16 317 := by decide +kernel
private theorem r2530G166 : Budget r2530Packed 2530 r2530Den 2656 16 676 := by decide +kernel
private theorem r2530G167 : Budget r2530Packed 2530 r2530Den 2672 16 608 := by decide +kernel
private theorem r2530G168 : Budget r2530Packed 2530 r2530Den 2688 16 18 := by decide +kernel
private theorem r2530G169 : Budget r2530Packed 2530 r2530Den 2704 4 0 := by decide +kernel
private theorem r2530S2304N32 : Budget r2530Packed 2530 r2530Den 2304 32 2 := @join r2530Packed 2530 r2530Den 2304 16 16 1 1 r2530G144 r2530G145
private theorem r2530S2336N32 : Budget r2530Packed 2530 r2530Den 2336 32 2 := @join r2530Packed 2530 r2530Den 2336 16 16 1 1 r2530G146 r2530G147
private theorem r2530S2368N32 : Budget r2530Packed 2530 r2530Den 2368 32 369 := @join r2530Packed 2530 r2530Den 2368 16 16 4 365 r2530G148 r2530G149
private theorem r2530S2400N32 : Budget r2530Packed 2530 r2530Den 2400 32 310 := @join r2530Packed 2530 r2530Den 2400 16 16 155 155 r2530G150 r2530G151
private theorem r2530S2432N32 : Budget r2530Packed 2530 r2530Den 2432 32 264 := @join r2530Packed 2530 r2530Den 2432 16 16 138 126 r2530G152 r2530G153
private theorem r2530S2464N32 : Budget r2530Packed 2530 r2530Den 2464 32 153 := @join r2530Packed 2530 r2530Den 2464 16 16 49 104 r2530G154 r2530G155
private theorem r2530S2496N32 : Budget r2530Packed 2530 r2530Den 2496 32 227 := @join r2530Packed 2530 r2530Den 2496 16 16 111 116 r2530G156 r2530G157
private theorem r2530S2528N32 : Budget r2530Packed 2530 r2530Den 2528 32 296 := @join r2530Packed 2530 r2530Den 2528 16 16 163 133 r2530G158 r2530G159
private theorem r2530S2560N32 : Budget r2530Packed 2530 r2530Den 2560 32 513 := @join r2530Packed 2530 r2530Den 2560 16 16 191 322 r2530G160 r2530G161
private theorem r2530S2592N32 : Budget r2530Packed 2530 r2530Den 2592 32 861 := @join r2530Packed 2530 r2530Den 2592 16 16 305 556 r2530G162 r2530G163
private theorem r2530S2624N32 : Budget r2530Packed 2530 r2530Den 2624 32 833 := @join r2530Packed 2530 r2530Den 2624 16 16 516 317 r2530G164 r2530G165
private theorem r2530S2656N32 : Budget r2530Packed 2530 r2530Den 2656 32 1284 := @join r2530Packed 2530 r2530Den 2656 16 16 676 608 r2530G166 r2530G167
private theorem r2530S2688N20 : Budget r2530Packed 2530 r2530Den 2688 20 18 := @join r2530Packed 2530 r2530Den 2688 16 4 18 0 r2530G168 r2530G169
private theorem r2530S2304N64 : Budget r2530Packed 2530 r2530Den 2304 64 4 := @join r2530Packed 2530 r2530Den 2304 32 32 2 2 r2530S2304N32 r2530S2336N32
private theorem r2530S2368N64 : Budget r2530Packed 2530 r2530Den 2368 64 679 := @join r2530Packed 2530 r2530Den 2368 32 32 369 310 r2530S2368N32 r2530S2400N32
private theorem r2530S2432N64 : Budget r2530Packed 2530 r2530Den 2432 64 417 := @join r2530Packed 2530 r2530Den 2432 32 32 264 153 r2530S2432N32 r2530S2464N32
private theorem r2530S2496N64 : Budget r2530Packed 2530 r2530Den 2496 64 523 := @join r2530Packed 2530 r2530Den 2496 32 32 227 296 r2530S2496N32 r2530S2528N32
private theorem r2530S2560N64 : Budget r2530Packed 2530 r2530Den 2560 64 1374 := @join r2530Packed 2530 r2530Den 2560 32 32 513 861 r2530S2560N32 r2530S2592N32
private theorem r2530S2624N64 : Budget r2530Packed 2530 r2530Den 2624 64 2117 := @join r2530Packed 2530 r2530Den 2624 32 32 833 1284 r2530S2624N32 r2530S2656N32
private theorem r2530S2304N128 : Budget r2530Packed 2530 r2530Den 2304 128 683 := @join r2530Packed 2530 r2530Den 2304 64 64 4 679 r2530S2304N64 r2530S2368N64
private theorem r2530S2432N128 : Budget r2530Packed 2530 r2530Den 2432 128 940 := @join r2530Packed 2530 r2530Den 2432 64 64 417 523 r2530S2432N64 r2530S2496N64
private theorem r2530S2560N128 : Budget r2530Packed 2530 r2530Den 2560 128 3491 := @join r2530Packed 2530 r2530Den 2560 64 64 1374 2117 r2530S2560N64 r2530S2624N64
private theorem r2530S2304N256 : Budget r2530Packed 2530 r2530Den 2304 256 1623 := @join r2530Packed 2530 r2530Den 2304 128 128 683 940 r2530S2304N128 r2530S2432N128
private theorem r2530S2560N148 : Budget r2530Packed 2530 r2530Den 2560 148 3509 := @join r2530Packed 2530 r2530Den 2560 128 20 3491 18 r2530S2560N128 r2530S2688N20
private theorem r2530S2304N404 : Budget r2530Packed 2530 r2530Den 2304 404 5132 := @join r2530Packed 2530 r2530Den 2304 256 148 1623 3509 r2530S2304N256 r2530S2560N148
theorem r2530Part3 : Budget r2530Packed 2530 r2530Den 2304 404 5132 := r2530S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
