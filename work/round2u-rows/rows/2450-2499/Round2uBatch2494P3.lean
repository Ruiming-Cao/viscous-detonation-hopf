import Round2uBatch2494Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2494G144 : Budget r2494Packed 2494 r2494Den 2304 16 1 := by decide +kernel
private theorem r2494G145 : Budget r2494Packed 2494 r2494Den 2320 16 1 := by decide +kernel
private theorem r2494G146 : Budget r2494Packed 2494 r2494Den 2336 16 1 := by decide +kernel
private theorem r2494G147 : Budget r2494Packed 2494 r2494Den 2352 16 1 := by decide +kernel
private theorem r2494G148 : Budget r2494Packed 2494 r2494Den 2368 16 3 := by decide +kernel
private theorem r2494G149 : Budget r2494Packed 2494 r2494Den 2384 16 254 := by decide +kernel
private theorem r2494G150 : Budget r2494Packed 2494 r2494Den 2400 16 184 := by decide +kernel
private theorem r2494G151 : Budget r2494Packed 2494 r2494Den 2416 16 127 := by decide +kernel
private theorem r2494G152 : Budget r2494Packed 2494 r2494Den 2432 16 154 := by decide +kernel
private theorem r2494G153 : Budget r2494Packed 2494 r2494Den 2448 16 122 := by decide +kernel
private theorem r2494G154 : Budget r2494Packed 2494 r2494Den 2464 16 85 := by decide +kernel
private theorem r2494G155 : Budget r2494Packed 2494 r2494Den 2480 16 85 := by decide +kernel
private theorem r2494G156 : Budget r2494Packed 2494 r2494Den 2496 16 146 := by decide +kernel
private theorem r2494G157 : Budget r2494Packed 2494 r2494Den 2512 16 156 := by decide +kernel
private theorem r2494G158 : Budget r2494Packed 2494 r2494Den 2528 16 145 := by decide +kernel
private theorem r2494G159 : Budget r2494Packed 2494 r2494Den 2544 16 183 := by decide +kernel
private theorem r2494G160 : Budget r2494Packed 2494 r2494Den 2560 16 260 := by decide +kernel
private theorem r2494G161 : Budget r2494Packed 2494 r2494Den 2576 16 462 := by decide +kernel
private theorem r2494G162 : Budget r2494Packed 2494 r2494Den 2592 16 302 := by decide +kernel
private theorem r2494G163 : Budget r2494Packed 2494 r2494Den 2608 16 525 := by decide +kernel
private theorem r2494G164 : Budget r2494Packed 2494 r2494Den 2624 16 697 := by decide +kernel
private theorem r2494G165 : Budget r2494Packed 2494 r2494Den 2640 16 977 := by decide +kernel
private theorem r2494G166 : Budget r2494Packed 2494 r2494Den 2656 16 986 := by decide +kernel
private theorem r2494G167 : Budget r2494Packed 2494 r2494Den 2672 16 715 := by decide +kernel
private theorem r2494G168 : Budget r2494Packed 2494 r2494Den 2688 16 18 := by decide +kernel
private theorem r2494G169 : Budget r2494Packed 2494 r2494Den 2704 4 0 := by decide +kernel
private theorem r2494S2304N32 : Budget r2494Packed 2494 r2494Den 2304 32 2 := @join r2494Packed 2494 r2494Den 2304 16 16 1 1 r2494G144 r2494G145
private theorem r2494S2336N32 : Budget r2494Packed 2494 r2494Den 2336 32 2 := @join r2494Packed 2494 r2494Den 2336 16 16 1 1 r2494G146 r2494G147
private theorem r2494S2368N32 : Budget r2494Packed 2494 r2494Den 2368 32 257 := @join r2494Packed 2494 r2494Den 2368 16 16 3 254 r2494G148 r2494G149
private theorem r2494S2400N32 : Budget r2494Packed 2494 r2494Den 2400 32 311 := @join r2494Packed 2494 r2494Den 2400 16 16 184 127 r2494G150 r2494G151
private theorem r2494S2432N32 : Budget r2494Packed 2494 r2494Den 2432 32 276 := @join r2494Packed 2494 r2494Den 2432 16 16 154 122 r2494G152 r2494G153
private theorem r2494S2464N32 : Budget r2494Packed 2494 r2494Den 2464 32 170 := @join r2494Packed 2494 r2494Den 2464 16 16 85 85 r2494G154 r2494G155
private theorem r2494S2496N32 : Budget r2494Packed 2494 r2494Den 2496 32 302 := @join r2494Packed 2494 r2494Den 2496 16 16 146 156 r2494G156 r2494G157
private theorem r2494S2528N32 : Budget r2494Packed 2494 r2494Den 2528 32 328 := @join r2494Packed 2494 r2494Den 2528 16 16 145 183 r2494G158 r2494G159
private theorem r2494S2560N32 : Budget r2494Packed 2494 r2494Den 2560 32 722 := @join r2494Packed 2494 r2494Den 2560 16 16 260 462 r2494G160 r2494G161
private theorem r2494S2592N32 : Budget r2494Packed 2494 r2494Den 2592 32 827 := @join r2494Packed 2494 r2494Den 2592 16 16 302 525 r2494G162 r2494G163
private theorem r2494S2624N32 : Budget r2494Packed 2494 r2494Den 2624 32 1674 := @join r2494Packed 2494 r2494Den 2624 16 16 697 977 r2494G164 r2494G165
private theorem r2494S2656N32 : Budget r2494Packed 2494 r2494Den 2656 32 1701 := @join r2494Packed 2494 r2494Den 2656 16 16 986 715 r2494G166 r2494G167
private theorem r2494S2688N20 : Budget r2494Packed 2494 r2494Den 2688 20 18 := @join r2494Packed 2494 r2494Den 2688 16 4 18 0 r2494G168 r2494G169
private theorem r2494S2304N64 : Budget r2494Packed 2494 r2494Den 2304 64 4 := @join r2494Packed 2494 r2494Den 2304 32 32 2 2 r2494S2304N32 r2494S2336N32
private theorem r2494S2368N64 : Budget r2494Packed 2494 r2494Den 2368 64 568 := @join r2494Packed 2494 r2494Den 2368 32 32 257 311 r2494S2368N32 r2494S2400N32
private theorem r2494S2432N64 : Budget r2494Packed 2494 r2494Den 2432 64 446 := @join r2494Packed 2494 r2494Den 2432 32 32 276 170 r2494S2432N32 r2494S2464N32
private theorem r2494S2496N64 : Budget r2494Packed 2494 r2494Den 2496 64 630 := @join r2494Packed 2494 r2494Den 2496 32 32 302 328 r2494S2496N32 r2494S2528N32
private theorem r2494S2560N64 : Budget r2494Packed 2494 r2494Den 2560 64 1549 := @join r2494Packed 2494 r2494Den 2560 32 32 722 827 r2494S2560N32 r2494S2592N32
private theorem r2494S2624N64 : Budget r2494Packed 2494 r2494Den 2624 64 3375 := @join r2494Packed 2494 r2494Den 2624 32 32 1674 1701 r2494S2624N32 r2494S2656N32
private theorem r2494S2304N128 : Budget r2494Packed 2494 r2494Den 2304 128 572 := @join r2494Packed 2494 r2494Den 2304 64 64 4 568 r2494S2304N64 r2494S2368N64
private theorem r2494S2432N128 : Budget r2494Packed 2494 r2494Den 2432 128 1076 := @join r2494Packed 2494 r2494Den 2432 64 64 446 630 r2494S2432N64 r2494S2496N64
private theorem r2494S2560N128 : Budget r2494Packed 2494 r2494Den 2560 128 4924 := @join r2494Packed 2494 r2494Den 2560 64 64 1549 3375 r2494S2560N64 r2494S2624N64
private theorem r2494S2304N256 : Budget r2494Packed 2494 r2494Den 2304 256 1648 := @join r2494Packed 2494 r2494Den 2304 128 128 572 1076 r2494S2304N128 r2494S2432N128
private theorem r2494S2560N148 : Budget r2494Packed 2494 r2494Den 2560 148 4942 := @join r2494Packed 2494 r2494Den 2560 128 20 4924 18 r2494S2560N128 r2494S2688N20
private theorem r2494S2304N404 : Budget r2494Packed 2494 r2494Den 2304 404 6590 := @join r2494Packed 2494 r2494Den 2304 256 148 1648 4942 r2494S2304N256 r2494S2560N148
theorem r2494Part3 : Budget r2494Packed 2494 r2494Den 2304 404 6590 := r2494S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
