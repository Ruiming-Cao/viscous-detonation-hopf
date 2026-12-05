import Round2uBatch2551Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2551G144 : Budget r2551Packed 2551 r2551Den 2304 16 1 := by decide +kernel
private theorem r2551G145 : Budget r2551Packed 2551 r2551Den 2320 16 1 := by decide +kernel
private theorem r2551G146 : Budget r2551Packed 2551 r2551Den 2336 16 1 := by decide +kernel
private theorem r2551G147 : Budget r2551Packed 2551 r2551Den 2352 16 1 := by decide +kernel
private theorem r2551G148 : Budget r2551Packed 2551 r2551Den 2368 16 1 := by decide +kernel
private theorem r2551G149 : Budget r2551Packed 2551 r2551Den 2384 16 20 := by decide +kernel
private theorem r2551G150 : Budget r2551Packed 2551 r2551Den 2400 16 10 := by decide +kernel
private theorem r2551G151 : Budget r2551Packed 2551 r2551Den 2416 16 12 := by decide +kernel
private theorem r2551G152 : Budget r2551Packed 2551 r2551Den 2432 16 7 := by decide +kernel
private theorem r2551G153 : Budget r2551Packed 2551 r2551Den 2448 16 13 := by decide +kernel
private theorem r2551G154 : Budget r2551Packed 2551 r2551Den 2464 16 8 := by decide +kernel
private theorem r2551G155 : Budget r2551Packed 2551 r2551Den 2480 16 8 := by decide +kernel
private theorem r2551G156 : Budget r2551Packed 2551 r2551Den 2496 16 22 := by decide +kernel
private theorem r2551G157 : Budget r2551Packed 2551 r2551Den 2512 16 58 := by decide +kernel
private theorem r2551G158 : Budget r2551Packed 2551 r2551Den 2528 16 151 := by decide +kernel
private theorem r2551G159 : Budget r2551Packed 2551 r2551Den 2544 16 93 := by decide +kernel
private theorem r2551G160 : Budget r2551Packed 2551 r2551Den 2560 16 15 := by decide +kernel
private theorem r2551G161 : Budget r2551Packed 2551 r2551Den 2576 16 30 := by decide +kernel
private theorem r2551G162 : Budget r2551Packed 2551 r2551Den 2592 16 14 := by decide +kernel
private theorem r2551G163 : Budget r2551Packed 2551 r2551Den 2608 16 33 := by decide +kernel
private theorem r2551G164 : Budget r2551Packed 2551 r2551Den 2624 16 68 := by decide +kernel
private theorem r2551G165 : Budget r2551Packed 2551 r2551Den 2640 16 56 := by decide +kernel
private theorem r2551G166 : Budget r2551Packed 2551 r2551Den 2656 16 80 := by decide +kernel
private theorem r2551G167 : Budget r2551Packed 2551 r2551Den 2672 16 62 := by decide +kernel
private theorem r2551G168 : Budget r2551Packed 2551 r2551Den 2688 16 2 := by decide +kernel
private theorem r2551G169 : Budget r2551Packed 2551 r2551Den 2704 4 0 := by decide +kernel
private theorem r2551S2304N32 : Budget r2551Packed 2551 r2551Den 2304 32 2 := @join r2551Packed 2551 r2551Den 2304 16 16 1 1 r2551G144 r2551G145
private theorem r2551S2336N32 : Budget r2551Packed 2551 r2551Den 2336 32 2 := @join r2551Packed 2551 r2551Den 2336 16 16 1 1 r2551G146 r2551G147
private theorem r2551S2368N32 : Budget r2551Packed 2551 r2551Den 2368 32 21 := @join r2551Packed 2551 r2551Den 2368 16 16 1 20 r2551G148 r2551G149
private theorem r2551S2400N32 : Budget r2551Packed 2551 r2551Den 2400 32 22 := @join r2551Packed 2551 r2551Den 2400 16 16 10 12 r2551G150 r2551G151
private theorem r2551S2432N32 : Budget r2551Packed 2551 r2551Den 2432 32 20 := @join r2551Packed 2551 r2551Den 2432 16 16 7 13 r2551G152 r2551G153
private theorem r2551S2464N32 : Budget r2551Packed 2551 r2551Den 2464 32 16 := @join r2551Packed 2551 r2551Den 2464 16 16 8 8 r2551G154 r2551G155
private theorem r2551S2496N32 : Budget r2551Packed 2551 r2551Den 2496 32 80 := @join r2551Packed 2551 r2551Den 2496 16 16 22 58 r2551G156 r2551G157
private theorem r2551S2528N32 : Budget r2551Packed 2551 r2551Den 2528 32 244 := @join r2551Packed 2551 r2551Den 2528 16 16 151 93 r2551G158 r2551G159
private theorem r2551S2560N32 : Budget r2551Packed 2551 r2551Den 2560 32 45 := @join r2551Packed 2551 r2551Den 2560 16 16 15 30 r2551G160 r2551G161
private theorem r2551S2592N32 : Budget r2551Packed 2551 r2551Den 2592 32 47 := @join r2551Packed 2551 r2551Den 2592 16 16 14 33 r2551G162 r2551G163
private theorem r2551S2624N32 : Budget r2551Packed 2551 r2551Den 2624 32 124 := @join r2551Packed 2551 r2551Den 2624 16 16 68 56 r2551G164 r2551G165
private theorem r2551S2656N32 : Budget r2551Packed 2551 r2551Den 2656 32 142 := @join r2551Packed 2551 r2551Den 2656 16 16 80 62 r2551G166 r2551G167
private theorem r2551S2688N20 : Budget r2551Packed 2551 r2551Den 2688 20 2 := @join r2551Packed 2551 r2551Den 2688 16 4 2 0 r2551G168 r2551G169
private theorem r2551S2304N64 : Budget r2551Packed 2551 r2551Den 2304 64 4 := @join r2551Packed 2551 r2551Den 2304 32 32 2 2 r2551S2304N32 r2551S2336N32
private theorem r2551S2368N64 : Budget r2551Packed 2551 r2551Den 2368 64 43 := @join r2551Packed 2551 r2551Den 2368 32 32 21 22 r2551S2368N32 r2551S2400N32
private theorem r2551S2432N64 : Budget r2551Packed 2551 r2551Den 2432 64 36 := @join r2551Packed 2551 r2551Den 2432 32 32 20 16 r2551S2432N32 r2551S2464N32
private theorem r2551S2496N64 : Budget r2551Packed 2551 r2551Den 2496 64 324 := @join r2551Packed 2551 r2551Den 2496 32 32 80 244 r2551S2496N32 r2551S2528N32
private theorem r2551S2560N64 : Budget r2551Packed 2551 r2551Den 2560 64 92 := @join r2551Packed 2551 r2551Den 2560 32 32 45 47 r2551S2560N32 r2551S2592N32
private theorem r2551S2624N64 : Budget r2551Packed 2551 r2551Den 2624 64 266 := @join r2551Packed 2551 r2551Den 2624 32 32 124 142 r2551S2624N32 r2551S2656N32
private theorem r2551S2304N128 : Budget r2551Packed 2551 r2551Den 2304 128 47 := @join r2551Packed 2551 r2551Den 2304 64 64 4 43 r2551S2304N64 r2551S2368N64
private theorem r2551S2432N128 : Budget r2551Packed 2551 r2551Den 2432 128 360 := @join r2551Packed 2551 r2551Den 2432 64 64 36 324 r2551S2432N64 r2551S2496N64
private theorem r2551S2560N128 : Budget r2551Packed 2551 r2551Den 2560 128 358 := @join r2551Packed 2551 r2551Den 2560 64 64 92 266 r2551S2560N64 r2551S2624N64
private theorem r2551S2304N256 : Budget r2551Packed 2551 r2551Den 2304 256 407 := @join r2551Packed 2551 r2551Den 2304 128 128 47 360 r2551S2304N128 r2551S2432N128
private theorem r2551S2560N148 : Budget r2551Packed 2551 r2551Den 2560 148 360 := @join r2551Packed 2551 r2551Den 2560 128 20 358 2 r2551S2560N128 r2551S2688N20
private theorem r2551S2304N404 : Budget r2551Packed 2551 r2551Den 2304 404 767 := @join r2551Packed 2551 r2551Den 2304 256 148 407 360 r2551S2304N256 r2551S2560N148
theorem r2551Part3 : Budget r2551Packed 2551 r2551Den 2304 404 767 := r2551S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
