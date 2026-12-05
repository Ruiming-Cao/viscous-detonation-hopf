import Round2uBatch2531Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2531G144 : Budget r2531Packed 2531 r2531Den 2304 16 1 := by decide +kernel
private theorem r2531G145 : Budget r2531Packed 2531 r2531Den 2320 16 1 := by decide +kernel
private theorem r2531G146 : Budget r2531Packed 2531 r2531Den 2336 16 1 := by decide +kernel
private theorem r2531G147 : Budget r2531Packed 2531 r2531Den 2352 16 1 := by decide +kernel
private theorem r2531G148 : Budget r2531Packed 2531 r2531Den 2368 16 1 := by decide +kernel
private theorem r2531G149 : Budget r2531Packed 2531 r2531Den 2384 16 38 := by decide +kernel
private theorem r2531G150 : Budget r2531Packed 2531 r2531Den 2400 16 35 := by decide +kernel
private theorem r2531G151 : Budget r2531Packed 2531 r2531Den 2416 16 21 := by decide +kernel
private theorem r2531G152 : Budget r2531Packed 2531 r2531Den 2432 16 20 := by decide +kernel
private theorem r2531G153 : Budget r2531Packed 2531 r2531Den 2448 16 13 := by decide +kernel
private theorem r2531G154 : Budget r2531Packed 2531 r2531Den 2464 16 9 := by decide +kernel
private theorem r2531G155 : Budget r2531Packed 2531 r2531Den 2480 16 30 := by decide +kernel
private theorem r2531G156 : Budget r2531Packed 2531 r2531Den 2496 16 53 := by decide +kernel
private theorem r2531G157 : Budget r2531Packed 2531 r2531Den 2512 16 88 := by decide +kernel
private theorem r2531G158 : Budget r2531Packed 2531 r2531Den 2528 16 57 := by decide +kernel
private theorem r2531G159 : Budget r2531Packed 2531 r2531Den 2544 16 26 := by decide +kernel
private theorem r2531G160 : Budget r2531Packed 2531 r2531Den 2560 16 30 := by decide +kernel
private theorem r2531G161 : Budget r2531Packed 2531 r2531Den 2576 16 29 := by decide +kernel
private theorem r2531G162 : Budget r2531Packed 2531 r2531Den 2592 16 67 := by decide +kernel
private theorem r2531G163 : Budget r2531Packed 2531 r2531Den 2608 16 104 := by decide +kernel
private theorem r2531G164 : Budget r2531Packed 2531 r2531Den 2624 16 85 := by decide +kernel
private theorem r2531G165 : Budget r2531Packed 2531 r2531Den 2640 16 114 := by decide +kernel
private theorem r2531G166 : Budget r2531Packed 2531 r2531Den 2656 16 142 := by decide +kernel
private theorem r2531G167 : Budget r2531Packed 2531 r2531Den 2672 16 97 := by decide +kernel
private theorem r2531G168 : Budget r2531Packed 2531 r2531Den 2688 16 4 := by decide +kernel
private theorem r2531G169 : Budget r2531Packed 2531 r2531Den 2704 4 0 := by decide +kernel
private theorem r2531S2304N32 : Budget r2531Packed 2531 r2531Den 2304 32 2 := @join r2531Packed 2531 r2531Den 2304 16 16 1 1 r2531G144 r2531G145
private theorem r2531S2336N32 : Budget r2531Packed 2531 r2531Den 2336 32 2 := @join r2531Packed 2531 r2531Den 2336 16 16 1 1 r2531G146 r2531G147
private theorem r2531S2368N32 : Budget r2531Packed 2531 r2531Den 2368 32 39 := @join r2531Packed 2531 r2531Den 2368 16 16 1 38 r2531G148 r2531G149
private theorem r2531S2400N32 : Budget r2531Packed 2531 r2531Den 2400 32 56 := @join r2531Packed 2531 r2531Den 2400 16 16 35 21 r2531G150 r2531G151
private theorem r2531S2432N32 : Budget r2531Packed 2531 r2531Den 2432 32 33 := @join r2531Packed 2531 r2531Den 2432 16 16 20 13 r2531G152 r2531G153
private theorem r2531S2464N32 : Budget r2531Packed 2531 r2531Den 2464 32 39 := @join r2531Packed 2531 r2531Den 2464 16 16 9 30 r2531G154 r2531G155
private theorem r2531S2496N32 : Budget r2531Packed 2531 r2531Den 2496 32 141 := @join r2531Packed 2531 r2531Den 2496 16 16 53 88 r2531G156 r2531G157
private theorem r2531S2528N32 : Budget r2531Packed 2531 r2531Den 2528 32 83 := @join r2531Packed 2531 r2531Den 2528 16 16 57 26 r2531G158 r2531G159
private theorem r2531S2560N32 : Budget r2531Packed 2531 r2531Den 2560 32 59 := @join r2531Packed 2531 r2531Den 2560 16 16 30 29 r2531G160 r2531G161
private theorem r2531S2592N32 : Budget r2531Packed 2531 r2531Den 2592 32 171 := @join r2531Packed 2531 r2531Den 2592 16 16 67 104 r2531G162 r2531G163
private theorem r2531S2624N32 : Budget r2531Packed 2531 r2531Den 2624 32 199 := @join r2531Packed 2531 r2531Den 2624 16 16 85 114 r2531G164 r2531G165
private theorem r2531S2656N32 : Budget r2531Packed 2531 r2531Den 2656 32 239 := @join r2531Packed 2531 r2531Den 2656 16 16 142 97 r2531G166 r2531G167
private theorem r2531S2688N20 : Budget r2531Packed 2531 r2531Den 2688 20 4 := @join r2531Packed 2531 r2531Den 2688 16 4 4 0 r2531G168 r2531G169
private theorem r2531S2304N64 : Budget r2531Packed 2531 r2531Den 2304 64 4 := @join r2531Packed 2531 r2531Den 2304 32 32 2 2 r2531S2304N32 r2531S2336N32
private theorem r2531S2368N64 : Budget r2531Packed 2531 r2531Den 2368 64 95 := @join r2531Packed 2531 r2531Den 2368 32 32 39 56 r2531S2368N32 r2531S2400N32
private theorem r2531S2432N64 : Budget r2531Packed 2531 r2531Den 2432 64 72 := @join r2531Packed 2531 r2531Den 2432 32 32 33 39 r2531S2432N32 r2531S2464N32
private theorem r2531S2496N64 : Budget r2531Packed 2531 r2531Den 2496 64 224 := @join r2531Packed 2531 r2531Den 2496 32 32 141 83 r2531S2496N32 r2531S2528N32
private theorem r2531S2560N64 : Budget r2531Packed 2531 r2531Den 2560 64 230 := @join r2531Packed 2531 r2531Den 2560 32 32 59 171 r2531S2560N32 r2531S2592N32
private theorem r2531S2624N64 : Budget r2531Packed 2531 r2531Den 2624 64 438 := @join r2531Packed 2531 r2531Den 2624 32 32 199 239 r2531S2624N32 r2531S2656N32
private theorem r2531S2304N128 : Budget r2531Packed 2531 r2531Den 2304 128 99 := @join r2531Packed 2531 r2531Den 2304 64 64 4 95 r2531S2304N64 r2531S2368N64
private theorem r2531S2432N128 : Budget r2531Packed 2531 r2531Den 2432 128 296 := @join r2531Packed 2531 r2531Den 2432 64 64 72 224 r2531S2432N64 r2531S2496N64
private theorem r2531S2560N128 : Budget r2531Packed 2531 r2531Den 2560 128 668 := @join r2531Packed 2531 r2531Den 2560 64 64 230 438 r2531S2560N64 r2531S2624N64
private theorem r2531S2304N256 : Budget r2531Packed 2531 r2531Den 2304 256 395 := @join r2531Packed 2531 r2531Den 2304 128 128 99 296 r2531S2304N128 r2531S2432N128
private theorem r2531S2560N148 : Budget r2531Packed 2531 r2531Den 2560 148 672 := @join r2531Packed 2531 r2531Den 2560 128 20 668 4 r2531S2560N128 r2531S2688N20
private theorem r2531S2304N404 : Budget r2531Packed 2531 r2531Den 2304 404 1067 := @join r2531Packed 2531 r2531Den 2304 256 148 395 672 r2531S2304N256 r2531S2560N148
theorem r2531Part3 : Budget r2531Packed 2531 r2531Den 2304 404 1067 := r2531S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
