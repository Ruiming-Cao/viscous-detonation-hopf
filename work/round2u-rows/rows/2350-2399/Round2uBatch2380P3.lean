import Round2uBatch2380Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2380G144 : Budget r2380Packed 2380 r2380Den 2304 16 1 := by decide +kernel
private theorem r2380G145 : Budget r2380Packed 2380 r2380Den 2320 16 1 := by decide +kernel
private theorem r2380G146 : Budget r2380Packed 2380 r2380Den 2336 16 1 := by decide +kernel
private theorem r2380G147 : Budget r2380Packed 2380 r2380Den 2352 16 1 := by decide +kernel
private theorem r2380G148 : Budget r2380Packed 2380 r2380Den 2368 16 7 := by decide +kernel
private theorem r2380G149 : Budget r2380Packed 2380 r2380Den 2384 16 11 := by decide +kernel
private theorem r2380G150 : Budget r2380Packed 2380 r2380Den 2400 16 10 := by decide +kernel
private theorem r2380G151 : Budget r2380Packed 2380 r2380Den 2416 16 5 := by decide +kernel
private theorem r2380G152 : Budget r2380Packed 2380 r2380Den 2432 16 5 := by decide +kernel
private theorem r2380G153 : Budget r2380Packed 2380 r2380Den 2448 16 6 := by decide +kernel
private theorem r2380G154 : Budget r2380Packed 2380 r2380Den 2464 16 4 := by decide +kernel
private theorem r2380G155 : Budget r2380Packed 2380 r2380Den 2480 16 4 := by decide +kernel
private theorem r2380G156 : Budget r2380Packed 2380 r2380Den 2496 16 5 := by decide +kernel
private theorem r2380G157 : Budget r2380Packed 2380 r2380Den 2512 16 5 := by decide +kernel
private theorem r2380G158 : Budget r2380Packed 2380 r2380Den 2528 16 9 := by decide +kernel
private theorem r2380G159 : Budget r2380Packed 2380 r2380Den 2544 16 11 := by decide +kernel
private theorem r2380G160 : Budget r2380Packed 2380 r2380Den 2560 16 9 := by decide +kernel
private theorem r2380G161 : Budget r2380Packed 2380 r2380Den 2576 16 9 := by decide +kernel
private theorem r2380G162 : Budget r2380Packed 2380 r2380Den 2592 16 17 := by decide +kernel
private theorem r2380G163 : Budget r2380Packed 2380 r2380Den 2608 16 22 := by decide +kernel
private theorem r2380G164 : Budget r2380Packed 2380 r2380Den 2624 16 19 := by decide +kernel
private theorem r2380G165 : Budget r2380Packed 2380 r2380Den 2640 16 30 := by decide +kernel
private theorem r2380G166 : Budget r2380Packed 2380 r2380Den 2656 16 67 := by decide +kernel
private theorem r2380G167 : Budget r2380Packed 2380 r2380Den 2672 16 35 := by decide +kernel
private theorem r2380G168 : Budget r2380Packed 2380 r2380Den 2688 16 2 := by decide +kernel
private theorem r2380G169 : Budget r2380Packed 2380 r2380Den 2704 4 0 := by decide +kernel
private theorem r2380S2304N32 : Budget r2380Packed 2380 r2380Den 2304 32 2 := @join r2380Packed 2380 r2380Den 2304 16 16 1 1 r2380G144 r2380G145
private theorem r2380S2336N32 : Budget r2380Packed 2380 r2380Den 2336 32 2 := @join r2380Packed 2380 r2380Den 2336 16 16 1 1 r2380G146 r2380G147
private theorem r2380S2368N32 : Budget r2380Packed 2380 r2380Den 2368 32 18 := @join r2380Packed 2380 r2380Den 2368 16 16 7 11 r2380G148 r2380G149
private theorem r2380S2400N32 : Budget r2380Packed 2380 r2380Den 2400 32 15 := @join r2380Packed 2380 r2380Den 2400 16 16 10 5 r2380G150 r2380G151
private theorem r2380S2432N32 : Budget r2380Packed 2380 r2380Den 2432 32 11 := @join r2380Packed 2380 r2380Den 2432 16 16 5 6 r2380G152 r2380G153
private theorem r2380S2464N32 : Budget r2380Packed 2380 r2380Den 2464 32 8 := @join r2380Packed 2380 r2380Den 2464 16 16 4 4 r2380G154 r2380G155
private theorem r2380S2496N32 : Budget r2380Packed 2380 r2380Den 2496 32 10 := @join r2380Packed 2380 r2380Den 2496 16 16 5 5 r2380G156 r2380G157
private theorem r2380S2528N32 : Budget r2380Packed 2380 r2380Den 2528 32 20 := @join r2380Packed 2380 r2380Den 2528 16 16 9 11 r2380G158 r2380G159
private theorem r2380S2560N32 : Budget r2380Packed 2380 r2380Den 2560 32 18 := @join r2380Packed 2380 r2380Den 2560 16 16 9 9 r2380G160 r2380G161
private theorem r2380S2592N32 : Budget r2380Packed 2380 r2380Den 2592 32 39 := @join r2380Packed 2380 r2380Den 2592 16 16 17 22 r2380G162 r2380G163
private theorem r2380S2624N32 : Budget r2380Packed 2380 r2380Den 2624 32 49 := @join r2380Packed 2380 r2380Den 2624 16 16 19 30 r2380G164 r2380G165
private theorem r2380S2656N32 : Budget r2380Packed 2380 r2380Den 2656 32 102 := @join r2380Packed 2380 r2380Den 2656 16 16 67 35 r2380G166 r2380G167
private theorem r2380S2688N20 : Budget r2380Packed 2380 r2380Den 2688 20 2 := @join r2380Packed 2380 r2380Den 2688 16 4 2 0 r2380G168 r2380G169
private theorem r2380S2304N64 : Budget r2380Packed 2380 r2380Den 2304 64 4 := @join r2380Packed 2380 r2380Den 2304 32 32 2 2 r2380S2304N32 r2380S2336N32
private theorem r2380S2368N64 : Budget r2380Packed 2380 r2380Den 2368 64 33 := @join r2380Packed 2380 r2380Den 2368 32 32 18 15 r2380S2368N32 r2380S2400N32
private theorem r2380S2432N64 : Budget r2380Packed 2380 r2380Den 2432 64 19 := @join r2380Packed 2380 r2380Den 2432 32 32 11 8 r2380S2432N32 r2380S2464N32
private theorem r2380S2496N64 : Budget r2380Packed 2380 r2380Den 2496 64 30 := @join r2380Packed 2380 r2380Den 2496 32 32 10 20 r2380S2496N32 r2380S2528N32
private theorem r2380S2560N64 : Budget r2380Packed 2380 r2380Den 2560 64 57 := @join r2380Packed 2380 r2380Den 2560 32 32 18 39 r2380S2560N32 r2380S2592N32
private theorem r2380S2624N64 : Budget r2380Packed 2380 r2380Den 2624 64 151 := @join r2380Packed 2380 r2380Den 2624 32 32 49 102 r2380S2624N32 r2380S2656N32
private theorem r2380S2304N128 : Budget r2380Packed 2380 r2380Den 2304 128 37 := @join r2380Packed 2380 r2380Den 2304 64 64 4 33 r2380S2304N64 r2380S2368N64
private theorem r2380S2432N128 : Budget r2380Packed 2380 r2380Den 2432 128 49 := @join r2380Packed 2380 r2380Den 2432 64 64 19 30 r2380S2432N64 r2380S2496N64
private theorem r2380S2560N128 : Budget r2380Packed 2380 r2380Den 2560 128 208 := @join r2380Packed 2380 r2380Den 2560 64 64 57 151 r2380S2560N64 r2380S2624N64
private theorem r2380S2304N256 : Budget r2380Packed 2380 r2380Den 2304 256 86 := @join r2380Packed 2380 r2380Den 2304 128 128 37 49 r2380S2304N128 r2380S2432N128
private theorem r2380S2560N148 : Budget r2380Packed 2380 r2380Den 2560 148 210 := @join r2380Packed 2380 r2380Den 2560 128 20 208 2 r2380S2560N128 r2380S2688N20
private theorem r2380S2304N404 : Budget r2380Packed 2380 r2380Den 2304 404 296 := @join r2380Packed 2380 r2380Den 2304 256 148 86 210 r2380S2304N256 r2380S2560N148
theorem r2380Part3 : Budget r2380Packed 2380 r2380Den 2304 404 296 := r2380S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
