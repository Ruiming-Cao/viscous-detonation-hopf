import Round2uBatch2438Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2438G144 : Budget r2438Packed 2438 r2438Den 2304 16 1 := by decide +kernel
private theorem r2438G145 : Budget r2438Packed 2438 r2438Den 2320 16 1 := by decide +kernel
private theorem r2438G146 : Budget r2438Packed 2438 r2438Den 2336 16 1 := by decide +kernel
private theorem r2438G147 : Budget r2438Packed 2438 r2438Den 2352 16 1 := by decide +kernel
private theorem r2438G148 : Budget r2438Packed 2438 r2438Den 2368 16 2 := by decide +kernel
private theorem r2438G149 : Budget r2438Packed 2438 r2438Den 2384 16 56 := by decide +kernel
private theorem r2438G150 : Budget r2438Packed 2438 r2438Den 2400 16 133 := by decide +kernel
private theorem r2438G151 : Budget r2438Packed 2438 r2438Den 2416 16 109 := by decide +kernel
private theorem r2438G152 : Budget r2438Packed 2438 r2438Den 2432 16 42 := by decide +kernel
private theorem r2438G153 : Budget r2438Packed 2438 r2438Den 2448 16 55 := by decide +kernel
private theorem r2438G154 : Budget r2438Packed 2438 r2438Den 2464 16 42 := by decide +kernel
private theorem r2438G155 : Budget r2438Packed 2438 r2438Den 2480 16 45 := by decide +kernel
private theorem r2438G156 : Budget r2438Packed 2438 r2438Den 2496 16 42 := by decide +kernel
private theorem r2438G157 : Budget r2438Packed 2438 r2438Den 2512 16 73 := by decide +kernel
private theorem r2438G158 : Budget r2438Packed 2438 r2438Den 2528 16 106 := by decide +kernel
private theorem r2438G159 : Budget r2438Packed 2438 r2438Den 2544 16 125 := by decide +kernel
private theorem r2438G160 : Budget r2438Packed 2438 r2438Den 2560 16 134 := by decide +kernel
private theorem r2438G161 : Budget r2438Packed 2438 r2438Den 2576 16 113 := by decide +kernel
private theorem r2438G162 : Budget r2438Packed 2438 r2438Den 2592 16 252 := by decide +kernel
private theorem r2438G163 : Budget r2438Packed 2438 r2438Den 2608 16 428 := by decide +kernel
private theorem r2438G164 : Budget r2438Packed 2438 r2438Den 2624 16 299 := by decide +kernel
private theorem r2438G165 : Budget r2438Packed 2438 r2438Den 2640 16 343 := by decide +kernel
private theorem r2438G166 : Budget r2438Packed 2438 r2438Den 2656 16 663 := by decide +kernel
private theorem r2438G167 : Budget r2438Packed 2438 r2438Den 2672 16 409 := by decide +kernel
private theorem r2438G168 : Budget r2438Packed 2438 r2438Den 2688 16 16 := by decide +kernel
private theorem r2438G169 : Budget r2438Packed 2438 r2438Den 2704 4 0 := by decide +kernel
private theorem r2438S2304N32 : Budget r2438Packed 2438 r2438Den 2304 32 2 := @join r2438Packed 2438 r2438Den 2304 16 16 1 1 r2438G144 r2438G145
private theorem r2438S2336N32 : Budget r2438Packed 2438 r2438Den 2336 32 2 := @join r2438Packed 2438 r2438Den 2336 16 16 1 1 r2438G146 r2438G147
private theorem r2438S2368N32 : Budget r2438Packed 2438 r2438Den 2368 32 58 := @join r2438Packed 2438 r2438Den 2368 16 16 2 56 r2438G148 r2438G149
private theorem r2438S2400N32 : Budget r2438Packed 2438 r2438Den 2400 32 242 := @join r2438Packed 2438 r2438Den 2400 16 16 133 109 r2438G150 r2438G151
private theorem r2438S2432N32 : Budget r2438Packed 2438 r2438Den 2432 32 97 := @join r2438Packed 2438 r2438Den 2432 16 16 42 55 r2438G152 r2438G153
private theorem r2438S2464N32 : Budget r2438Packed 2438 r2438Den 2464 32 87 := @join r2438Packed 2438 r2438Den 2464 16 16 42 45 r2438G154 r2438G155
private theorem r2438S2496N32 : Budget r2438Packed 2438 r2438Den 2496 32 115 := @join r2438Packed 2438 r2438Den 2496 16 16 42 73 r2438G156 r2438G157
private theorem r2438S2528N32 : Budget r2438Packed 2438 r2438Den 2528 32 231 := @join r2438Packed 2438 r2438Den 2528 16 16 106 125 r2438G158 r2438G159
private theorem r2438S2560N32 : Budget r2438Packed 2438 r2438Den 2560 32 247 := @join r2438Packed 2438 r2438Den 2560 16 16 134 113 r2438G160 r2438G161
private theorem r2438S2592N32 : Budget r2438Packed 2438 r2438Den 2592 32 680 := @join r2438Packed 2438 r2438Den 2592 16 16 252 428 r2438G162 r2438G163
private theorem r2438S2624N32 : Budget r2438Packed 2438 r2438Den 2624 32 642 := @join r2438Packed 2438 r2438Den 2624 16 16 299 343 r2438G164 r2438G165
private theorem r2438S2656N32 : Budget r2438Packed 2438 r2438Den 2656 32 1072 := @join r2438Packed 2438 r2438Den 2656 16 16 663 409 r2438G166 r2438G167
private theorem r2438S2688N20 : Budget r2438Packed 2438 r2438Den 2688 20 16 := @join r2438Packed 2438 r2438Den 2688 16 4 16 0 r2438G168 r2438G169
private theorem r2438S2304N64 : Budget r2438Packed 2438 r2438Den 2304 64 4 := @join r2438Packed 2438 r2438Den 2304 32 32 2 2 r2438S2304N32 r2438S2336N32
private theorem r2438S2368N64 : Budget r2438Packed 2438 r2438Den 2368 64 300 := @join r2438Packed 2438 r2438Den 2368 32 32 58 242 r2438S2368N32 r2438S2400N32
private theorem r2438S2432N64 : Budget r2438Packed 2438 r2438Den 2432 64 184 := @join r2438Packed 2438 r2438Den 2432 32 32 97 87 r2438S2432N32 r2438S2464N32
private theorem r2438S2496N64 : Budget r2438Packed 2438 r2438Den 2496 64 346 := @join r2438Packed 2438 r2438Den 2496 32 32 115 231 r2438S2496N32 r2438S2528N32
private theorem r2438S2560N64 : Budget r2438Packed 2438 r2438Den 2560 64 927 := @join r2438Packed 2438 r2438Den 2560 32 32 247 680 r2438S2560N32 r2438S2592N32
private theorem r2438S2624N64 : Budget r2438Packed 2438 r2438Den 2624 64 1714 := @join r2438Packed 2438 r2438Den 2624 32 32 642 1072 r2438S2624N32 r2438S2656N32
private theorem r2438S2304N128 : Budget r2438Packed 2438 r2438Den 2304 128 304 := @join r2438Packed 2438 r2438Den 2304 64 64 4 300 r2438S2304N64 r2438S2368N64
private theorem r2438S2432N128 : Budget r2438Packed 2438 r2438Den 2432 128 530 := @join r2438Packed 2438 r2438Den 2432 64 64 184 346 r2438S2432N64 r2438S2496N64
private theorem r2438S2560N128 : Budget r2438Packed 2438 r2438Den 2560 128 2641 := @join r2438Packed 2438 r2438Den 2560 64 64 927 1714 r2438S2560N64 r2438S2624N64
private theorem r2438S2304N256 : Budget r2438Packed 2438 r2438Den 2304 256 834 := @join r2438Packed 2438 r2438Den 2304 128 128 304 530 r2438S2304N128 r2438S2432N128
private theorem r2438S2560N148 : Budget r2438Packed 2438 r2438Den 2560 148 2657 := @join r2438Packed 2438 r2438Den 2560 128 20 2641 16 r2438S2560N128 r2438S2688N20
private theorem r2438S2304N404 : Budget r2438Packed 2438 r2438Den 2304 404 3491 := @join r2438Packed 2438 r2438Den 2304 256 148 834 2657 r2438S2304N256 r2438S2560N148
theorem r2438Part3 : Budget r2438Packed 2438 r2438Den 2304 404 3491 := r2438S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
