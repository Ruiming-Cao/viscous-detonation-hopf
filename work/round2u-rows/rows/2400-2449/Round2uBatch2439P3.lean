import Round2uBatch2439Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2439G144 : Budget r2439Packed 2439 r2439Den 2304 16 1 := by decide +kernel
private theorem r2439G145 : Budget r2439Packed 2439 r2439Den 2320 16 1 := by decide +kernel
private theorem r2439G146 : Budget r2439Packed 2439 r2439Den 2336 16 1 := by decide +kernel
private theorem r2439G147 : Budget r2439Packed 2439 r2439Den 2352 16 1 := by decide +kernel
private theorem r2439G148 : Budget r2439Packed 2439 r2439Den 2368 16 1 := by decide +kernel
private theorem r2439G149 : Budget r2439Packed 2439 r2439Den 2384 16 45 := by decide +kernel
private theorem r2439G150 : Budget r2439Packed 2439 r2439Den 2400 16 44 := by decide +kernel
private theorem r2439G151 : Budget r2439Packed 2439 r2439Den 2416 16 36 := by decide +kernel
private theorem r2439G152 : Budget r2439Packed 2439 r2439Den 2432 16 52 := by decide +kernel
private theorem r2439G153 : Budget r2439Packed 2439 r2439Den 2448 16 23 := by decide +kernel
private theorem r2439G154 : Budget r2439Packed 2439 r2439Den 2464 16 17 := by decide +kernel
private theorem r2439G155 : Budget r2439Packed 2439 r2439Den 2480 16 20 := by decide +kernel
private theorem r2439G156 : Budget r2439Packed 2439 r2439Den 2496 16 19 := by decide +kernel
private theorem r2439G157 : Budget r2439Packed 2439 r2439Den 2512 16 25 := by decide +kernel
private theorem r2439G158 : Budget r2439Packed 2439 r2439Den 2528 16 34 := by decide +kernel
private theorem r2439G159 : Budget r2439Packed 2439 r2439Den 2544 16 56 := by decide +kernel
private theorem r2439G160 : Budget r2439Packed 2439 r2439Den 2560 16 47 := by decide +kernel
private theorem r2439G161 : Budget r2439Packed 2439 r2439Den 2576 16 45 := by decide +kernel
private theorem r2439G162 : Budget r2439Packed 2439 r2439Den 2592 16 60 := by decide +kernel
private theorem r2439G163 : Budget r2439Packed 2439 r2439Den 2608 16 111 := by decide +kernel
private theorem r2439G164 : Budget r2439Packed 2439 r2439Den 2624 16 49 := by decide +kernel
private theorem r2439G165 : Budget r2439Packed 2439 r2439Den 2640 16 106 := by decide +kernel
private theorem r2439G166 : Budget r2439Packed 2439 r2439Den 2656 16 192 := by decide +kernel
private theorem r2439G167 : Budget r2439Packed 2439 r2439Den 2672 16 163 := by decide +kernel
private theorem r2439G168 : Budget r2439Packed 2439 r2439Den 2688 16 5 := by decide +kernel
private theorem r2439G169 : Budget r2439Packed 2439 r2439Den 2704 4 0 := by decide +kernel
private theorem r2439S2304N32 : Budget r2439Packed 2439 r2439Den 2304 32 2 := @join r2439Packed 2439 r2439Den 2304 16 16 1 1 r2439G144 r2439G145
private theorem r2439S2336N32 : Budget r2439Packed 2439 r2439Den 2336 32 2 := @join r2439Packed 2439 r2439Den 2336 16 16 1 1 r2439G146 r2439G147
private theorem r2439S2368N32 : Budget r2439Packed 2439 r2439Den 2368 32 46 := @join r2439Packed 2439 r2439Den 2368 16 16 1 45 r2439G148 r2439G149
private theorem r2439S2400N32 : Budget r2439Packed 2439 r2439Den 2400 32 80 := @join r2439Packed 2439 r2439Den 2400 16 16 44 36 r2439G150 r2439G151
private theorem r2439S2432N32 : Budget r2439Packed 2439 r2439Den 2432 32 75 := @join r2439Packed 2439 r2439Den 2432 16 16 52 23 r2439G152 r2439G153
private theorem r2439S2464N32 : Budget r2439Packed 2439 r2439Den 2464 32 37 := @join r2439Packed 2439 r2439Den 2464 16 16 17 20 r2439G154 r2439G155
private theorem r2439S2496N32 : Budget r2439Packed 2439 r2439Den 2496 32 44 := @join r2439Packed 2439 r2439Den 2496 16 16 19 25 r2439G156 r2439G157
private theorem r2439S2528N32 : Budget r2439Packed 2439 r2439Den 2528 32 90 := @join r2439Packed 2439 r2439Den 2528 16 16 34 56 r2439G158 r2439G159
private theorem r2439S2560N32 : Budget r2439Packed 2439 r2439Den 2560 32 92 := @join r2439Packed 2439 r2439Den 2560 16 16 47 45 r2439G160 r2439G161
private theorem r2439S2592N32 : Budget r2439Packed 2439 r2439Den 2592 32 171 := @join r2439Packed 2439 r2439Den 2592 16 16 60 111 r2439G162 r2439G163
private theorem r2439S2624N32 : Budget r2439Packed 2439 r2439Den 2624 32 155 := @join r2439Packed 2439 r2439Den 2624 16 16 49 106 r2439G164 r2439G165
private theorem r2439S2656N32 : Budget r2439Packed 2439 r2439Den 2656 32 355 := @join r2439Packed 2439 r2439Den 2656 16 16 192 163 r2439G166 r2439G167
private theorem r2439S2688N20 : Budget r2439Packed 2439 r2439Den 2688 20 5 := @join r2439Packed 2439 r2439Den 2688 16 4 5 0 r2439G168 r2439G169
private theorem r2439S2304N64 : Budget r2439Packed 2439 r2439Den 2304 64 4 := @join r2439Packed 2439 r2439Den 2304 32 32 2 2 r2439S2304N32 r2439S2336N32
private theorem r2439S2368N64 : Budget r2439Packed 2439 r2439Den 2368 64 126 := @join r2439Packed 2439 r2439Den 2368 32 32 46 80 r2439S2368N32 r2439S2400N32
private theorem r2439S2432N64 : Budget r2439Packed 2439 r2439Den 2432 64 112 := @join r2439Packed 2439 r2439Den 2432 32 32 75 37 r2439S2432N32 r2439S2464N32
private theorem r2439S2496N64 : Budget r2439Packed 2439 r2439Den 2496 64 134 := @join r2439Packed 2439 r2439Den 2496 32 32 44 90 r2439S2496N32 r2439S2528N32
private theorem r2439S2560N64 : Budget r2439Packed 2439 r2439Den 2560 64 263 := @join r2439Packed 2439 r2439Den 2560 32 32 92 171 r2439S2560N32 r2439S2592N32
private theorem r2439S2624N64 : Budget r2439Packed 2439 r2439Den 2624 64 510 := @join r2439Packed 2439 r2439Den 2624 32 32 155 355 r2439S2624N32 r2439S2656N32
private theorem r2439S2304N128 : Budget r2439Packed 2439 r2439Den 2304 128 130 := @join r2439Packed 2439 r2439Den 2304 64 64 4 126 r2439S2304N64 r2439S2368N64
private theorem r2439S2432N128 : Budget r2439Packed 2439 r2439Den 2432 128 246 := @join r2439Packed 2439 r2439Den 2432 64 64 112 134 r2439S2432N64 r2439S2496N64
private theorem r2439S2560N128 : Budget r2439Packed 2439 r2439Den 2560 128 773 := @join r2439Packed 2439 r2439Den 2560 64 64 263 510 r2439S2560N64 r2439S2624N64
private theorem r2439S2304N256 : Budget r2439Packed 2439 r2439Den 2304 256 376 := @join r2439Packed 2439 r2439Den 2304 128 128 130 246 r2439S2304N128 r2439S2432N128
private theorem r2439S2560N148 : Budget r2439Packed 2439 r2439Den 2560 148 778 := @join r2439Packed 2439 r2439Den 2560 128 20 773 5 r2439S2560N128 r2439S2688N20
private theorem r2439S2304N404 : Budget r2439Packed 2439 r2439Den 2304 404 1154 := @join r2439Packed 2439 r2439Den 2304 256 148 376 778 r2439S2304N256 r2439S2560N148
theorem r2439Part3 : Budget r2439Packed 2439 r2439Den 2304 404 1154 := r2439S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
