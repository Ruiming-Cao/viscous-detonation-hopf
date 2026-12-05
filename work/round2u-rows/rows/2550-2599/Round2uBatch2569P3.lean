import Round2uBatch2569Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2569G144 : Budget r2569Packed 2569 r2569Den 2304 16 1 := by decide +kernel
private theorem r2569G145 : Budget r2569Packed 2569 r2569Den 2320 16 1 := by decide +kernel
private theorem r2569G146 : Budget r2569Packed 2569 r2569Den 2336 16 1 := by decide +kernel
private theorem r2569G147 : Budget r2569Packed 2569 r2569Den 2352 16 1 := by decide +kernel
private theorem r2569G148 : Budget r2569Packed 2569 r2569Den 2368 16 2 := by decide +kernel
private theorem r2569G149 : Budget r2569Packed 2569 r2569Den 2384 16 123 := by decide +kernel
private theorem r2569G150 : Budget r2569Packed 2569 r2569Den 2400 16 77 := by decide +kernel
private theorem r2569G151 : Budget r2569Packed 2569 r2569Den 2416 16 61 := by decide +kernel
private theorem r2569G152 : Budget r2569Packed 2569 r2569Den 2432 16 61 := by decide +kernel
private theorem r2569G153 : Budget r2569Packed 2569 r2569Den 2448 16 31 := by decide +kernel
private theorem r2569G154 : Budget r2569Packed 2569 r2569Den 2464 16 45 := by decide +kernel
private theorem r2569G155 : Budget r2569Packed 2569 r2569Den 2480 16 31 := by decide +kernel
private theorem r2569G156 : Budget r2569Packed 2569 r2569Den 2496 16 70 := by decide +kernel
private theorem r2569G157 : Budget r2569Packed 2569 r2569Den 2512 16 27 := by decide +kernel
private theorem r2569G158 : Budget r2569Packed 2569 r2569Den 2528 16 98 := by decide +kernel
private theorem r2569G159 : Budget r2569Packed 2569 r2569Den 2544 16 118 := by decide +kernel
private theorem r2569G160 : Budget r2569Packed 2569 r2569Den 2560 16 126 := by decide +kernel
private theorem r2569G161 : Budget r2569Packed 2569 r2569Den 2576 16 132 := by decide +kernel
private theorem r2569G162 : Budget r2569Packed 2569 r2569Den 2592 16 232 := by decide +kernel
private theorem r2569G163 : Budget r2569Packed 2569 r2569Den 2608 16 226 := by decide +kernel
private theorem r2569G164 : Budget r2569Packed 2569 r2569Den 2624 16 136 := by decide +kernel
private theorem r2569G165 : Budget r2569Packed 2569 r2569Den 2640 16 373 := by decide +kernel
private theorem r2569G166 : Budget r2569Packed 2569 r2569Den 2656 16 416 := by decide +kernel
private theorem r2569G167 : Budget r2569Packed 2569 r2569Den 2672 16 283 := by decide +kernel
private theorem r2569G168 : Budget r2569Packed 2569 r2569Den 2688 16 8 := by decide +kernel
private theorem r2569G169 : Budget r2569Packed 2569 r2569Den 2704 4 0 := by decide +kernel
private theorem r2569S2304N32 : Budget r2569Packed 2569 r2569Den 2304 32 2 := @join r2569Packed 2569 r2569Den 2304 16 16 1 1 r2569G144 r2569G145
private theorem r2569S2336N32 : Budget r2569Packed 2569 r2569Den 2336 32 2 := @join r2569Packed 2569 r2569Den 2336 16 16 1 1 r2569G146 r2569G147
private theorem r2569S2368N32 : Budget r2569Packed 2569 r2569Den 2368 32 125 := @join r2569Packed 2569 r2569Den 2368 16 16 2 123 r2569G148 r2569G149
private theorem r2569S2400N32 : Budget r2569Packed 2569 r2569Den 2400 32 138 := @join r2569Packed 2569 r2569Den 2400 16 16 77 61 r2569G150 r2569G151
private theorem r2569S2432N32 : Budget r2569Packed 2569 r2569Den 2432 32 92 := @join r2569Packed 2569 r2569Den 2432 16 16 61 31 r2569G152 r2569G153
private theorem r2569S2464N32 : Budget r2569Packed 2569 r2569Den 2464 32 76 := @join r2569Packed 2569 r2569Den 2464 16 16 45 31 r2569G154 r2569G155
private theorem r2569S2496N32 : Budget r2569Packed 2569 r2569Den 2496 32 97 := @join r2569Packed 2569 r2569Den 2496 16 16 70 27 r2569G156 r2569G157
private theorem r2569S2528N32 : Budget r2569Packed 2569 r2569Den 2528 32 216 := @join r2569Packed 2569 r2569Den 2528 16 16 98 118 r2569G158 r2569G159
private theorem r2569S2560N32 : Budget r2569Packed 2569 r2569Den 2560 32 258 := @join r2569Packed 2569 r2569Den 2560 16 16 126 132 r2569G160 r2569G161
private theorem r2569S2592N32 : Budget r2569Packed 2569 r2569Den 2592 32 458 := @join r2569Packed 2569 r2569Den 2592 16 16 232 226 r2569G162 r2569G163
private theorem r2569S2624N32 : Budget r2569Packed 2569 r2569Den 2624 32 509 := @join r2569Packed 2569 r2569Den 2624 16 16 136 373 r2569G164 r2569G165
private theorem r2569S2656N32 : Budget r2569Packed 2569 r2569Den 2656 32 699 := @join r2569Packed 2569 r2569Den 2656 16 16 416 283 r2569G166 r2569G167
private theorem r2569S2688N20 : Budget r2569Packed 2569 r2569Den 2688 20 8 := @join r2569Packed 2569 r2569Den 2688 16 4 8 0 r2569G168 r2569G169
private theorem r2569S2304N64 : Budget r2569Packed 2569 r2569Den 2304 64 4 := @join r2569Packed 2569 r2569Den 2304 32 32 2 2 r2569S2304N32 r2569S2336N32
private theorem r2569S2368N64 : Budget r2569Packed 2569 r2569Den 2368 64 263 := @join r2569Packed 2569 r2569Den 2368 32 32 125 138 r2569S2368N32 r2569S2400N32
private theorem r2569S2432N64 : Budget r2569Packed 2569 r2569Den 2432 64 168 := @join r2569Packed 2569 r2569Den 2432 32 32 92 76 r2569S2432N32 r2569S2464N32
private theorem r2569S2496N64 : Budget r2569Packed 2569 r2569Den 2496 64 313 := @join r2569Packed 2569 r2569Den 2496 32 32 97 216 r2569S2496N32 r2569S2528N32
private theorem r2569S2560N64 : Budget r2569Packed 2569 r2569Den 2560 64 716 := @join r2569Packed 2569 r2569Den 2560 32 32 258 458 r2569S2560N32 r2569S2592N32
private theorem r2569S2624N64 : Budget r2569Packed 2569 r2569Den 2624 64 1208 := @join r2569Packed 2569 r2569Den 2624 32 32 509 699 r2569S2624N32 r2569S2656N32
private theorem r2569S2304N128 : Budget r2569Packed 2569 r2569Den 2304 128 267 := @join r2569Packed 2569 r2569Den 2304 64 64 4 263 r2569S2304N64 r2569S2368N64
private theorem r2569S2432N128 : Budget r2569Packed 2569 r2569Den 2432 128 481 := @join r2569Packed 2569 r2569Den 2432 64 64 168 313 r2569S2432N64 r2569S2496N64
private theorem r2569S2560N128 : Budget r2569Packed 2569 r2569Den 2560 128 1924 := @join r2569Packed 2569 r2569Den 2560 64 64 716 1208 r2569S2560N64 r2569S2624N64
private theorem r2569S2304N256 : Budget r2569Packed 2569 r2569Den 2304 256 748 := @join r2569Packed 2569 r2569Den 2304 128 128 267 481 r2569S2304N128 r2569S2432N128
private theorem r2569S2560N148 : Budget r2569Packed 2569 r2569Den 2560 148 1932 := @join r2569Packed 2569 r2569Den 2560 128 20 1924 8 r2569S2560N128 r2569S2688N20
private theorem r2569S2304N404 : Budget r2569Packed 2569 r2569Den 2304 404 2680 := @join r2569Packed 2569 r2569Den 2304 256 148 748 1932 r2569S2304N256 r2569S2560N148
theorem r2569Part3 : Budget r2569Packed 2569 r2569Den 2304 404 2680 := r2569S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
