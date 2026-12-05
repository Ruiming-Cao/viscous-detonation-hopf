import Round2uBatch2686Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2686G144 : Budget r2686Packed 2686 r2686Den 2304 16 1 := by decide +kernel
private theorem r2686G145 : Budget r2686Packed 2686 r2686Den 2320 16 1 := by decide +kernel
private theorem r2686G146 : Budget r2686Packed 2686 r2686Den 2336 16 1 := by decide +kernel
private theorem r2686G147 : Budget r2686Packed 2686 r2686Den 2352 16 1 := by decide +kernel
private theorem r2686G148 : Budget r2686Packed 2686 r2686Den 2368 16 1 := by decide +kernel
private theorem r2686G149 : Budget r2686Packed 2686 r2686Den 2384 16 71 := by decide +kernel
private theorem r2686G150 : Budget r2686Packed 2686 r2686Den 2400 16 86 := by decide +kernel
private theorem r2686G151 : Budget r2686Packed 2686 r2686Den 2416 16 66 := by decide +kernel
private theorem r2686G152 : Budget r2686Packed 2686 r2686Den 2432 16 43 := by decide +kernel
private theorem r2686G153 : Budget r2686Packed 2686 r2686Den 2448 16 53 := by decide +kernel
private theorem r2686G154 : Budget r2686Packed 2686 r2686Den 2464 16 25 := by decide +kernel
private theorem r2686G155 : Budget r2686Packed 2686 r2686Den 2480 16 28 := by decide +kernel
private theorem r2686G156 : Budget r2686Packed 2686 r2686Den 2496 16 27 := by decide +kernel
private theorem r2686G157 : Budget r2686Packed 2686 r2686Den 2512 16 37 := by decide +kernel
private theorem r2686G158 : Budget r2686Packed 2686 r2686Den 2528 16 49 := by decide +kernel
private theorem r2686G159 : Budget r2686Packed 2686 r2686Den 2544 16 62 := by decide +kernel
private theorem r2686G160 : Budget r2686Packed 2686 r2686Den 2560 16 110 := by decide +kernel
private theorem r2686G161 : Budget r2686Packed 2686 r2686Den 2576 16 104 := by decide +kernel
private theorem r2686G162 : Budget r2686Packed 2686 r2686Den 2592 16 125 := by decide +kernel
private theorem r2686G163 : Budget r2686Packed 2686 r2686Den 2608 16 158 := by decide +kernel
private theorem r2686G164 : Budget r2686Packed 2686 r2686Den 2624 16 198 := by decide +kernel
private theorem r2686G165 : Budget r2686Packed 2686 r2686Den 2640 16 406 := by decide +kernel
private theorem r2686G166 : Budget r2686Packed 2686 r2686Den 2656 16 295 := by decide +kernel
private theorem r2686G167 : Budget r2686Packed 2686 r2686Den 2672 16 186 := by decide +kernel
private theorem r2686G168 : Budget r2686Packed 2686 r2686Den 2688 16 8 := by decide +kernel
private theorem r2686G169 : Budget r2686Packed 2686 r2686Den 2704 4 0 := by decide +kernel
private theorem r2686S2304N32 : Budget r2686Packed 2686 r2686Den 2304 32 2 := @join r2686Packed 2686 r2686Den 2304 16 16 1 1 r2686G144 r2686G145
private theorem r2686S2336N32 : Budget r2686Packed 2686 r2686Den 2336 32 2 := @join r2686Packed 2686 r2686Den 2336 16 16 1 1 r2686G146 r2686G147
private theorem r2686S2368N32 : Budget r2686Packed 2686 r2686Den 2368 32 72 := @join r2686Packed 2686 r2686Den 2368 16 16 1 71 r2686G148 r2686G149
private theorem r2686S2400N32 : Budget r2686Packed 2686 r2686Den 2400 32 152 := @join r2686Packed 2686 r2686Den 2400 16 16 86 66 r2686G150 r2686G151
private theorem r2686S2432N32 : Budget r2686Packed 2686 r2686Den 2432 32 96 := @join r2686Packed 2686 r2686Den 2432 16 16 43 53 r2686G152 r2686G153
private theorem r2686S2464N32 : Budget r2686Packed 2686 r2686Den 2464 32 53 := @join r2686Packed 2686 r2686Den 2464 16 16 25 28 r2686G154 r2686G155
private theorem r2686S2496N32 : Budget r2686Packed 2686 r2686Den 2496 32 64 := @join r2686Packed 2686 r2686Den 2496 16 16 27 37 r2686G156 r2686G157
private theorem r2686S2528N32 : Budget r2686Packed 2686 r2686Den 2528 32 111 := @join r2686Packed 2686 r2686Den 2528 16 16 49 62 r2686G158 r2686G159
private theorem r2686S2560N32 : Budget r2686Packed 2686 r2686Den 2560 32 214 := @join r2686Packed 2686 r2686Den 2560 16 16 110 104 r2686G160 r2686G161
private theorem r2686S2592N32 : Budget r2686Packed 2686 r2686Den 2592 32 283 := @join r2686Packed 2686 r2686Den 2592 16 16 125 158 r2686G162 r2686G163
private theorem r2686S2624N32 : Budget r2686Packed 2686 r2686Den 2624 32 604 := @join r2686Packed 2686 r2686Den 2624 16 16 198 406 r2686G164 r2686G165
private theorem r2686S2656N32 : Budget r2686Packed 2686 r2686Den 2656 32 481 := @join r2686Packed 2686 r2686Den 2656 16 16 295 186 r2686G166 r2686G167
private theorem r2686S2688N20 : Budget r2686Packed 2686 r2686Den 2688 20 8 := @join r2686Packed 2686 r2686Den 2688 16 4 8 0 r2686G168 r2686G169
private theorem r2686S2304N64 : Budget r2686Packed 2686 r2686Den 2304 64 4 := @join r2686Packed 2686 r2686Den 2304 32 32 2 2 r2686S2304N32 r2686S2336N32
private theorem r2686S2368N64 : Budget r2686Packed 2686 r2686Den 2368 64 224 := @join r2686Packed 2686 r2686Den 2368 32 32 72 152 r2686S2368N32 r2686S2400N32
private theorem r2686S2432N64 : Budget r2686Packed 2686 r2686Den 2432 64 149 := @join r2686Packed 2686 r2686Den 2432 32 32 96 53 r2686S2432N32 r2686S2464N32
private theorem r2686S2496N64 : Budget r2686Packed 2686 r2686Den 2496 64 175 := @join r2686Packed 2686 r2686Den 2496 32 32 64 111 r2686S2496N32 r2686S2528N32
private theorem r2686S2560N64 : Budget r2686Packed 2686 r2686Den 2560 64 497 := @join r2686Packed 2686 r2686Den 2560 32 32 214 283 r2686S2560N32 r2686S2592N32
private theorem r2686S2624N64 : Budget r2686Packed 2686 r2686Den 2624 64 1085 := @join r2686Packed 2686 r2686Den 2624 32 32 604 481 r2686S2624N32 r2686S2656N32
private theorem r2686S2304N128 : Budget r2686Packed 2686 r2686Den 2304 128 228 := @join r2686Packed 2686 r2686Den 2304 64 64 4 224 r2686S2304N64 r2686S2368N64
private theorem r2686S2432N128 : Budget r2686Packed 2686 r2686Den 2432 128 324 := @join r2686Packed 2686 r2686Den 2432 64 64 149 175 r2686S2432N64 r2686S2496N64
private theorem r2686S2560N128 : Budget r2686Packed 2686 r2686Den 2560 128 1582 := @join r2686Packed 2686 r2686Den 2560 64 64 497 1085 r2686S2560N64 r2686S2624N64
private theorem r2686S2304N256 : Budget r2686Packed 2686 r2686Den 2304 256 552 := @join r2686Packed 2686 r2686Den 2304 128 128 228 324 r2686S2304N128 r2686S2432N128
private theorem r2686S2560N148 : Budget r2686Packed 2686 r2686Den 2560 148 1590 := @join r2686Packed 2686 r2686Den 2560 128 20 1582 8 r2686S2560N128 r2686S2688N20
private theorem r2686S2304N404 : Budget r2686Packed 2686 r2686Den 2304 404 2142 := @join r2686Packed 2686 r2686Den 2304 256 148 552 1590 r2686S2304N256 r2686S2560N148
theorem r2686Part3 : Budget r2686Packed 2686 r2686Den 2304 404 2142 := r2686S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
