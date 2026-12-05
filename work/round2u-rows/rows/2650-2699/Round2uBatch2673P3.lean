import Round2uBatch2673Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2673G144 : Budget r2673Packed 2673 r2673Den 2304 16 1 := by decide +kernel
private theorem r2673G145 : Budget r2673Packed 2673 r2673Den 2320 16 1 := by decide +kernel
private theorem r2673G146 : Budget r2673Packed 2673 r2673Den 2336 16 1 := by decide +kernel
private theorem r2673G147 : Budget r2673Packed 2673 r2673Den 2352 16 1 := by decide +kernel
private theorem r2673G148 : Budget r2673Packed 2673 r2673Den 2368 16 1 := by decide +kernel
private theorem r2673G149 : Budget r2673Packed 2673 r2673Den 2384 16 38 := by decide +kernel
private theorem r2673G150 : Budget r2673Packed 2673 r2673Den 2400 16 27 := by decide +kernel
private theorem r2673G151 : Budget r2673Packed 2673 r2673Den 2416 16 34 := by decide +kernel
private theorem r2673G152 : Budget r2673Packed 2673 r2673Den 2432 16 23 := by decide +kernel
private theorem r2673G153 : Budget r2673Packed 2673 r2673Den 2448 16 23 := by decide +kernel
private theorem r2673G154 : Budget r2673Packed 2673 r2673Den 2464 16 22 := by decide +kernel
private theorem r2673G155 : Budget r2673Packed 2673 r2673Den 2480 16 15 := by decide +kernel
private theorem r2673G156 : Budget r2673Packed 2673 r2673Den 2496 16 16 := by decide +kernel
private theorem r2673G157 : Budget r2673Packed 2673 r2673Den 2512 16 13 := by decide +kernel
private theorem r2673G158 : Budget r2673Packed 2673 r2673Den 2528 16 38 := by decide +kernel
private theorem r2673G159 : Budget r2673Packed 2673 r2673Den 2544 16 75 := by decide +kernel
private theorem r2673G160 : Budget r2673Packed 2673 r2673Den 2560 16 36 := by decide +kernel
private theorem r2673G161 : Budget r2673Packed 2673 r2673Den 2576 16 57 := by decide +kernel
private theorem r2673G162 : Budget r2673Packed 2673 r2673Den 2592 16 42 := by decide +kernel
private theorem r2673G163 : Budget r2673Packed 2673 r2673Den 2608 16 105 := by decide +kernel
private theorem r2673G164 : Budget r2673Packed 2673 r2673Den 2624 16 83 := by decide +kernel
private theorem r2673G165 : Budget r2673Packed 2673 r2673Den 2640 16 151 := by decide +kernel
private theorem r2673G166 : Budget r2673Packed 2673 r2673Den 2656 16 161 := by decide +kernel
private theorem r2673G167 : Budget r2673Packed 2673 r2673Den 2672 16 111 := by decide +kernel
private theorem r2673G168 : Budget r2673Packed 2673 r2673Den 2688 16 5 := by decide +kernel
private theorem r2673G169 : Budget r2673Packed 2673 r2673Den 2704 4 0 := by decide +kernel
private theorem r2673S2304N32 : Budget r2673Packed 2673 r2673Den 2304 32 2 := @join r2673Packed 2673 r2673Den 2304 16 16 1 1 r2673G144 r2673G145
private theorem r2673S2336N32 : Budget r2673Packed 2673 r2673Den 2336 32 2 := @join r2673Packed 2673 r2673Den 2336 16 16 1 1 r2673G146 r2673G147
private theorem r2673S2368N32 : Budget r2673Packed 2673 r2673Den 2368 32 39 := @join r2673Packed 2673 r2673Den 2368 16 16 1 38 r2673G148 r2673G149
private theorem r2673S2400N32 : Budget r2673Packed 2673 r2673Den 2400 32 61 := @join r2673Packed 2673 r2673Den 2400 16 16 27 34 r2673G150 r2673G151
private theorem r2673S2432N32 : Budget r2673Packed 2673 r2673Den 2432 32 46 := @join r2673Packed 2673 r2673Den 2432 16 16 23 23 r2673G152 r2673G153
private theorem r2673S2464N32 : Budget r2673Packed 2673 r2673Den 2464 32 37 := @join r2673Packed 2673 r2673Den 2464 16 16 22 15 r2673G154 r2673G155
private theorem r2673S2496N32 : Budget r2673Packed 2673 r2673Den 2496 32 29 := @join r2673Packed 2673 r2673Den 2496 16 16 16 13 r2673G156 r2673G157
private theorem r2673S2528N32 : Budget r2673Packed 2673 r2673Den 2528 32 113 := @join r2673Packed 2673 r2673Den 2528 16 16 38 75 r2673G158 r2673G159
private theorem r2673S2560N32 : Budget r2673Packed 2673 r2673Den 2560 32 93 := @join r2673Packed 2673 r2673Den 2560 16 16 36 57 r2673G160 r2673G161
private theorem r2673S2592N32 : Budget r2673Packed 2673 r2673Den 2592 32 147 := @join r2673Packed 2673 r2673Den 2592 16 16 42 105 r2673G162 r2673G163
private theorem r2673S2624N32 : Budget r2673Packed 2673 r2673Den 2624 32 234 := @join r2673Packed 2673 r2673Den 2624 16 16 83 151 r2673G164 r2673G165
private theorem r2673S2656N32 : Budget r2673Packed 2673 r2673Den 2656 32 272 := @join r2673Packed 2673 r2673Den 2656 16 16 161 111 r2673G166 r2673G167
private theorem r2673S2688N20 : Budget r2673Packed 2673 r2673Den 2688 20 5 := @join r2673Packed 2673 r2673Den 2688 16 4 5 0 r2673G168 r2673G169
private theorem r2673S2304N64 : Budget r2673Packed 2673 r2673Den 2304 64 4 := @join r2673Packed 2673 r2673Den 2304 32 32 2 2 r2673S2304N32 r2673S2336N32
private theorem r2673S2368N64 : Budget r2673Packed 2673 r2673Den 2368 64 100 := @join r2673Packed 2673 r2673Den 2368 32 32 39 61 r2673S2368N32 r2673S2400N32
private theorem r2673S2432N64 : Budget r2673Packed 2673 r2673Den 2432 64 83 := @join r2673Packed 2673 r2673Den 2432 32 32 46 37 r2673S2432N32 r2673S2464N32
private theorem r2673S2496N64 : Budget r2673Packed 2673 r2673Den 2496 64 142 := @join r2673Packed 2673 r2673Den 2496 32 32 29 113 r2673S2496N32 r2673S2528N32
private theorem r2673S2560N64 : Budget r2673Packed 2673 r2673Den 2560 64 240 := @join r2673Packed 2673 r2673Den 2560 32 32 93 147 r2673S2560N32 r2673S2592N32
private theorem r2673S2624N64 : Budget r2673Packed 2673 r2673Den 2624 64 506 := @join r2673Packed 2673 r2673Den 2624 32 32 234 272 r2673S2624N32 r2673S2656N32
private theorem r2673S2304N128 : Budget r2673Packed 2673 r2673Den 2304 128 104 := @join r2673Packed 2673 r2673Den 2304 64 64 4 100 r2673S2304N64 r2673S2368N64
private theorem r2673S2432N128 : Budget r2673Packed 2673 r2673Den 2432 128 225 := @join r2673Packed 2673 r2673Den 2432 64 64 83 142 r2673S2432N64 r2673S2496N64
private theorem r2673S2560N128 : Budget r2673Packed 2673 r2673Den 2560 128 746 := @join r2673Packed 2673 r2673Den 2560 64 64 240 506 r2673S2560N64 r2673S2624N64
private theorem r2673S2304N256 : Budget r2673Packed 2673 r2673Den 2304 256 329 := @join r2673Packed 2673 r2673Den 2304 128 128 104 225 r2673S2304N128 r2673S2432N128
private theorem r2673S2560N148 : Budget r2673Packed 2673 r2673Den 2560 148 751 := @join r2673Packed 2673 r2673Den 2560 128 20 746 5 r2673S2560N128 r2673S2688N20
private theorem r2673S2304N404 : Budget r2673Packed 2673 r2673Den 2304 404 1080 := @join r2673Packed 2673 r2673Den 2304 256 148 329 751 r2673S2304N256 r2673S2560N148
theorem r2673Part3 : Budget r2673Packed 2673 r2673Den 2304 404 1080 := r2673S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
