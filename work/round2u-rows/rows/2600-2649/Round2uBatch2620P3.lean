import Round2uBatch2620Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2620G144 : Budget r2620Packed 2620 r2620Den 2304 16 1 := by decide +kernel
private theorem r2620G145 : Budget r2620Packed 2620 r2620Den 2320 16 1 := by decide +kernel
private theorem r2620G146 : Budget r2620Packed 2620 r2620Den 2336 16 1 := by decide +kernel
private theorem r2620G147 : Budget r2620Packed 2620 r2620Den 2352 16 1 := by decide +kernel
private theorem r2620G148 : Budget r2620Packed 2620 r2620Den 2368 16 1 := by decide +kernel
private theorem r2620G149 : Budget r2620Packed 2620 r2620Den 2384 16 24 := by decide +kernel
private theorem r2620G150 : Budget r2620Packed 2620 r2620Den 2400 16 11 := by decide +kernel
private theorem r2620G151 : Budget r2620Packed 2620 r2620Den 2416 16 13 := by decide +kernel
private theorem r2620G152 : Budget r2620Packed 2620 r2620Den 2432 16 8 := by decide +kernel
private theorem r2620G153 : Budget r2620Packed 2620 r2620Den 2448 16 7 := by decide +kernel
private theorem r2620G154 : Budget r2620Packed 2620 r2620Den 2464 16 9 := by decide +kernel
private theorem r2620G155 : Budget r2620Packed 2620 r2620Den 2480 16 9 := by decide +kernel
private theorem r2620G156 : Budget r2620Packed 2620 r2620Den 2496 16 9 := by decide +kernel
private theorem r2620G157 : Budget r2620Packed 2620 r2620Den 2512 16 7 := by decide +kernel
private theorem r2620G158 : Budget r2620Packed 2620 r2620Den 2528 16 16 := by decide +kernel
private theorem r2620G159 : Budget r2620Packed 2620 r2620Den 2544 16 28 := by decide +kernel
private theorem r2620G160 : Budget r2620Packed 2620 r2620Den 2560 16 19 := by decide +kernel
private theorem r2620G161 : Budget r2620Packed 2620 r2620Den 2576 16 17 := by decide +kernel
private theorem r2620G162 : Budget r2620Packed 2620 r2620Den 2592 16 34 := by decide +kernel
private theorem r2620G163 : Budget r2620Packed 2620 r2620Den 2608 16 29 := by decide +kernel
private theorem r2620G164 : Budget r2620Packed 2620 r2620Den 2624 16 42 := by decide +kernel
private theorem r2620G165 : Budget r2620Packed 2620 r2620Den 2640 16 64 := by decide +kernel
private theorem r2620G166 : Budget r2620Packed 2620 r2620Den 2656 16 56 := by decide +kernel
private theorem r2620G167 : Budget r2620Packed 2620 r2620Den 2672 16 44 := by decide +kernel
private theorem r2620G168 : Budget r2620Packed 2620 r2620Den 2688 16 2 := by decide +kernel
private theorem r2620G169 : Budget r2620Packed 2620 r2620Den 2704 4 0 := by decide +kernel
private theorem r2620S2304N32 : Budget r2620Packed 2620 r2620Den 2304 32 2 := @join r2620Packed 2620 r2620Den 2304 16 16 1 1 r2620G144 r2620G145
private theorem r2620S2336N32 : Budget r2620Packed 2620 r2620Den 2336 32 2 := @join r2620Packed 2620 r2620Den 2336 16 16 1 1 r2620G146 r2620G147
private theorem r2620S2368N32 : Budget r2620Packed 2620 r2620Den 2368 32 25 := @join r2620Packed 2620 r2620Den 2368 16 16 1 24 r2620G148 r2620G149
private theorem r2620S2400N32 : Budget r2620Packed 2620 r2620Den 2400 32 24 := @join r2620Packed 2620 r2620Den 2400 16 16 11 13 r2620G150 r2620G151
private theorem r2620S2432N32 : Budget r2620Packed 2620 r2620Den 2432 32 15 := @join r2620Packed 2620 r2620Den 2432 16 16 8 7 r2620G152 r2620G153
private theorem r2620S2464N32 : Budget r2620Packed 2620 r2620Den 2464 32 18 := @join r2620Packed 2620 r2620Den 2464 16 16 9 9 r2620G154 r2620G155
private theorem r2620S2496N32 : Budget r2620Packed 2620 r2620Den 2496 32 16 := @join r2620Packed 2620 r2620Den 2496 16 16 9 7 r2620G156 r2620G157
private theorem r2620S2528N32 : Budget r2620Packed 2620 r2620Den 2528 32 44 := @join r2620Packed 2620 r2620Den 2528 16 16 16 28 r2620G158 r2620G159
private theorem r2620S2560N32 : Budget r2620Packed 2620 r2620Den 2560 32 36 := @join r2620Packed 2620 r2620Den 2560 16 16 19 17 r2620G160 r2620G161
private theorem r2620S2592N32 : Budget r2620Packed 2620 r2620Den 2592 32 63 := @join r2620Packed 2620 r2620Den 2592 16 16 34 29 r2620G162 r2620G163
private theorem r2620S2624N32 : Budget r2620Packed 2620 r2620Den 2624 32 106 := @join r2620Packed 2620 r2620Den 2624 16 16 42 64 r2620G164 r2620G165
private theorem r2620S2656N32 : Budget r2620Packed 2620 r2620Den 2656 32 100 := @join r2620Packed 2620 r2620Den 2656 16 16 56 44 r2620G166 r2620G167
private theorem r2620S2688N20 : Budget r2620Packed 2620 r2620Den 2688 20 2 := @join r2620Packed 2620 r2620Den 2688 16 4 2 0 r2620G168 r2620G169
private theorem r2620S2304N64 : Budget r2620Packed 2620 r2620Den 2304 64 4 := @join r2620Packed 2620 r2620Den 2304 32 32 2 2 r2620S2304N32 r2620S2336N32
private theorem r2620S2368N64 : Budget r2620Packed 2620 r2620Den 2368 64 49 := @join r2620Packed 2620 r2620Den 2368 32 32 25 24 r2620S2368N32 r2620S2400N32
private theorem r2620S2432N64 : Budget r2620Packed 2620 r2620Den 2432 64 33 := @join r2620Packed 2620 r2620Den 2432 32 32 15 18 r2620S2432N32 r2620S2464N32
private theorem r2620S2496N64 : Budget r2620Packed 2620 r2620Den 2496 64 60 := @join r2620Packed 2620 r2620Den 2496 32 32 16 44 r2620S2496N32 r2620S2528N32
private theorem r2620S2560N64 : Budget r2620Packed 2620 r2620Den 2560 64 99 := @join r2620Packed 2620 r2620Den 2560 32 32 36 63 r2620S2560N32 r2620S2592N32
private theorem r2620S2624N64 : Budget r2620Packed 2620 r2620Den 2624 64 206 := @join r2620Packed 2620 r2620Den 2624 32 32 106 100 r2620S2624N32 r2620S2656N32
private theorem r2620S2304N128 : Budget r2620Packed 2620 r2620Den 2304 128 53 := @join r2620Packed 2620 r2620Den 2304 64 64 4 49 r2620S2304N64 r2620S2368N64
private theorem r2620S2432N128 : Budget r2620Packed 2620 r2620Den 2432 128 93 := @join r2620Packed 2620 r2620Den 2432 64 64 33 60 r2620S2432N64 r2620S2496N64
private theorem r2620S2560N128 : Budget r2620Packed 2620 r2620Den 2560 128 305 := @join r2620Packed 2620 r2620Den 2560 64 64 99 206 r2620S2560N64 r2620S2624N64
private theorem r2620S2304N256 : Budget r2620Packed 2620 r2620Den 2304 256 146 := @join r2620Packed 2620 r2620Den 2304 128 128 53 93 r2620S2304N128 r2620S2432N128
private theorem r2620S2560N148 : Budget r2620Packed 2620 r2620Den 2560 148 307 := @join r2620Packed 2620 r2620Den 2560 128 20 305 2 r2620S2560N128 r2620S2688N20
private theorem r2620S2304N404 : Budget r2620Packed 2620 r2620Den 2304 404 453 := @join r2620Packed 2620 r2620Den 2304 256 148 146 307 r2620S2304N256 r2620S2560N148
theorem r2620Part3 : Budget r2620Packed 2620 r2620Den 2304 404 453 := r2620S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
