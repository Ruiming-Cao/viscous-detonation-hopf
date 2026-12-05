import Round2uBatch2352Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2352G144 : Budget r2352Packed 2352 r2352Den 2304 16 1 := by decide +kernel
private theorem r2352G145 : Budget r2352Packed 2352 r2352Den 2320 16 1 := by decide +kernel
private theorem r2352G146 : Budget r2352Packed 2352 r2352Den 2336 16 7 := by decide +kernel
private theorem r2352G147 : Budget r2352Packed 2352 r2352Den 2352 16 7 := by decide +kernel
private theorem r2352G148 : Budget r2352Packed 2352 r2352Den 2368 16 9 := by decide +kernel
private theorem r2352G149 : Budget r2352Packed 2352 r2352Den 2384 16 3 := by decide +kernel
private theorem r2352G150 : Budget r2352Packed 2352 r2352Den 2400 16 4 := by decide +kernel
private theorem r2352G151 : Budget r2352Packed 2352 r2352Den 2416 16 3 := by decide +kernel
private theorem r2352G152 : Budget r2352Packed 2352 r2352Den 2432 16 3 := by decide +kernel
private theorem r2352G153 : Budget r2352Packed 2352 r2352Den 2448 16 5 := by decide +kernel
private theorem r2352G154 : Budget r2352Packed 2352 r2352Den 2464 16 1 := by decide +kernel
private theorem r2352G155 : Budget r2352Packed 2352 r2352Den 2480 16 3 := by decide +kernel
private theorem r2352G156 : Budget r2352Packed 2352 r2352Den 2496 16 4 := by decide +kernel
private theorem r2352G157 : Budget r2352Packed 2352 r2352Den 2512 16 4 := by decide +kernel
private theorem r2352G158 : Budget r2352Packed 2352 r2352Den 2528 16 4 := by decide +kernel
private theorem r2352G159 : Budget r2352Packed 2352 r2352Den 2544 16 4 := by decide +kernel
private theorem r2352G160 : Budget r2352Packed 2352 r2352Den 2560 16 7 := by decide +kernel
private theorem r2352G161 : Budget r2352Packed 2352 r2352Den 2576 16 12 := by decide +kernel
private theorem r2352G162 : Budget r2352Packed 2352 r2352Den 2592 16 10 := by decide +kernel
private theorem r2352G163 : Budget r2352Packed 2352 r2352Den 2608 16 11 := by decide +kernel
private theorem r2352G164 : Budget r2352Packed 2352 r2352Den 2624 16 12 := by decide +kernel
private theorem r2352G165 : Budget r2352Packed 2352 r2352Den 2640 16 17 := by decide +kernel
private theorem r2352G166 : Budget r2352Packed 2352 r2352Den 2656 16 23 := by decide +kernel
private theorem r2352G167 : Budget r2352Packed 2352 r2352Den 2672 16 13 := by decide +kernel
private theorem r2352G168 : Budget r2352Packed 2352 r2352Den 2688 16 1 := by decide +kernel
private theorem r2352G169 : Budget r2352Packed 2352 r2352Den 2704 4 0 := by decide +kernel
private theorem r2352S2304N32 : Budget r2352Packed 2352 r2352Den 2304 32 2 := @join r2352Packed 2352 r2352Den 2304 16 16 1 1 r2352G144 r2352G145
private theorem r2352S2336N32 : Budget r2352Packed 2352 r2352Den 2336 32 14 := @join r2352Packed 2352 r2352Den 2336 16 16 7 7 r2352G146 r2352G147
private theorem r2352S2368N32 : Budget r2352Packed 2352 r2352Den 2368 32 12 := @join r2352Packed 2352 r2352Den 2368 16 16 9 3 r2352G148 r2352G149
private theorem r2352S2400N32 : Budget r2352Packed 2352 r2352Den 2400 32 7 := @join r2352Packed 2352 r2352Den 2400 16 16 4 3 r2352G150 r2352G151
private theorem r2352S2432N32 : Budget r2352Packed 2352 r2352Den 2432 32 8 := @join r2352Packed 2352 r2352Den 2432 16 16 3 5 r2352G152 r2352G153
private theorem r2352S2464N32 : Budget r2352Packed 2352 r2352Den 2464 32 4 := @join r2352Packed 2352 r2352Den 2464 16 16 1 3 r2352G154 r2352G155
private theorem r2352S2496N32 : Budget r2352Packed 2352 r2352Den 2496 32 8 := @join r2352Packed 2352 r2352Den 2496 16 16 4 4 r2352G156 r2352G157
private theorem r2352S2528N32 : Budget r2352Packed 2352 r2352Den 2528 32 8 := @join r2352Packed 2352 r2352Den 2528 16 16 4 4 r2352G158 r2352G159
private theorem r2352S2560N32 : Budget r2352Packed 2352 r2352Den 2560 32 19 := @join r2352Packed 2352 r2352Den 2560 16 16 7 12 r2352G160 r2352G161
private theorem r2352S2592N32 : Budget r2352Packed 2352 r2352Den 2592 32 21 := @join r2352Packed 2352 r2352Den 2592 16 16 10 11 r2352G162 r2352G163
private theorem r2352S2624N32 : Budget r2352Packed 2352 r2352Den 2624 32 29 := @join r2352Packed 2352 r2352Den 2624 16 16 12 17 r2352G164 r2352G165
private theorem r2352S2656N32 : Budget r2352Packed 2352 r2352Den 2656 32 36 := @join r2352Packed 2352 r2352Den 2656 16 16 23 13 r2352G166 r2352G167
private theorem r2352S2688N20 : Budget r2352Packed 2352 r2352Den 2688 20 1 := @join r2352Packed 2352 r2352Den 2688 16 4 1 0 r2352G168 r2352G169
private theorem r2352S2304N64 : Budget r2352Packed 2352 r2352Den 2304 64 16 := @join r2352Packed 2352 r2352Den 2304 32 32 2 14 r2352S2304N32 r2352S2336N32
private theorem r2352S2368N64 : Budget r2352Packed 2352 r2352Den 2368 64 19 := @join r2352Packed 2352 r2352Den 2368 32 32 12 7 r2352S2368N32 r2352S2400N32
private theorem r2352S2432N64 : Budget r2352Packed 2352 r2352Den 2432 64 12 := @join r2352Packed 2352 r2352Den 2432 32 32 8 4 r2352S2432N32 r2352S2464N32
private theorem r2352S2496N64 : Budget r2352Packed 2352 r2352Den 2496 64 16 := @join r2352Packed 2352 r2352Den 2496 32 32 8 8 r2352S2496N32 r2352S2528N32
private theorem r2352S2560N64 : Budget r2352Packed 2352 r2352Den 2560 64 40 := @join r2352Packed 2352 r2352Den 2560 32 32 19 21 r2352S2560N32 r2352S2592N32
private theorem r2352S2624N64 : Budget r2352Packed 2352 r2352Den 2624 64 65 := @join r2352Packed 2352 r2352Den 2624 32 32 29 36 r2352S2624N32 r2352S2656N32
private theorem r2352S2304N128 : Budget r2352Packed 2352 r2352Den 2304 128 35 := @join r2352Packed 2352 r2352Den 2304 64 64 16 19 r2352S2304N64 r2352S2368N64
private theorem r2352S2432N128 : Budget r2352Packed 2352 r2352Den 2432 128 28 := @join r2352Packed 2352 r2352Den 2432 64 64 12 16 r2352S2432N64 r2352S2496N64
private theorem r2352S2560N128 : Budget r2352Packed 2352 r2352Den 2560 128 105 := @join r2352Packed 2352 r2352Den 2560 64 64 40 65 r2352S2560N64 r2352S2624N64
private theorem r2352S2304N256 : Budget r2352Packed 2352 r2352Den 2304 256 63 := @join r2352Packed 2352 r2352Den 2304 128 128 35 28 r2352S2304N128 r2352S2432N128
private theorem r2352S2560N148 : Budget r2352Packed 2352 r2352Den 2560 148 106 := @join r2352Packed 2352 r2352Den 2560 128 20 105 1 r2352S2560N128 r2352S2688N20
private theorem r2352S2304N404 : Budget r2352Packed 2352 r2352Den 2304 404 169 := @join r2352Packed 2352 r2352Den 2304 256 148 63 106 r2352S2304N256 r2352S2560N148
theorem r2352Part3 : Budget r2352Packed 2352 r2352Den 2304 404 169 := r2352S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
