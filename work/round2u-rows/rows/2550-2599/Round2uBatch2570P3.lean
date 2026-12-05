import Round2uBatch2570Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2570G144 : Budget r2570Packed 2570 r2570Den 2304 16 1 := by decide +kernel
private theorem r2570G145 : Budget r2570Packed 2570 r2570Den 2320 16 1 := by decide +kernel
private theorem r2570G146 : Budget r2570Packed 2570 r2570Den 2336 16 1 := by decide +kernel
private theorem r2570G147 : Budget r2570Packed 2570 r2570Den 2352 16 1 := by decide +kernel
private theorem r2570G148 : Budget r2570Packed 2570 r2570Den 2368 16 2 := by decide +kernel
private theorem r2570G149 : Budget r2570Packed 2570 r2570Den 2384 16 182 := by decide +kernel
private theorem r2570G150 : Budget r2570Packed 2570 r2570Den 2400 16 196 := by decide +kernel
private theorem r2570G151 : Budget r2570Packed 2570 r2570Den 2416 16 125 := by decide +kernel
private theorem r2570G152 : Budget r2570Packed 2570 r2570Den 2432 16 120 := by decide +kernel
private theorem r2570G153 : Budget r2570Packed 2570 r2570Den 2448 16 80 := by decide +kernel
private theorem r2570G154 : Budget r2570Packed 2570 r2570Den 2464 16 68 := by decide +kernel
private theorem r2570G155 : Budget r2570Packed 2570 r2570Den 2480 16 47 := by decide +kernel
private theorem r2570G156 : Budget r2570Packed 2570 r2570Den 2496 16 77 := by decide +kernel
private theorem r2570G157 : Budget r2570Packed 2570 r2570Den 2512 16 111 := by decide +kernel
private theorem r2570G158 : Budget r2570Packed 2570 r2570Den 2528 16 129 := by decide +kernel
private theorem r2570G159 : Budget r2570Packed 2570 r2570Den 2544 16 200 := by decide +kernel
private theorem r2570G160 : Budget r2570Packed 2570 r2570Den 2560 16 222 := by decide +kernel
private theorem r2570G161 : Budget r2570Packed 2570 r2570Den 2576 16 144 := by decide +kernel
private theorem r2570G162 : Budget r2570Packed 2570 r2570Den 2592 16 323 := by decide +kernel
private theorem r2570G163 : Budget r2570Packed 2570 r2570Den 2608 16 488 := by decide +kernel
private theorem r2570G164 : Budget r2570Packed 2570 r2570Den 2624 16 396 := by decide +kernel
private theorem r2570G165 : Budget r2570Packed 2570 r2570Den 2640 16 676 := by decide +kernel
private theorem r2570G166 : Budget r2570Packed 2570 r2570Den 2656 16 838 := by decide +kernel
private theorem r2570G167 : Budget r2570Packed 2570 r2570Den 2672 16 827 := by decide +kernel
private theorem r2570G168 : Budget r2570Packed 2570 r2570Den 2688 16 22 := by decide +kernel
private theorem r2570G169 : Budget r2570Packed 2570 r2570Den 2704 4 0 := by decide +kernel
private theorem r2570S2304N32 : Budget r2570Packed 2570 r2570Den 2304 32 2 := @join r2570Packed 2570 r2570Den 2304 16 16 1 1 r2570G144 r2570G145
private theorem r2570S2336N32 : Budget r2570Packed 2570 r2570Den 2336 32 2 := @join r2570Packed 2570 r2570Den 2336 16 16 1 1 r2570G146 r2570G147
private theorem r2570S2368N32 : Budget r2570Packed 2570 r2570Den 2368 32 184 := @join r2570Packed 2570 r2570Den 2368 16 16 2 182 r2570G148 r2570G149
private theorem r2570S2400N32 : Budget r2570Packed 2570 r2570Den 2400 32 321 := @join r2570Packed 2570 r2570Den 2400 16 16 196 125 r2570G150 r2570G151
private theorem r2570S2432N32 : Budget r2570Packed 2570 r2570Den 2432 32 200 := @join r2570Packed 2570 r2570Den 2432 16 16 120 80 r2570G152 r2570G153
private theorem r2570S2464N32 : Budget r2570Packed 2570 r2570Den 2464 32 115 := @join r2570Packed 2570 r2570Den 2464 16 16 68 47 r2570G154 r2570G155
private theorem r2570S2496N32 : Budget r2570Packed 2570 r2570Den 2496 32 188 := @join r2570Packed 2570 r2570Den 2496 16 16 77 111 r2570G156 r2570G157
private theorem r2570S2528N32 : Budget r2570Packed 2570 r2570Den 2528 32 329 := @join r2570Packed 2570 r2570Den 2528 16 16 129 200 r2570G158 r2570G159
private theorem r2570S2560N32 : Budget r2570Packed 2570 r2570Den 2560 32 366 := @join r2570Packed 2570 r2570Den 2560 16 16 222 144 r2570G160 r2570G161
private theorem r2570S2592N32 : Budget r2570Packed 2570 r2570Den 2592 32 811 := @join r2570Packed 2570 r2570Den 2592 16 16 323 488 r2570G162 r2570G163
private theorem r2570S2624N32 : Budget r2570Packed 2570 r2570Den 2624 32 1072 := @join r2570Packed 2570 r2570Den 2624 16 16 396 676 r2570G164 r2570G165
private theorem r2570S2656N32 : Budget r2570Packed 2570 r2570Den 2656 32 1665 := @join r2570Packed 2570 r2570Den 2656 16 16 838 827 r2570G166 r2570G167
private theorem r2570S2688N20 : Budget r2570Packed 2570 r2570Den 2688 20 22 := @join r2570Packed 2570 r2570Den 2688 16 4 22 0 r2570G168 r2570G169
private theorem r2570S2304N64 : Budget r2570Packed 2570 r2570Den 2304 64 4 := @join r2570Packed 2570 r2570Den 2304 32 32 2 2 r2570S2304N32 r2570S2336N32
private theorem r2570S2368N64 : Budget r2570Packed 2570 r2570Den 2368 64 505 := @join r2570Packed 2570 r2570Den 2368 32 32 184 321 r2570S2368N32 r2570S2400N32
private theorem r2570S2432N64 : Budget r2570Packed 2570 r2570Den 2432 64 315 := @join r2570Packed 2570 r2570Den 2432 32 32 200 115 r2570S2432N32 r2570S2464N32
private theorem r2570S2496N64 : Budget r2570Packed 2570 r2570Den 2496 64 517 := @join r2570Packed 2570 r2570Den 2496 32 32 188 329 r2570S2496N32 r2570S2528N32
private theorem r2570S2560N64 : Budget r2570Packed 2570 r2570Den 2560 64 1177 := @join r2570Packed 2570 r2570Den 2560 32 32 366 811 r2570S2560N32 r2570S2592N32
private theorem r2570S2624N64 : Budget r2570Packed 2570 r2570Den 2624 64 2737 := @join r2570Packed 2570 r2570Den 2624 32 32 1072 1665 r2570S2624N32 r2570S2656N32
private theorem r2570S2304N128 : Budget r2570Packed 2570 r2570Den 2304 128 509 := @join r2570Packed 2570 r2570Den 2304 64 64 4 505 r2570S2304N64 r2570S2368N64
private theorem r2570S2432N128 : Budget r2570Packed 2570 r2570Den 2432 128 832 := @join r2570Packed 2570 r2570Den 2432 64 64 315 517 r2570S2432N64 r2570S2496N64
private theorem r2570S2560N128 : Budget r2570Packed 2570 r2570Den 2560 128 3914 := @join r2570Packed 2570 r2570Den 2560 64 64 1177 2737 r2570S2560N64 r2570S2624N64
private theorem r2570S2304N256 : Budget r2570Packed 2570 r2570Den 2304 256 1341 := @join r2570Packed 2570 r2570Den 2304 128 128 509 832 r2570S2304N128 r2570S2432N128
private theorem r2570S2560N148 : Budget r2570Packed 2570 r2570Den 2560 148 3936 := @join r2570Packed 2570 r2570Den 2560 128 20 3914 22 r2570S2560N128 r2570S2688N20
private theorem r2570S2304N404 : Budget r2570Packed 2570 r2570Den 2304 404 5277 := @join r2570Packed 2570 r2570Den 2304 256 148 1341 3936 r2570S2304N256 r2570S2560N148
theorem r2570Part3 : Budget r2570Packed 2570 r2570Den 2304 404 5277 := r2570S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
