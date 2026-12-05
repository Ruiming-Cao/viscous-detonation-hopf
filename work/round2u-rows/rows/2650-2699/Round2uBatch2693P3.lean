import Round2uBatch2693Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2693G144 : Budget r2693Packed 2693 r2693Den 2304 16 1 := by decide +kernel
private theorem r2693G145 : Budget r2693Packed 2693 r2693Den 2320 16 1 := by decide +kernel
private theorem r2693G146 : Budget r2693Packed 2693 r2693Den 2336 16 1 := by decide +kernel
private theorem r2693G147 : Budget r2693Packed 2693 r2693Den 2352 16 1 := by decide +kernel
private theorem r2693G148 : Budget r2693Packed 2693 r2693Den 2368 16 1 := by decide +kernel
private theorem r2693G149 : Budget r2693Packed 2693 r2693Den 2384 16 29 := by decide +kernel
private theorem r2693G150 : Budget r2693Packed 2693 r2693Den 2400 16 29 := by decide +kernel
private theorem r2693G151 : Budget r2693Packed 2693 r2693Den 2416 16 29 := by decide +kernel
private theorem r2693G152 : Budget r2693Packed 2693 r2693Den 2432 16 27 := by decide +kernel
private theorem r2693G153 : Budget r2693Packed 2693 r2693Den 2448 16 14 := by decide +kernel
private theorem r2693G154 : Budget r2693Packed 2693 r2693Den 2464 16 8 := by decide +kernel
private theorem r2693G155 : Budget r2693Packed 2693 r2693Den 2480 16 18 := by decide +kernel
private theorem r2693G156 : Budget r2693Packed 2693 r2693Den 2496 16 15 := by decide +kernel
private theorem r2693G157 : Budget r2693Packed 2693 r2693Den 2512 16 23 := by decide +kernel
private theorem r2693G158 : Budget r2693Packed 2693 r2693Den 2528 16 29 := by decide +kernel
private theorem r2693G159 : Budget r2693Packed 2693 r2693Den 2544 16 49 := by decide +kernel
private theorem r2693G160 : Budget r2693Packed 2693 r2693Den 2560 16 58 := by decide +kernel
private theorem r2693G161 : Budget r2693Packed 2693 r2693Den 2576 16 72 := by decide +kernel
private theorem r2693G162 : Budget r2693Packed 2693 r2693Den 2592 16 80 := by decide +kernel
private theorem r2693G163 : Budget r2693Packed 2693 r2693Den 2608 16 69 := by decide +kernel
private theorem r2693G164 : Budget r2693Packed 2693 r2693Den 2624 16 131 := by decide +kernel
private theorem r2693G165 : Budget r2693Packed 2693 r2693Den 2640 16 118 := by decide +kernel
private theorem r2693G166 : Budget r2693Packed 2693 r2693Den 2656 16 171 := by decide +kernel
private theorem r2693G167 : Budget r2693Packed 2693 r2693Den 2672 16 252 := by decide +kernel
private theorem r2693G168 : Budget r2693Packed 2693 r2693Den 2688 16 5 := by decide +kernel
private theorem r2693G169 : Budget r2693Packed 2693 r2693Den 2704 4 0 := by decide +kernel
private theorem r2693S2304N32 : Budget r2693Packed 2693 r2693Den 2304 32 2 := @join r2693Packed 2693 r2693Den 2304 16 16 1 1 r2693G144 r2693G145
private theorem r2693S2336N32 : Budget r2693Packed 2693 r2693Den 2336 32 2 := @join r2693Packed 2693 r2693Den 2336 16 16 1 1 r2693G146 r2693G147
private theorem r2693S2368N32 : Budget r2693Packed 2693 r2693Den 2368 32 30 := @join r2693Packed 2693 r2693Den 2368 16 16 1 29 r2693G148 r2693G149
private theorem r2693S2400N32 : Budget r2693Packed 2693 r2693Den 2400 32 58 := @join r2693Packed 2693 r2693Den 2400 16 16 29 29 r2693G150 r2693G151
private theorem r2693S2432N32 : Budget r2693Packed 2693 r2693Den 2432 32 41 := @join r2693Packed 2693 r2693Den 2432 16 16 27 14 r2693G152 r2693G153
private theorem r2693S2464N32 : Budget r2693Packed 2693 r2693Den 2464 32 26 := @join r2693Packed 2693 r2693Den 2464 16 16 8 18 r2693G154 r2693G155
private theorem r2693S2496N32 : Budget r2693Packed 2693 r2693Den 2496 32 38 := @join r2693Packed 2693 r2693Den 2496 16 16 15 23 r2693G156 r2693G157
private theorem r2693S2528N32 : Budget r2693Packed 2693 r2693Den 2528 32 78 := @join r2693Packed 2693 r2693Den 2528 16 16 29 49 r2693G158 r2693G159
private theorem r2693S2560N32 : Budget r2693Packed 2693 r2693Den 2560 32 130 := @join r2693Packed 2693 r2693Den 2560 16 16 58 72 r2693G160 r2693G161
private theorem r2693S2592N32 : Budget r2693Packed 2693 r2693Den 2592 32 149 := @join r2693Packed 2693 r2693Den 2592 16 16 80 69 r2693G162 r2693G163
private theorem r2693S2624N32 : Budget r2693Packed 2693 r2693Den 2624 32 249 := @join r2693Packed 2693 r2693Den 2624 16 16 131 118 r2693G164 r2693G165
private theorem r2693S2656N32 : Budget r2693Packed 2693 r2693Den 2656 32 423 := @join r2693Packed 2693 r2693Den 2656 16 16 171 252 r2693G166 r2693G167
private theorem r2693S2688N20 : Budget r2693Packed 2693 r2693Den 2688 20 5 := @join r2693Packed 2693 r2693Den 2688 16 4 5 0 r2693G168 r2693G169
private theorem r2693S2304N64 : Budget r2693Packed 2693 r2693Den 2304 64 4 := @join r2693Packed 2693 r2693Den 2304 32 32 2 2 r2693S2304N32 r2693S2336N32
private theorem r2693S2368N64 : Budget r2693Packed 2693 r2693Den 2368 64 88 := @join r2693Packed 2693 r2693Den 2368 32 32 30 58 r2693S2368N32 r2693S2400N32
private theorem r2693S2432N64 : Budget r2693Packed 2693 r2693Den 2432 64 67 := @join r2693Packed 2693 r2693Den 2432 32 32 41 26 r2693S2432N32 r2693S2464N32
private theorem r2693S2496N64 : Budget r2693Packed 2693 r2693Den 2496 64 116 := @join r2693Packed 2693 r2693Den 2496 32 32 38 78 r2693S2496N32 r2693S2528N32
private theorem r2693S2560N64 : Budget r2693Packed 2693 r2693Den 2560 64 279 := @join r2693Packed 2693 r2693Den 2560 32 32 130 149 r2693S2560N32 r2693S2592N32
private theorem r2693S2624N64 : Budget r2693Packed 2693 r2693Den 2624 64 672 := @join r2693Packed 2693 r2693Den 2624 32 32 249 423 r2693S2624N32 r2693S2656N32
private theorem r2693S2304N128 : Budget r2693Packed 2693 r2693Den 2304 128 92 := @join r2693Packed 2693 r2693Den 2304 64 64 4 88 r2693S2304N64 r2693S2368N64
private theorem r2693S2432N128 : Budget r2693Packed 2693 r2693Den 2432 128 183 := @join r2693Packed 2693 r2693Den 2432 64 64 67 116 r2693S2432N64 r2693S2496N64
private theorem r2693S2560N128 : Budget r2693Packed 2693 r2693Den 2560 128 951 := @join r2693Packed 2693 r2693Den 2560 64 64 279 672 r2693S2560N64 r2693S2624N64
private theorem r2693S2304N256 : Budget r2693Packed 2693 r2693Den 2304 256 275 := @join r2693Packed 2693 r2693Den 2304 128 128 92 183 r2693S2304N128 r2693S2432N128
private theorem r2693S2560N148 : Budget r2693Packed 2693 r2693Den 2560 148 956 := @join r2693Packed 2693 r2693Den 2560 128 20 951 5 r2693S2560N128 r2693S2688N20
private theorem r2693S2304N404 : Budget r2693Packed 2693 r2693Den 2304 404 1231 := @join r2693Packed 2693 r2693Den 2304 256 148 275 956 r2693S2304N256 r2693S2560N148
theorem r2693Part3 : Budget r2693Packed 2693 r2693Den 2304 404 1231 := r2693S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
