import Round2uBatch2481Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2481G144 : Budget r2481Packed 2481 r2481Den 2304 16 1 := by decide +kernel
private theorem r2481G145 : Budget r2481Packed 2481 r2481Den 2320 16 1 := by decide +kernel
private theorem r2481G146 : Budget r2481Packed 2481 r2481Den 2336 16 1 := by decide +kernel
private theorem r2481G147 : Budget r2481Packed 2481 r2481Den 2352 16 1 := by decide +kernel
private theorem r2481G148 : Budget r2481Packed 2481 r2481Den 2368 16 4 := by decide +kernel
private theorem r2481G149 : Budget r2481Packed 2481 r2481Den 2384 16 187 := by decide +kernel
private theorem r2481G150 : Budget r2481Packed 2481 r2481Den 2400 16 134 := by decide +kernel
private theorem r2481G151 : Budget r2481Packed 2481 r2481Den 2416 16 97 := by decide +kernel
private theorem r2481G152 : Budget r2481Packed 2481 r2481Den 2432 16 60 := by decide +kernel
private theorem r2481G153 : Budget r2481Packed 2481 r2481Den 2448 16 38 := by decide +kernel
private theorem r2481G154 : Budget r2481Packed 2481 r2481Den 2464 16 58 := by decide +kernel
private theorem r2481G155 : Budget r2481Packed 2481 r2481Den 2480 16 54 := by decide +kernel
private theorem r2481G156 : Budget r2481Packed 2481 r2481Den 2496 16 64 := by decide +kernel
private theorem r2481G157 : Budget r2481Packed 2481 r2481Den 2512 16 47 := by decide +kernel
private theorem r2481G158 : Budget r2481Packed 2481 r2481Den 2528 16 56 := by decide +kernel
private theorem r2481G159 : Budget r2481Packed 2481 r2481Den 2544 16 130 := by decide +kernel
private theorem r2481G160 : Budget r2481Packed 2481 r2481Den 2560 16 147 := by decide +kernel
private theorem r2481G161 : Budget r2481Packed 2481 r2481Den 2576 16 160 := by decide +kernel
private theorem r2481G162 : Budget r2481Packed 2481 r2481Den 2592 16 149 := by decide +kernel
private theorem r2481G163 : Budget r2481Packed 2481 r2481Den 2608 16 242 := by decide +kernel
private theorem r2481G164 : Budget r2481Packed 2481 r2481Den 2624 16 396 := by decide +kernel
private theorem r2481G165 : Budget r2481Packed 2481 r2481Den 2640 16 494 := by decide +kernel
private theorem r2481G166 : Budget r2481Packed 2481 r2481Den 2656 16 638 := by decide +kernel
private theorem r2481G167 : Budget r2481Packed 2481 r2481Den 2672 16 589 := by decide +kernel
private theorem r2481G168 : Budget r2481Packed 2481 r2481Den 2688 16 17 := by decide +kernel
private theorem r2481G169 : Budget r2481Packed 2481 r2481Den 2704 4 0 := by decide +kernel
private theorem r2481S2304N32 : Budget r2481Packed 2481 r2481Den 2304 32 2 := @join r2481Packed 2481 r2481Den 2304 16 16 1 1 r2481G144 r2481G145
private theorem r2481S2336N32 : Budget r2481Packed 2481 r2481Den 2336 32 2 := @join r2481Packed 2481 r2481Den 2336 16 16 1 1 r2481G146 r2481G147
private theorem r2481S2368N32 : Budget r2481Packed 2481 r2481Den 2368 32 191 := @join r2481Packed 2481 r2481Den 2368 16 16 4 187 r2481G148 r2481G149
private theorem r2481S2400N32 : Budget r2481Packed 2481 r2481Den 2400 32 231 := @join r2481Packed 2481 r2481Den 2400 16 16 134 97 r2481G150 r2481G151
private theorem r2481S2432N32 : Budget r2481Packed 2481 r2481Den 2432 32 98 := @join r2481Packed 2481 r2481Den 2432 16 16 60 38 r2481G152 r2481G153
private theorem r2481S2464N32 : Budget r2481Packed 2481 r2481Den 2464 32 112 := @join r2481Packed 2481 r2481Den 2464 16 16 58 54 r2481G154 r2481G155
private theorem r2481S2496N32 : Budget r2481Packed 2481 r2481Den 2496 32 111 := @join r2481Packed 2481 r2481Den 2496 16 16 64 47 r2481G156 r2481G157
private theorem r2481S2528N32 : Budget r2481Packed 2481 r2481Den 2528 32 186 := @join r2481Packed 2481 r2481Den 2528 16 16 56 130 r2481G158 r2481G159
private theorem r2481S2560N32 : Budget r2481Packed 2481 r2481Den 2560 32 307 := @join r2481Packed 2481 r2481Den 2560 16 16 147 160 r2481G160 r2481G161
private theorem r2481S2592N32 : Budget r2481Packed 2481 r2481Den 2592 32 391 := @join r2481Packed 2481 r2481Den 2592 16 16 149 242 r2481G162 r2481G163
private theorem r2481S2624N32 : Budget r2481Packed 2481 r2481Den 2624 32 890 := @join r2481Packed 2481 r2481Den 2624 16 16 396 494 r2481G164 r2481G165
private theorem r2481S2656N32 : Budget r2481Packed 2481 r2481Den 2656 32 1227 := @join r2481Packed 2481 r2481Den 2656 16 16 638 589 r2481G166 r2481G167
private theorem r2481S2688N20 : Budget r2481Packed 2481 r2481Den 2688 20 17 := @join r2481Packed 2481 r2481Den 2688 16 4 17 0 r2481G168 r2481G169
private theorem r2481S2304N64 : Budget r2481Packed 2481 r2481Den 2304 64 4 := @join r2481Packed 2481 r2481Den 2304 32 32 2 2 r2481S2304N32 r2481S2336N32
private theorem r2481S2368N64 : Budget r2481Packed 2481 r2481Den 2368 64 422 := @join r2481Packed 2481 r2481Den 2368 32 32 191 231 r2481S2368N32 r2481S2400N32
private theorem r2481S2432N64 : Budget r2481Packed 2481 r2481Den 2432 64 210 := @join r2481Packed 2481 r2481Den 2432 32 32 98 112 r2481S2432N32 r2481S2464N32
private theorem r2481S2496N64 : Budget r2481Packed 2481 r2481Den 2496 64 297 := @join r2481Packed 2481 r2481Den 2496 32 32 111 186 r2481S2496N32 r2481S2528N32
private theorem r2481S2560N64 : Budget r2481Packed 2481 r2481Den 2560 64 698 := @join r2481Packed 2481 r2481Den 2560 32 32 307 391 r2481S2560N32 r2481S2592N32
private theorem r2481S2624N64 : Budget r2481Packed 2481 r2481Den 2624 64 2117 := @join r2481Packed 2481 r2481Den 2624 32 32 890 1227 r2481S2624N32 r2481S2656N32
private theorem r2481S2304N128 : Budget r2481Packed 2481 r2481Den 2304 128 426 := @join r2481Packed 2481 r2481Den 2304 64 64 4 422 r2481S2304N64 r2481S2368N64
private theorem r2481S2432N128 : Budget r2481Packed 2481 r2481Den 2432 128 507 := @join r2481Packed 2481 r2481Den 2432 64 64 210 297 r2481S2432N64 r2481S2496N64
private theorem r2481S2560N128 : Budget r2481Packed 2481 r2481Den 2560 128 2815 := @join r2481Packed 2481 r2481Den 2560 64 64 698 2117 r2481S2560N64 r2481S2624N64
private theorem r2481S2304N256 : Budget r2481Packed 2481 r2481Den 2304 256 933 := @join r2481Packed 2481 r2481Den 2304 128 128 426 507 r2481S2304N128 r2481S2432N128
private theorem r2481S2560N148 : Budget r2481Packed 2481 r2481Den 2560 148 2832 := @join r2481Packed 2481 r2481Den 2560 128 20 2815 17 r2481S2560N128 r2481S2688N20
private theorem r2481S2304N404 : Budget r2481Packed 2481 r2481Den 2304 404 3765 := @join r2481Packed 2481 r2481Den 2304 256 148 933 2832 r2481S2304N256 r2481S2560N148
theorem r2481Part3 : Budget r2481Packed 2481 r2481Den 2304 404 3765 := r2481S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
