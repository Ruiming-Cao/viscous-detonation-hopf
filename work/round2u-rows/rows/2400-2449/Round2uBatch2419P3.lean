import Round2uBatch2419Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2419G144 : Budget r2419Packed 2419 r2419Den 2304 16 1 := by decide +kernel
private theorem r2419G145 : Budget r2419Packed 2419 r2419Den 2320 16 1 := by decide +kernel
private theorem r2419G146 : Budget r2419Packed 2419 r2419Den 2336 16 1 := by decide +kernel
private theorem r2419G147 : Budget r2419Packed 2419 r2419Den 2352 16 1 := by decide +kernel
private theorem r2419G148 : Budget r2419Packed 2419 r2419Den 2368 16 3 := by decide +kernel
private theorem r2419G149 : Budget r2419Packed 2419 r2419Den 2384 16 42 := by decide +kernel
private theorem r2419G150 : Budget r2419Packed 2419 r2419Den 2400 16 62 := by decide +kernel
private theorem r2419G151 : Budget r2419Packed 2419 r2419Den 2416 16 18 := by decide +kernel
private theorem r2419G152 : Budget r2419Packed 2419 r2419Den 2432 16 17 := by decide +kernel
private theorem r2419G153 : Budget r2419Packed 2419 r2419Den 2448 16 13 := by decide +kernel
private theorem r2419G154 : Budget r2419Packed 2419 r2419Den 2464 16 12 := by decide +kernel
private theorem r2419G155 : Budget r2419Packed 2419 r2419Den 2480 16 13 := by decide +kernel
private theorem r2419G156 : Budget r2419Packed 2419 r2419Den 2496 16 14 := by decide +kernel
private theorem r2419G157 : Budget r2419Packed 2419 r2419Den 2512 16 16 := by decide +kernel
private theorem r2419G158 : Budget r2419Packed 2419 r2419Den 2528 16 23 := by decide +kernel
private theorem r2419G159 : Budget r2419Packed 2419 r2419Den 2544 16 28 := by decide +kernel
private theorem r2419G160 : Budget r2419Packed 2419 r2419Den 2560 16 42 := by decide +kernel
private theorem r2419G161 : Budget r2419Packed 2419 r2419Den 2576 16 38 := by decide +kernel
private theorem r2419G162 : Budget r2419Packed 2419 r2419Den 2592 16 56 := by decide +kernel
private theorem r2419G163 : Budget r2419Packed 2419 r2419Den 2608 16 125 := by decide +kernel
private theorem r2419G164 : Budget r2419Packed 2419 r2419Den 2624 16 43 := by decide +kernel
private theorem r2419G165 : Budget r2419Packed 2419 r2419Den 2640 16 126 := by decide +kernel
private theorem r2419G166 : Budget r2419Packed 2419 r2419Den 2656 16 120 := by decide +kernel
private theorem r2419G167 : Budget r2419Packed 2419 r2419Den 2672 16 157 := by decide +kernel
private theorem r2419G168 : Budget r2419Packed 2419 r2419Den 2688 16 6 := by decide +kernel
private theorem r2419G169 : Budget r2419Packed 2419 r2419Den 2704 4 0 := by decide +kernel
private theorem r2419S2304N32 : Budget r2419Packed 2419 r2419Den 2304 32 2 := @join r2419Packed 2419 r2419Den 2304 16 16 1 1 r2419G144 r2419G145
private theorem r2419S2336N32 : Budget r2419Packed 2419 r2419Den 2336 32 2 := @join r2419Packed 2419 r2419Den 2336 16 16 1 1 r2419G146 r2419G147
private theorem r2419S2368N32 : Budget r2419Packed 2419 r2419Den 2368 32 45 := @join r2419Packed 2419 r2419Den 2368 16 16 3 42 r2419G148 r2419G149
private theorem r2419S2400N32 : Budget r2419Packed 2419 r2419Den 2400 32 80 := @join r2419Packed 2419 r2419Den 2400 16 16 62 18 r2419G150 r2419G151
private theorem r2419S2432N32 : Budget r2419Packed 2419 r2419Den 2432 32 30 := @join r2419Packed 2419 r2419Den 2432 16 16 17 13 r2419G152 r2419G153
private theorem r2419S2464N32 : Budget r2419Packed 2419 r2419Den 2464 32 25 := @join r2419Packed 2419 r2419Den 2464 16 16 12 13 r2419G154 r2419G155
private theorem r2419S2496N32 : Budget r2419Packed 2419 r2419Den 2496 32 30 := @join r2419Packed 2419 r2419Den 2496 16 16 14 16 r2419G156 r2419G157
private theorem r2419S2528N32 : Budget r2419Packed 2419 r2419Den 2528 32 51 := @join r2419Packed 2419 r2419Den 2528 16 16 23 28 r2419G158 r2419G159
private theorem r2419S2560N32 : Budget r2419Packed 2419 r2419Den 2560 32 80 := @join r2419Packed 2419 r2419Den 2560 16 16 42 38 r2419G160 r2419G161
private theorem r2419S2592N32 : Budget r2419Packed 2419 r2419Den 2592 32 181 := @join r2419Packed 2419 r2419Den 2592 16 16 56 125 r2419G162 r2419G163
private theorem r2419S2624N32 : Budget r2419Packed 2419 r2419Den 2624 32 169 := @join r2419Packed 2419 r2419Den 2624 16 16 43 126 r2419G164 r2419G165
private theorem r2419S2656N32 : Budget r2419Packed 2419 r2419Den 2656 32 277 := @join r2419Packed 2419 r2419Den 2656 16 16 120 157 r2419G166 r2419G167
private theorem r2419S2688N20 : Budget r2419Packed 2419 r2419Den 2688 20 6 := @join r2419Packed 2419 r2419Den 2688 16 4 6 0 r2419G168 r2419G169
private theorem r2419S2304N64 : Budget r2419Packed 2419 r2419Den 2304 64 4 := @join r2419Packed 2419 r2419Den 2304 32 32 2 2 r2419S2304N32 r2419S2336N32
private theorem r2419S2368N64 : Budget r2419Packed 2419 r2419Den 2368 64 125 := @join r2419Packed 2419 r2419Den 2368 32 32 45 80 r2419S2368N32 r2419S2400N32
private theorem r2419S2432N64 : Budget r2419Packed 2419 r2419Den 2432 64 55 := @join r2419Packed 2419 r2419Den 2432 32 32 30 25 r2419S2432N32 r2419S2464N32
private theorem r2419S2496N64 : Budget r2419Packed 2419 r2419Den 2496 64 81 := @join r2419Packed 2419 r2419Den 2496 32 32 30 51 r2419S2496N32 r2419S2528N32
private theorem r2419S2560N64 : Budget r2419Packed 2419 r2419Den 2560 64 261 := @join r2419Packed 2419 r2419Den 2560 32 32 80 181 r2419S2560N32 r2419S2592N32
private theorem r2419S2624N64 : Budget r2419Packed 2419 r2419Den 2624 64 446 := @join r2419Packed 2419 r2419Den 2624 32 32 169 277 r2419S2624N32 r2419S2656N32
private theorem r2419S2304N128 : Budget r2419Packed 2419 r2419Den 2304 128 129 := @join r2419Packed 2419 r2419Den 2304 64 64 4 125 r2419S2304N64 r2419S2368N64
private theorem r2419S2432N128 : Budget r2419Packed 2419 r2419Den 2432 128 136 := @join r2419Packed 2419 r2419Den 2432 64 64 55 81 r2419S2432N64 r2419S2496N64
private theorem r2419S2560N128 : Budget r2419Packed 2419 r2419Den 2560 128 707 := @join r2419Packed 2419 r2419Den 2560 64 64 261 446 r2419S2560N64 r2419S2624N64
private theorem r2419S2304N256 : Budget r2419Packed 2419 r2419Den 2304 256 265 := @join r2419Packed 2419 r2419Den 2304 128 128 129 136 r2419S2304N128 r2419S2432N128
private theorem r2419S2560N148 : Budget r2419Packed 2419 r2419Den 2560 148 713 := @join r2419Packed 2419 r2419Den 2560 128 20 707 6 r2419S2560N128 r2419S2688N20
private theorem r2419S2304N404 : Budget r2419Packed 2419 r2419Den 2304 404 978 := @join r2419Packed 2419 r2419Den 2304 256 148 265 713 r2419S2304N256 r2419S2560N148
theorem r2419Part3 : Budget r2419Packed 2419 r2419Den 2304 404 978 := r2419S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
