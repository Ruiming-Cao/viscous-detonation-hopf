import Round2uBatch2614Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2614G144 : Budget r2614Packed 2614 r2614Den 2304 16 1 := by decide +kernel
private theorem r2614G145 : Budget r2614Packed 2614 r2614Den 2320 16 1 := by decide +kernel
private theorem r2614G146 : Budget r2614Packed 2614 r2614Den 2336 16 1 := by decide +kernel
private theorem r2614G147 : Budget r2614Packed 2614 r2614Den 2352 16 1 := by decide +kernel
private theorem r2614G148 : Budget r2614Packed 2614 r2614Den 2368 16 3 := by decide +kernel
private theorem r2614G149 : Budget r2614Packed 2614 r2614Den 2384 16 105 := by decide +kernel
private theorem r2614G150 : Budget r2614Packed 2614 r2614Den 2400 16 110 := by decide +kernel
private theorem r2614G151 : Budget r2614Packed 2614 r2614Den 2416 16 84 := by decide +kernel
private theorem r2614G152 : Budget r2614Packed 2614 r2614Den 2432 16 113 := by decide +kernel
private theorem r2614G153 : Budget r2614Packed 2614 r2614Den 2448 16 61 := by decide +kernel
private theorem r2614G154 : Budget r2614Packed 2614 r2614Den 2464 16 48 := by decide +kernel
private theorem r2614G155 : Budget r2614Packed 2614 r2614Den 2480 16 76 := by decide +kernel
private theorem r2614G156 : Budget r2614Packed 2614 r2614Den 2496 16 78 := by decide +kernel
private theorem r2614G157 : Budget r2614Packed 2614 r2614Den 2512 16 58 := by decide +kernel
private theorem r2614G158 : Budget r2614Packed 2614 r2614Den 2528 16 36 := by decide +kernel
private theorem r2614G159 : Budget r2614Packed 2614 r2614Den 2544 16 132 := by decide +kernel
private theorem r2614G160 : Budget r2614Packed 2614 r2614Den 2560 16 195 := by decide +kernel
private theorem r2614G161 : Budget r2614Packed 2614 r2614Den 2576 16 192 := by decide +kernel
private theorem r2614G162 : Budget r2614Packed 2614 r2614Den 2592 16 142 := by decide +kernel
private theorem r2614G163 : Budget r2614Packed 2614 r2614Den 2608 16 230 := by decide +kernel
private theorem r2614G164 : Budget r2614Packed 2614 r2614Den 2624 16 230 := by decide +kernel
private theorem r2614G165 : Budget r2614Packed 2614 r2614Den 2640 16 344 := by decide +kernel
private theorem r2614G166 : Budget r2614Packed 2614 r2614Den 2656 16 712 := by decide +kernel
private theorem r2614G167 : Budget r2614Packed 2614 r2614Den 2672 16 436 := by decide +kernel
private theorem r2614G168 : Budget r2614Packed 2614 r2614Den 2688 16 14 := by decide +kernel
private theorem r2614G169 : Budget r2614Packed 2614 r2614Den 2704 4 0 := by decide +kernel
private theorem r2614S2304N32 : Budget r2614Packed 2614 r2614Den 2304 32 2 := @join r2614Packed 2614 r2614Den 2304 16 16 1 1 r2614G144 r2614G145
private theorem r2614S2336N32 : Budget r2614Packed 2614 r2614Den 2336 32 2 := @join r2614Packed 2614 r2614Den 2336 16 16 1 1 r2614G146 r2614G147
private theorem r2614S2368N32 : Budget r2614Packed 2614 r2614Den 2368 32 108 := @join r2614Packed 2614 r2614Den 2368 16 16 3 105 r2614G148 r2614G149
private theorem r2614S2400N32 : Budget r2614Packed 2614 r2614Den 2400 32 194 := @join r2614Packed 2614 r2614Den 2400 16 16 110 84 r2614G150 r2614G151
private theorem r2614S2432N32 : Budget r2614Packed 2614 r2614Den 2432 32 174 := @join r2614Packed 2614 r2614Den 2432 16 16 113 61 r2614G152 r2614G153
private theorem r2614S2464N32 : Budget r2614Packed 2614 r2614Den 2464 32 124 := @join r2614Packed 2614 r2614Den 2464 16 16 48 76 r2614G154 r2614G155
private theorem r2614S2496N32 : Budget r2614Packed 2614 r2614Den 2496 32 136 := @join r2614Packed 2614 r2614Den 2496 16 16 78 58 r2614G156 r2614G157
private theorem r2614S2528N32 : Budget r2614Packed 2614 r2614Den 2528 32 168 := @join r2614Packed 2614 r2614Den 2528 16 16 36 132 r2614G158 r2614G159
private theorem r2614S2560N32 : Budget r2614Packed 2614 r2614Den 2560 32 387 := @join r2614Packed 2614 r2614Den 2560 16 16 195 192 r2614G160 r2614G161
private theorem r2614S2592N32 : Budget r2614Packed 2614 r2614Den 2592 32 372 := @join r2614Packed 2614 r2614Den 2592 16 16 142 230 r2614G162 r2614G163
private theorem r2614S2624N32 : Budget r2614Packed 2614 r2614Den 2624 32 574 := @join r2614Packed 2614 r2614Den 2624 16 16 230 344 r2614G164 r2614G165
private theorem r2614S2656N32 : Budget r2614Packed 2614 r2614Den 2656 32 1148 := @join r2614Packed 2614 r2614Den 2656 16 16 712 436 r2614G166 r2614G167
private theorem r2614S2688N20 : Budget r2614Packed 2614 r2614Den 2688 20 14 := @join r2614Packed 2614 r2614Den 2688 16 4 14 0 r2614G168 r2614G169
private theorem r2614S2304N64 : Budget r2614Packed 2614 r2614Den 2304 64 4 := @join r2614Packed 2614 r2614Den 2304 32 32 2 2 r2614S2304N32 r2614S2336N32
private theorem r2614S2368N64 : Budget r2614Packed 2614 r2614Den 2368 64 302 := @join r2614Packed 2614 r2614Den 2368 32 32 108 194 r2614S2368N32 r2614S2400N32
private theorem r2614S2432N64 : Budget r2614Packed 2614 r2614Den 2432 64 298 := @join r2614Packed 2614 r2614Den 2432 32 32 174 124 r2614S2432N32 r2614S2464N32
private theorem r2614S2496N64 : Budget r2614Packed 2614 r2614Den 2496 64 304 := @join r2614Packed 2614 r2614Den 2496 32 32 136 168 r2614S2496N32 r2614S2528N32
private theorem r2614S2560N64 : Budget r2614Packed 2614 r2614Den 2560 64 759 := @join r2614Packed 2614 r2614Den 2560 32 32 387 372 r2614S2560N32 r2614S2592N32
private theorem r2614S2624N64 : Budget r2614Packed 2614 r2614Den 2624 64 1722 := @join r2614Packed 2614 r2614Den 2624 32 32 574 1148 r2614S2624N32 r2614S2656N32
private theorem r2614S2304N128 : Budget r2614Packed 2614 r2614Den 2304 128 306 := @join r2614Packed 2614 r2614Den 2304 64 64 4 302 r2614S2304N64 r2614S2368N64
private theorem r2614S2432N128 : Budget r2614Packed 2614 r2614Den 2432 128 602 := @join r2614Packed 2614 r2614Den 2432 64 64 298 304 r2614S2432N64 r2614S2496N64
private theorem r2614S2560N128 : Budget r2614Packed 2614 r2614Den 2560 128 2481 := @join r2614Packed 2614 r2614Den 2560 64 64 759 1722 r2614S2560N64 r2614S2624N64
private theorem r2614S2304N256 : Budget r2614Packed 2614 r2614Den 2304 256 908 := @join r2614Packed 2614 r2614Den 2304 128 128 306 602 r2614S2304N128 r2614S2432N128
private theorem r2614S2560N148 : Budget r2614Packed 2614 r2614Den 2560 148 2495 := @join r2614Packed 2614 r2614Den 2560 128 20 2481 14 r2614S2560N128 r2614S2688N20
private theorem r2614S2304N404 : Budget r2614Packed 2614 r2614Den 2304 404 3403 := @join r2614Packed 2614 r2614Den 2304 256 148 908 2495 r2614S2304N256 r2614S2560N148
theorem r2614Part3 : Budget r2614Packed 2614 r2614Den 2304 404 3403 := r2614S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
