import Round2uBatch1476Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1476G144 : Budget r1476Packed 1476 r1476Den 2304 16 1 := by decide +kernel
private theorem r1476G145 : Budget r1476Packed 1476 r1476Den 2320 16 1 := by decide +kernel
private theorem r1476G146 : Budget r1476Packed 1476 r1476Den 2336 16 1 := by decide +kernel
private theorem r1476G147 : Budget r1476Packed 1476 r1476Den 2352 16 1 := by decide +kernel
private theorem r1476G148 : Budget r1476Packed 1476 r1476Den 2368 16 1 := by decide +kernel
private theorem r1476G149 : Budget r1476Packed 1476 r1476Den 2384 16 1 := by decide +kernel
private theorem r1476G150 : Budget r1476Packed 1476 r1476Den 2400 16 1 := by decide +kernel
private theorem r1476G151 : Budget r1476Packed 1476 r1476Den 2416 16 1 := by decide +kernel
private theorem r1476G152 : Budget r1476Packed 1476 r1476Den 2432 16 1 := by decide +kernel
private theorem r1476G153 : Budget r1476Packed 1476 r1476Den 2448 16 1 := by decide +kernel
private theorem r1476G154 : Budget r1476Packed 1476 r1476Den 2464 16 1 := by decide +kernel
private theorem r1476G155 : Budget r1476Packed 1476 r1476Den 2480 16 1 := by decide +kernel
private theorem r1476G156 : Budget r1476Packed 1476 r1476Den 2496 16 1 := by decide +kernel
private theorem r1476G157 : Budget r1476Packed 1476 r1476Den 2512 16 1 := by decide +kernel
private theorem r1476G158 : Budget r1476Packed 1476 r1476Den 2528 16 1 := by decide +kernel
private theorem r1476G159 : Budget r1476Packed 1476 r1476Den 2544 16 1 := by decide +kernel
private theorem r1476G160 : Budget r1476Packed 1476 r1476Den 2560 16 1 := by decide +kernel
private theorem r1476G161 : Budget r1476Packed 1476 r1476Den 2576 16 1 := by decide +kernel
private theorem r1476G162 : Budget r1476Packed 1476 r1476Den 2592 16 1 := by decide +kernel
private theorem r1476G163 : Budget r1476Packed 1476 r1476Den 2608 16 1 := by decide +kernel
private theorem r1476G164 : Budget r1476Packed 1476 r1476Den 2624 16 1 := by decide +kernel
private theorem r1476G165 : Budget r1476Packed 1476 r1476Den 2640 16 1 := by decide +kernel
private theorem r1476G166 : Budget r1476Packed 1476 r1476Den 2656 16 1 := by decide +kernel
private theorem r1476G167 : Budget r1476Packed 1476 r1476Den 2672 16 1 := by decide +kernel
private theorem r1476G168 : Budget r1476Packed 1476 r1476Den 2688 16 1 := by decide +kernel
private theorem r1476G169 : Budget r1476Packed 1476 r1476Den 2704 4 0 := by decide +kernel
private theorem r1476S2304N32 : Budget r1476Packed 1476 r1476Den 2304 32 2 := @join r1476Packed 1476 r1476Den 2304 16 16 1 1 r1476G144 r1476G145
private theorem r1476S2336N32 : Budget r1476Packed 1476 r1476Den 2336 32 2 := @join r1476Packed 1476 r1476Den 2336 16 16 1 1 r1476G146 r1476G147
private theorem r1476S2368N32 : Budget r1476Packed 1476 r1476Den 2368 32 2 := @join r1476Packed 1476 r1476Den 2368 16 16 1 1 r1476G148 r1476G149
private theorem r1476S2400N32 : Budget r1476Packed 1476 r1476Den 2400 32 2 := @join r1476Packed 1476 r1476Den 2400 16 16 1 1 r1476G150 r1476G151
private theorem r1476S2432N32 : Budget r1476Packed 1476 r1476Den 2432 32 2 := @join r1476Packed 1476 r1476Den 2432 16 16 1 1 r1476G152 r1476G153
private theorem r1476S2464N32 : Budget r1476Packed 1476 r1476Den 2464 32 2 := @join r1476Packed 1476 r1476Den 2464 16 16 1 1 r1476G154 r1476G155
private theorem r1476S2496N32 : Budget r1476Packed 1476 r1476Den 2496 32 2 := @join r1476Packed 1476 r1476Den 2496 16 16 1 1 r1476G156 r1476G157
private theorem r1476S2528N32 : Budget r1476Packed 1476 r1476Den 2528 32 2 := @join r1476Packed 1476 r1476Den 2528 16 16 1 1 r1476G158 r1476G159
private theorem r1476S2560N32 : Budget r1476Packed 1476 r1476Den 2560 32 2 := @join r1476Packed 1476 r1476Den 2560 16 16 1 1 r1476G160 r1476G161
private theorem r1476S2592N32 : Budget r1476Packed 1476 r1476Den 2592 32 2 := @join r1476Packed 1476 r1476Den 2592 16 16 1 1 r1476G162 r1476G163
private theorem r1476S2624N32 : Budget r1476Packed 1476 r1476Den 2624 32 2 := @join r1476Packed 1476 r1476Den 2624 16 16 1 1 r1476G164 r1476G165
private theorem r1476S2656N32 : Budget r1476Packed 1476 r1476Den 2656 32 2 := @join r1476Packed 1476 r1476Den 2656 16 16 1 1 r1476G166 r1476G167
private theorem r1476S2688N20 : Budget r1476Packed 1476 r1476Den 2688 20 1 := @join r1476Packed 1476 r1476Den 2688 16 4 1 0 r1476G168 r1476G169
private theorem r1476S2304N64 : Budget r1476Packed 1476 r1476Den 2304 64 4 := @join r1476Packed 1476 r1476Den 2304 32 32 2 2 r1476S2304N32 r1476S2336N32
private theorem r1476S2368N64 : Budget r1476Packed 1476 r1476Den 2368 64 4 := @join r1476Packed 1476 r1476Den 2368 32 32 2 2 r1476S2368N32 r1476S2400N32
private theorem r1476S2432N64 : Budget r1476Packed 1476 r1476Den 2432 64 4 := @join r1476Packed 1476 r1476Den 2432 32 32 2 2 r1476S2432N32 r1476S2464N32
private theorem r1476S2496N64 : Budget r1476Packed 1476 r1476Den 2496 64 4 := @join r1476Packed 1476 r1476Den 2496 32 32 2 2 r1476S2496N32 r1476S2528N32
private theorem r1476S2560N64 : Budget r1476Packed 1476 r1476Den 2560 64 4 := @join r1476Packed 1476 r1476Den 2560 32 32 2 2 r1476S2560N32 r1476S2592N32
private theorem r1476S2624N64 : Budget r1476Packed 1476 r1476Den 2624 64 4 := @join r1476Packed 1476 r1476Den 2624 32 32 2 2 r1476S2624N32 r1476S2656N32
private theorem r1476S2304N128 : Budget r1476Packed 1476 r1476Den 2304 128 8 := @join r1476Packed 1476 r1476Den 2304 64 64 4 4 r1476S2304N64 r1476S2368N64
private theorem r1476S2432N128 : Budget r1476Packed 1476 r1476Den 2432 128 8 := @join r1476Packed 1476 r1476Den 2432 64 64 4 4 r1476S2432N64 r1476S2496N64
private theorem r1476S2560N128 : Budget r1476Packed 1476 r1476Den 2560 128 8 := @join r1476Packed 1476 r1476Den 2560 64 64 4 4 r1476S2560N64 r1476S2624N64
private theorem r1476S2304N256 : Budget r1476Packed 1476 r1476Den 2304 256 16 := @join r1476Packed 1476 r1476Den 2304 128 128 8 8 r1476S2304N128 r1476S2432N128
private theorem r1476S2560N148 : Budget r1476Packed 1476 r1476Den 2560 148 9 := @join r1476Packed 1476 r1476Den 2560 128 20 8 1 r1476S2560N128 r1476S2688N20
private theorem r1476S2304N404 : Budget r1476Packed 1476 r1476Den 2304 404 25 := @join r1476Packed 1476 r1476Den 2304 256 148 16 9 r1476S2304N256 r1476S2560N148
theorem r1476Part3 : Budget r1476Packed 1476 r1476Den 2304 404 25 := r1476S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
