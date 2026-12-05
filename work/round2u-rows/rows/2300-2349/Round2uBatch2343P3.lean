import Round2uBatch2343Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2343G144 : Budget r2343Packed 2343 r2343Den 2304 16 3 := by decide +kernel
private theorem r2343G145 : Budget r2343Packed 2343 r2343Den 2320 16 14 := by decide +kernel
private theorem r2343G146 : Budget r2343Packed 2343 r2343Den 2336 16 20 := by decide +kernel
private theorem r2343G147 : Budget r2343Packed 2343 r2343Den 2352 16 8 := by decide +kernel
private theorem r2343G148 : Budget r2343Packed 2343 r2343Den 2368 16 8 := by decide +kernel
private theorem r2343G149 : Budget r2343Packed 2343 r2343Den 2384 16 7 := by decide +kernel
private theorem r2343G150 : Budget r2343Packed 2343 r2343Den 2400 16 6 := by decide +kernel
private theorem r2343G151 : Budget r2343Packed 2343 r2343Den 2416 16 3 := by decide +kernel
private theorem r2343G152 : Budget r2343Packed 2343 r2343Den 2432 16 4 := by decide +kernel
private theorem r2343G153 : Budget r2343Packed 2343 r2343Den 2448 16 4 := by decide +kernel
private theorem r2343G154 : Budget r2343Packed 2343 r2343Den 2464 16 3 := by decide +kernel
private theorem r2343G155 : Budget r2343Packed 2343 r2343Den 2480 16 3 := by decide +kernel
private theorem r2343G156 : Budget r2343Packed 2343 r2343Den 2496 16 3 := by decide +kernel
private theorem r2343G157 : Budget r2343Packed 2343 r2343Den 2512 16 3 := by decide +kernel
private theorem r2343G158 : Budget r2343Packed 2343 r2343Den 2528 16 3 := by decide +kernel
private theorem r2343G159 : Budget r2343Packed 2343 r2343Den 2544 16 6 := by decide +kernel
private theorem r2343G160 : Budget r2343Packed 2343 r2343Den 2560 16 4 := by decide +kernel
private theorem r2343G161 : Budget r2343Packed 2343 r2343Den 2576 16 6 := by decide +kernel
private theorem r2343G162 : Budget r2343Packed 2343 r2343Den 2592 16 11 := by decide +kernel
private theorem r2343G163 : Budget r2343Packed 2343 r2343Den 2608 16 6 := by decide +kernel
private theorem r2343G164 : Budget r2343Packed 2343 r2343Den 2624 16 16 := by decide +kernel
private theorem r2343G165 : Budget r2343Packed 2343 r2343Den 2640 16 23 := by decide +kernel
private theorem r2343G166 : Budget r2343Packed 2343 r2343Den 2656 16 27 := by decide +kernel
private theorem r2343G167 : Budget r2343Packed 2343 r2343Den 2672 16 23 := by decide +kernel
private theorem r2343G168 : Budget r2343Packed 2343 r2343Den 2688 16 1 := by decide +kernel
private theorem r2343G169 : Budget r2343Packed 2343 r2343Den 2704 4 0 := by decide +kernel
private theorem r2343S2304N32 : Budget r2343Packed 2343 r2343Den 2304 32 17 := @join r2343Packed 2343 r2343Den 2304 16 16 3 14 r2343G144 r2343G145
private theorem r2343S2336N32 : Budget r2343Packed 2343 r2343Den 2336 32 28 := @join r2343Packed 2343 r2343Den 2336 16 16 20 8 r2343G146 r2343G147
private theorem r2343S2368N32 : Budget r2343Packed 2343 r2343Den 2368 32 15 := @join r2343Packed 2343 r2343Den 2368 16 16 8 7 r2343G148 r2343G149
private theorem r2343S2400N32 : Budget r2343Packed 2343 r2343Den 2400 32 9 := @join r2343Packed 2343 r2343Den 2400 16 16 6 3 r2343G150 r2343G151
private theorem r2343S2432N32 : Budget r2343Packed 2343 r2343Den 2432 32 8 := @join r2343Packed 2343 r2343Den 2432 16 16 4 4 r2343G152 r2343G153
private theorem r2343S2464N32 : Budget r2343Packed 2343 r2343Den 2464 32 6 := @join r2343Packed 2343 r2343Den 2464 16 16 3 3 r2343G154 r2343G155
private theorem r2343S2496N32 : Budget r2343Packed 2343 r2343Den 2496 32 6 := @join r2343Packed 2343 r2343Den 2496 16 16 3 3 r2343G156 r2343G157
private theorem r2343S2528N32 : Budget r2343Packed 2343 r2343Den 2528 32 9 := @join r2343Packed 2343 r2343Den 2528 16 16 3 6 r2343G158 r2343G159
private theorem r2343S2560N32 : Budget r2343Packed 2343 r2343Den 2560 32 10 := @join r2343Packed 2343 r2343Den 2560 16 16 4 6 r2343G160 r2343G161
private theorem r2343S2592N32 : Budget r2343Packed 2343 r2343Den 2592 32 17 := @join r2343Packed 2343 r2343Den 2592 16 16 11 6 r2343G162 r2343G163
private theorem r2343S2624N32 : Budget r2343Packed 2343 r2343Den 2624 32 39 := @join r2343Packed 2343 r2343Den 2624 16 16 16 23 r2343G164 r2343G165
private theorem r2343S2656N32 : Budget r2343Packed 2343 r2343Den 2656 32 50 := @join r2343Packed 2343 r2343Den 2656 16 16 27 23 r2343G166 r2343G167
private theorem r2343S2688N20 : Budget r2343Packed 2343 r2343Den 2688 20 1 := @join r2343Packed 2343 r2343Den 2688 16 4 1 0 r2343G168 r2343G169
private theorem r2343S2304N64 : Budget r2343Packed 2343 r2343Den 2304 64 45 := @join r2343Packed 2343 r2343Den 2304 32 32 17 28 r2343S2304N32 r2343S2336N32
private theorem r2343S2368N64 : Budget r2343Packed 2343 r2343Den 2368 64 24 := @join r2343Packed 2343 r2343Den 2368 32 32 15 9 r2343S2368N32 r2343S2400N32
private theorem r2343S2432N64 : Budget r2343Packed 2343 r2343Den 2432 64 14 := @join r2343Packed 2343 r2343Den 2432 32 32 8 6 r2343S2432N32 r2343S2464N32
private theorem r2343S2496N64 : Budget r2343Packed 2343 r2343Den 2496 64 15 := @join r2343Packed 2343 r2343Den 2496 32 32 6 9 r2343S2496N32 r2343S2528N32
private theorem r2343S2560N64 : Budget r2343Packed 2343 r2343Den 2560 64 27 := @join r2343Packed 2343 r2343Den 2560 32 32 10 17 r2343S2560N32 r2343S2592N32
private theorem r2343S2624N64 : Budget r2343Packed 2343 r2343Den 2624 64 89 := @join r2343Packed 2343 r2343Den 2624 32 32 39 50 r2343S2624N32 r2343S2656N32
private theorem r2343S2304N128 : Budget r2343Packed 2343 r2343Den 2304 128 69 := @join r2343Packed 2343 r2343Den 2304 64 64 45 24 r2343S2304N64 r2343S2368N64
private theorem r2343S2432N128 : Budget r2343Packed 2343 r2343Den 2432 128 29 := @join r2343Packed 2343 r2343Den 2432 64 64 14 15 r2343S2432N64 r2343S2496N64
private theorem r2343S2560N128 : Budget r2343Packed 2343 r2343Den 2560 128 116 := @join r2343Packed 2343 r2343Den 2560 64 64 27 89 r2343S2560N64 r2343S2624N64
private theorem r2343S2304N256 : Budget r2343Packed 2343 r2343Den 2304 256 98 := @join r2343Packed 2343 r2343Den 2304 128 128 69 29 r2343S2304N128 r2343S2432N128
private theorem r2343S2560N148 : Budget r2343Packed 2343 r2343Den 2560 148 117 := @join r2343Packed 2343 r2343Den 2560 128 20 116 1 r2343S2560N128 r2343S2688N20
private theorem r2343S2304N404 : Budget r2343Packed 2343 r2343Den 2304 404 215 := @join r2343Packed 2343 r2343Den 2304 256 148 98 117 r2343S2304N256 r2343S2560N148
theorem r2343Part3 : Budget r2343Packed 2343 r2343Den 2304 404 215 := r2343S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
