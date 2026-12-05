import Round2uBatch2527Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2527G144 : Budget r2527Packed 2527 r2527Den 2304 16 1 := by decide +kernel
private theorem r2527G145 : Budget r2527Packed 2527 r2527Den 2320 16 1 := by decide +kernel
private theorem r2527G146 : Budget r2527Packed 2527 r2527Den 2336 16 1 := by decide +kernel
private theorem r2527G147 : Budget r2527Packed 2527 r2527Den 2352 16 1 := by decide +kernel
private theorem r2527G148 : Budget r2527Packed 2527 r2527Den 2368 16 1 := by decide +kernel
private theorem r2527G149 : Budget r2527Packed 2527 r2527Den 2384 16 40 := by decide +kernel
private theorem r2527G150 : Budget r2527Packed 2527 r2527Den 2400 16 27 := by decide +kernel
private theorem r2527G151 : Budget r2527Packed 2527 r2527Den 2416 16 19 := by decide +kernel
private theorem r2527G152 : Budget r2527Packed 2527 r2527Den 2432 16 21 := by decide +kernel
private theorem r2527G153 : Budget r2527Packed 2527 r2527Den 2448 16 14 := by decide +kernel
private theorem r2527G154 : Budget r2527Packed 2527 r2527Den 2464 16 13 := by decide +kernel
private theorem r2527G155 : Budget r2527Packed 2527 r2527Den 2480 16 35 := by decide +kernel
private theorem r2527G156 : Budget r2527Packed 2527 r2527Den 2496 16 64 := by decide +kernel
private theorem r2527G157 : Budget r2527Packed 2527 r2527Den 2512 16 98 := by decide +kernel
private theorem r2527G158 : Budget r2527Packed 2527 r2527Den 2528 16 11 := by decide +kernel
private theorem r2527G159 : Budget r2527Packed 2527 r2527Den 2544 16 44 := by decide +kernel
private theorem r2527G160 : Budget r2527Packed 2527 r2527Den 2560 16 40 := by decide +kernel
private theorem r2527G161 : Budget r2527Packed 2527 r2527Den 2576 16 22 := by decide +kernel
private theorem r2527G162 : Budget r2527Packed 2527 r2527Den 2592 16 52 := by decide +kernel
private theorem r2527G163 : Budget r2527Packed 2527 r2527Den 2608 16 63 := by decide +kernel
private theorem r2527G164 : Budget r2527Packed 2527 r2527Den 2624 16 86 := by decide +kernel
private theorem r2527G165 : Budget r2527Packed 2527 r2527Den 2640 16 95 := by decide +kernel
private theorem r2527G166 : Budget r2527Packed 2527 r2527Den 2656 16 131 := by decide +kernel
private theorem r2527G167 : Budget r2527Packed 2527 r2527Den 2672 16 216 := by decide +kernel
private theorem r2527G168 : Budget r2527Packed 2527 r2527Den 2688 16 4 := by decide +kernel
private theorem r2527G169 : Budget r2527Packed 2527 r2527Den 2704 4 0 := by decide +kernel
private theorem r2527S2304N32 : Budget r2527Packed 2527 r2527Den 2304 32 2 := @join r2527Packed 2527 r2527Den 2304 16 16 1 1 r2527G144 r2527G145
private theorem r2527S2336N32 : Budget r2527Packed 2527 r2527Den 2336 32 2 := @join r2527Packed 2527 r2527Den 2336 16 16 1 1 r2527G146 r2527G147
private theorem r2527S2368N32 : Budget r2527Packed 2527 r2527Den 2368 32 41 := @join r2527Packed 2527 r2527Den 2368 16 16 1 40 r2527G148 r2527G149
private theorem r2527S2400N32 : Budget r2527Packed 2527 r2527Den 2400 32 46 := @join r2527Packed 2527 r2527Den 2400 16 16 27 19 r2527G150 r2527G151
private theorem r2527S2432N32 : Budget r2527Packed 2527 r2527Den 2432 32 35 := @join r2527Packed 2527 r2527Den 2432 16 16 21 14 r2527G152 r2527G153
private theorem r2527S2464N32 : Budget r2527Packed 2527 r2527Den 2464 32 48 := @join r2527Packed 2527 r2527Den 2464 16 16 13 35 r2527G154 r2527G155
private theorem r2527S2496N32 : Budget r2527Packed 2527 r2527Den 2496 32 162 := @join r2527Packed 2527 r2527Den 2496 16 16 64 98 r2527G156 r2527G157
private theorem r2527S2528N32 : Budget r2527Packed 2527 r2527Den 2528 32 55 := @join r2527Packed 2527 r2527Den 2528 16 16 11 44 r2527G158 r2527G159
private theorem r2527S2560N32 : Budget r2527Packed 2527 r2527Den 2560 32 62 := @join r2527Packed 2527 r2527Den 2560 16 16 40 22 r2527G160 r2527G161
private theorem r2527S2592N32 : Budget r2527Packed 2527 r2527Den 2592 32 115 := @join r2527Packed 2527 r2527Den 2592 16 16 52 63 r2527G162 r2527G163
private theorem r2527S2624N32 : Budget r2527Packed 2527 r2527Den 2624 32 181 := @join r2527Packed 2527 r2527Den 2624 16 16 86 95 r2527G164 r2527G165
private theorem r2527S2656N32 : Budget r2527Packed 2527 r2527Den 2656 32 347 := @join r2527Packed 2527 r2527Den 2656 16 16 131 216 r2527G166 r2527G167
private theorem r2527S2688N20 : Budget r2527Packed 2527 r2527Den 2688 20 4 := @join r2527Packed 2527 r2527Den 2688 16 4 4 0 r2527G168 r2527G169
private theorem r2527S2304N64 : Budget r2527Packed 2527 r2527Den 2304 64 4 := @join r2527Packed 2527 r2527Den 2304 32 32 2 2 r2527S2304N32 r2527S2336N32
private theorem r2527S2368N64 : Budget r2527Packed 2527 r2527Den 2368 64 87 := @join r2527Packed 2527 r2527Den 2368 32 32 41 46 r2527S2368N32 r2527S2400N32
private theorem r2527S2432N64 : Budget r2527Packed 2527 r2527Den 2432 64 83 := @join r2527Packed 2527 r2527Den 2432 32 32 35 48 r2527S2432N32 r2527S2464N32
private theorem r2527S2496N64 : Budget r2527Packed 2527 r2527Den 2496 64 217 := @join r2527Packed 2527 r2527Den 2496 32 32 162 55 r2527S2496N32 r2527S2528N32
private theorem r2527S2560N64 : Budget r2527Packed 2527 r2527Den 2560 64 177 := @join r2527Packed 2527 r2527Den 2560 32 32 62 115 r2527S2560N32 r2527S2592N32
private theorem r2527S2624N64 : Budget r2527Packed 2527 r2527Den 2624 64 528 := @join r2527Packed 2527 r2527Den 2624 32 32 181 347 r2527S2624N32 r2527S2656N32
private theorem r2527S2304N128 : Budget r2527Packed 2527 r2527Den 2304 128 91 := @join r2527Packed 2527 r2527Den 2304 64 64 4 87 r2527S2304N64 r2527S2368N64
private theorem r2527S2432N128 : Budget r2527Packed 2527 r2527Den 2432 128 300 := @join r2527Packed 2527 r2527Den 2432 64 64 83 217 r2527S2432N64 r2527S2496N64
private theorem r2527S2560N128 : Budget r2527Packed 2527 r2527Den 2560 128 705 := @join r2527Packed 2527 r2527Den 2560 64 64 177 528 r2527S2560N64 r2527S2624N64
private theorem r2527S2304N256 : Budget r2527Packed 2527 r2527Den 2304 256 391 := @join r2527Packed 2527 r2527Den 2304 128 128 91 300 r2527S2304N128 r2527S2432N128
private theorem r2527S2560N148 : Budget r2527Packed 2527 r2527Den 2560 148 709 := @join r2527Packed 2527 r2527Den 2560 128 20 705 4 r2527S2560N128 r2527S2688N20
private theorem r2527S2304N404 : Budget r2527Packed 2527 r2527Den 2304 404 1100 := @join r2527Packed 2527 r2527Den 2304 256 148 391 709 r2527S2304N256 r2527S2560N148
theorem r2527Part3 : Budget r2527Packed 2527 r2527Den 2304 404 1100 := r2527S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
