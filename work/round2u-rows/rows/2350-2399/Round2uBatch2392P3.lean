import Round2uBatch2392Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2392G144 : Budget r2392Packed 2392 r2392Den 2304 16 1 := by decide +kernel
private theorem r2392G145 : Budget r2392Packed 2392 r2392Den 2320 16 1 := by decide +kernel
private theorem r2392G146 : Budget r2392Packed 2392 r2392Den 2336 16 1 := by decide +kernel
private theorem r2392G147 : Budget r2392Packed 2392 r2392Den 2352 16 1 := by decide +kernel
private theorem r2392G148 : Budget r2392Packed 2392 r2392Den 2368 16 2 := by decide +kernel
private theorem r2392G149 : Budget r2392Packed 2392 r2392Den 2384 16 11 := by decide +kernel
private theorem r2392G150 : Budget r2392Packed 2392 r2392Den 2400 16 8 := by decide +kernel
private theorem r2392G151 : Budget r2392Packed 2392 r2392Den 2416 16 15 := by decide +kernel
private theorem r2392G152 : Budget r2392Packed 2392 r2392Den 2432 16 9 := by decide +kernel
private theorem r2392G153 : Budget r2392Packed 2392 r2392Den 2448 16 6 := by decide +kernel
private theorem r2392G154 : Budget r2392Packed 2392 r2392Den 2464 16 7 := by decide +kernel
private theorem r2392G155 : Budget r2392Packed 2392 r2392Den 2480 16 10 := by decide +kernel
private theorem r2392G156 : Budget r2392Packed 2392 r2392Den 2496 16 7 := by decide +kernel
private theorem r2392G157 : Budget r2392Packed 2392 r2392Den 2512 16 7 := by decide +kernel
private theorem r2392G158 : Budget r2392Packed 2392 r2392Den 2528 16 7 := by decide +kernel
private theorem r2392G159 : Budget r2392Packed 2392 r2392Den 2544 16 9 := by decide +kernel
private theorem r2392G160 : Budget r2392Packed 2392 r2392Den 2560 16 11 := by decide +kernel
private theorem r2392G161 : Budget r2392Packed 2392 r2392Den 2576 16 24 := by decide +kernel
private theorem r2392G162 : Budget r2392Packed 2392 r2392Den 2592 16 28 := by decide +kernel
private theorem r2392G163 : Budget r2392Packed 2392 r2392Den 2608 16 35 := by decide +kernel
private theorem r2392G164 : Budget r2392Packed 2392 r2392Den 2624 16 29 := by decide +kernel
private theorem r2392G165 : Budget r2392Packed 2392 r2392Den 2640 16 81 := by decide +kernel
private theorem r2392G166 : Budget r2392Packed 2392 r2392Den 2656 16 55 := by decide +kernel
private theorem r2392G167 : Budget r2392Packed 2392 r2392Den 2672 16 34 := by decide +kernel
private theorem r2392G168 : Budget r2392Packed 2392 r2392Den 2688 16 2 := by decide +kernel
private theorem r2392G169 : Budget r2392Packed 2392 r2392Den 2704 4 0 := by decide +kernel
private theorem r2392S2304N32 : Budget r2392Packed 2392 r2392Den 2304 32 2 := @join r2392Packed 2392 r2392Den 2304 16 16 1 1 r2392G144 r2392G145
private theorem r2392S2336N32 : Budget r2392Packed 2392 r2392Den 2336 32 2 := @join r2392Packed 2392 r2392Den 2336 16 16 1 1 r2392G146 r2392G147
private theorem r2392S2368N32 : Budget r2392Packed 2392 r2392Den 2368 32 13 := @join r2392Packed 2392 r2392Den 2368 16 16 2 11 r2392G148 r2392G149
private theorem r2392S2400N32 : Budget r2392Packed 2392 r2392Den 2400 32 23 := @join r2392Packed 2392 r2392Den 2400 16 16 8 15 r2392G150 r2392G151
private theorem r2392S2432N32 : Budget r2392Packed 2392 r2392Den 2432 32 15 := @join r2392Packed 2392 r2392Den 2432 16 16 9 6 r2392G152 r2392G153
private theorem r2392S2464N32 : Budget r2392Packed 2392 r2392Den 2464 32 17 := @join r2392Packed 2392 r2392Den 2464 16 16 7 10 r2392G154 r2392G155
private theorem r2392S2496N32 : Budget r2392Packed 2392 r2392Den 2496 32 14 := @join r2392Packed 2392 r2392Den 2496 16 16 7 7 r2392G156 r2392G157
private theorem r2392S2528N32 : Budget r2392Packed 2392 r2392Den 2528 32 16 := @join r2392Packed 2392 r2392Den 2528 16 16 7 9 r2392G158 r2392G159
private theorem r2392S2560N32 : Budget r2392Packed 2392 r2392Den 2560 32 35 := @join r2392Packed 2392 r2392Den 2560 16 16 11 24 r2392G160 r2392G161
private theorem r2392S2592N32 : Budget r2392Packed 2392 r2392Den 2592 32 63 := @join r2392Packed 2392 r2392Den 2592 16 16 28 35 r2392G162 r2392G163
private theorem r2392S2624N32 : Budget r2392Packed 2392 r2392Den 2624 32 110 := @join r2392Packed 2392 r2392Den 2624 16 16 29 81 r2392G164 r2392G165
private theorem r2392S2656N32 : Budget r2392Packed 2392 r2392Den 2656 32 89 := @join r2392Packed 2392 r2392Den 2656 16 16 55 34 r2392G166 r2392G167
private theorem r2392S2688N20 : Budget r2392Packed 2392 r2392Den 2688 20 2 := @join r2392Packed 2392 r2392Den 2688 16 4 2 0 r2392G168 r2392G169
private theorem r2392S2304N64 : Budget r2392Packed 2392 r2392Den 2304 64 4 := @join r2392Packed 2392 r2392Den 2304 32 32 2 2 r2392S2304N32 r2392S2336N32
private theorem r2392S2368N64 : Budget r2392Packed 2392 r2392Den 2368 64 36 := @join r2392Packed 2392 r2392Den 2368 32 32 13 23 r2392S2368N32 r2392S2400N32
private theorem r2392S2432N64 : Budget r2392Packed 2392 r2392Den 2432 64 32 := @join r2392Packed 2392 r2392Den 2432 32 32 15 17 r2392S2432N32 r2392S2464N32
private theorem r2392S2496N64 : Budget r2392Packed 2392 r2392Den 2496 64 30 := @join r2392Packed 2392 r2392Den 2496 32 32 14 16 r2392S2496N32 r2392S2528N32
private theorem r2392S2560N64 : Budget r2392Packed 2392 r2392Den 2560 64 98 := @join r2392Packed 2392 r2392Den 2560 32 32 35 63 r2392S2560N32 r2392S2592N32
private theorem r2392S2624N64 : Budget r2392Packed 2392 r2392Den 2624 64 199 := @join r2392Packed 2392 r2392Den 2624 32 32 110 89 r2392S2624N32 r2392S2656N32
private theorem r2392S2304N128 : Budget r2392Packed 2392 r2392Den 2304 128 40 := @join r2392Packed 2392 r2392Den 2304 64 64 4 36 r2392S2304N64 r2392S2368N64
private theorem r2392S2432N128 : Budget r2392Packed 2392 r2392Den 2432 128 62 := @join r2392Packed 2392 r2392Den 2432 64 64 32 30 r2392S2432N64 r2392S2496N64
private theorem r2392S2560N128 : Budget r2392Packed 2392 r2392Den 2560 128 297 := @join r2392Packed 2392 r2392Den 2560 64 64 98 199 r2392S2560N64 r2392S2624N64
private theorem r2392S2304N256 : Budget r2392Packed 2392 r2392Den 2304 256 102 := @join r2392Packed 2392 r2392Den 2304 128 128 40 62 r2392S2304N128 r2392S2432N128
private theorem r2392S2560N148 : Budget r2392Packed 2392 r2392Den 2560 148 299 := @join r2392Packed 2392 r2392Den 2560 128 20 297 2 r2392S2560N128 r2392S2688N20
private theorem r2392S2304N404 : Budget r2392Packed 2392 r2392Den 2304 404 401 := @join r2392Packed 2392 r2392Den 2304 256 148 102 299 r2392S2304N256 r2392S2560N148
theorem r2392Part3 : Budget r2392Packed 2392 r2392Den 2304 404 401 := r2392S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
