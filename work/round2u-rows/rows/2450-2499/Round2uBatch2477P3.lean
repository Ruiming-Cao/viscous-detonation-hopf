import Round2uBatch2477Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2477G144 : Budget r2477Packed 2477 r2477Den 2304 16 1 := by decide +kernel
private theorem r2477G145 : Budget r2477Packed 2477 r2477Den 2320 16 1 := by decide +kernel
private theorem r2477G146 : Budget r2477Packed 2477 r2477Den 2336 16 1 := by decide +kernel
private theorem r2477G147 : Budget r2477Packed 2477 r2477Den 2352 16 1 := by decide +kernel
private theorem r2477G148 : Budget r2477Packed 2477 r2477Den 2368 16 1 := by decide +kernel
private theorem r2477G149 : Budget r2477Packed 2477 r2477Den 2384 16 87 := by decide +kernel
private theorem r2477G150 : Budget r2477Packed 2477 r2477Den 2400 16 100 := by decide +kernel
private theorem r2477G151 : Budget r2477Packed 2477 r2477Den 2416 16 47 := by decide +kernel
private theorem r2477G152 : Budget r2477Packed 2477 r2477Den 2432 16 105 := by decide +kernel
private theorem r2477G153 : Budget r2477Packed 2477 r2477Den 2448 16 58 := by decide +kernel
private theorem r2477G154 : Budget r2477Packed 2477 r2477Den 2464 16 38 := by decide +kernel
private theorem r2477G155 : Budget r2477Packed 2477 r2477Den 2480 16 60 := by decide +kernel
private theorem r2477G156 : Budget r2477Packed 2477 r2477Den 2496 16 62 := by decide +kernel
private theorem r2477G157 : Budget r2477Packed 2477 r2477Den 2512 16 105 := by decide +kernel
private theorem r2477G158 : Budget r2477Packed 2477 r2477Den 2528 16 67 := by decide +kernel
private theorem r2477G159 : Budget r2477Packed 2477 r2477Den 2544 16 141 := by decide +kernel
private theorem r2477G160 : Budget r2477Packed 2477 r2477Den 2560 16 224 := by decide +kernel
private theorem r2477G161 : Budget r2477Packed 2477 r2477Den 2576 16 94 := by decide +kernel
private theorem r2477G162 : Budget r2477Packed 2477 r2477Den 2592 16 130 := by decide +kernel
private theorem r2477G163 : Budget r2477Packed 2477 r2477Den 2608 16 150 := by decide +kernel
private theorem r2477G164 : Budget r2477Packed 2477 r2477Den 2624 16 647 := by decide +kernel
private theorem r2477G165 : Budget r2477Packed 2477 r2477Den 2640 16 412 := by decide +kernel
private theorem r2477G166 : Budget r2477Packed 2477 r2477Den 2656 16 293 := by decide +kernel
private theorem r2477G167 : Budget r2477Packed 2477 r2477Den 2672 16 459 := by decide +kernel
private theorem r2477G168 : Budget r2477Packed 2477 r2477Den 2688 16 10 := by decide +kernel
private theorem r2477G169 : Budget r2477Packed 2477 r2477Den 2704 4 0 := by decide +kernel
private theorem r2477S2304N32 : Budget r2477Packed 2477 r2477Den 2304 32 2 := @join r2477Packed 2477 r2477Den 2304 16 16 1 1 r2477G144 r2477G145
private theorem r2477S2336N32 : Budget r2477Packed 2477 r2477Den 2336 32 2 := @join r2477Packed 2477 r2477Den 2336 16 16 1 1 r2477G146 r2477G147
private theorem r2477S2368N32 : Budget r2477Packed 2477 r2477Den 2368 32 88 := @join r2477Packed 2477 r2477Den 2368 16 16 1 87 r2477G148 r2477G149
private theorem r2477S2400N32 : Budget r2477Packed 2477 r2477Den 2400 32 147 := @join r2477Packed 2477 r2477Den 2400 16 16 100 47 r2477G150 r2477G151
private theorem r2477S2432N32 : Budget r2477Packed 2477 r2477Den 2432 32 163 := @join r2477Packed 2477 r2477Den 2432 16 16 105 58 r2477G152 r2477G153
private theorem r2477S2464N32 : Budget r2477Packed 2477 r2477Den 2464 32 98 := @join r2477Packed 2477 r2477Den 2464 16 16 38 60 r2477G154 r2477G155
private theorem r2477S2496N32 : Budget r2477Packed 2477 r2477Den 2496 32 167 := @join r2477Packed 2477 r2477Den 2496 16 16 62 105 r2477G156 r2477G157
private theorem r2477S2528N32 : Budget r2477Packed 2477 r2477Den 2528 32 208 := @join r2477Packed 2477 r2477Den 2528 16 16 67 141 r2477G158 r2477G159
private theorem r2477S2560N32 : Budget r2477Packed 2477 r2477Den 2560 32 318 := @join r2477Packed 2477 r2477Den 2560 16 16 224 94 r2477G160 r2477G161
private theorem r2477S2592N32 : Budget r2477Packed 2477 r2477Den 2592 32 280 := @join r2477Packed 2477 r2477Den 2592 16 16 130 150 r2477G162 r2477G163
private theorem r2477S2624N32 : Budget r2477Packed 2477 r2477Den 2624 32 1059 := @join r2477Packed 2477 r2477Den 2624 16 16 647 412 r2477G164 r2477G165
private theorem r2477S2656N32 : Budget r2477Packed 2477 r2477Den 2656 32 752 := @join r2477Packed 2477 r2477Den 2656 16 16 293 459 r2477G166 r2477G167
private theorem r2477S2688N20 : Budget r2477Packed 2477 r2477Den 2688 20 10 := @join r2477Packed 2477 r2477Den 2688 16 4 10 0 r2477G168 r2477G169
private theorem r2477S2304N64 : Budget r2477Packed 2477 r2477Den 2304 64 4 := @join r2477Packed 2477 r2477Den 2304 32 32 2 2 r2477S2304N32 r2477S2336N32
private theorem r2477S2368N64 : Budget r2477Packed 2477 r2477Den 2368 64 235 := @join r2477Packed 2477 r2477Den 2368 32 32 88 147 r2477S2368N32 r2477S2400N32
private theorem r2477S2432N64 : Budget r2477Packed 2477 r2477Den 2432 64 261 := @join r2477Packed 2477 r2477Den 2432 32 32 163 98 r2477S2432N32 r2477S2464N32
private theorem r2477S2496N64 : Budget r2477Packed 2477 r2477Den 2496 64 375 := @join r2477Packed 2477 r2477Den 2496 32 32 167 208 r2477S2496N32 r2477S2528N32
private theorem r2477S2560N64 : Budget r2477Packed 2477 r2477Den 2560 64 598 := @join r2477Packed 2477 r2477Den 2560 32 32 318 280 r2477S2560N32 r2477S2592N32
private theorem r2477S2624N64 : Budget r2477Packed 2477 r2477Den 2624 64 1811 := @join r2477Packed 2477 r2477Den 2624 32 32 1059 752 r2477S2624N32 r2477S2656N32
private theorem r2477S2304N128 : Budget r2477Packed 2477 r2477Den 2304 128 239 := @join r2477Packed 2477 r2477Den 2304 64 64 4 235 r2477S2304N64 r2477S2368N64
private theorem r2477S2432N128 : Budget r2477Packed 2477 r2477Den 2432 128 636 := @join r2477Packed 2477 r2477Den 2432 64 64 261 375 r2477S2432N64 r2477S2496N64
private theorem r2477S2560N128 : Budget r2477Packed 2477 r2477Den 2560 128 2409 := @join r2477Packed 2477 r2477Den 2560 64 64 598 1811 r2477S2560N64 r2477S2624N64
private theorem r2477S2304N256 : Budget r2477Packed 2477 r2477Den 2304 256 875 := @join r2477Packed 2477 r2477Den 2304 128 128 239 636 r2477S2304N128 r2477S2432N128
private theorem r2477S2560N148 : Budget r2477Packed 2477 r2477Den 2560 148 2419 := @join r2477Packed 2477 r2477Den 2560 128 20 2409 10 r2477S2560N128 r2477S2688N20
private theorem r2477S2304N404 : Budget r2477Packed 2477 r2477Den 2304 404 3294 := @join r2477Packed 2477 r2477Den 2304 256 148 875 2419 r2477S2304N256 r2477S2560N148
theorem r2477Part3 : Budget r2477Packed 2477 r2477Den 2304 404 3294 := r2477S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
