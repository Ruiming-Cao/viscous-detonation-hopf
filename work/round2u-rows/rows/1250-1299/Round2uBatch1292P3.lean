import Round2uBatch1292Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1292G144 : Budget r1292Packed 1292 r1292Den 2304 16 1 := by decide +kernel
private theorem r1292G145 : Budget r1292Packed 1292 r1292Den 2320 16 1 := by decide +kernel
private theorem r1292G146 : Budget r1292Packed 1292 r1292Den 2336 16 1 := by decide +kernel
private theorem r1292G147 : Budget r1292Packed 1292 r1292Den 2352 16 1 := by decide +kernel
private theorem r1292G148 : Budget r1292Packed 1292 r1292Den 2368 16 1 := by decide +kernel
private theorem r1292G149 : Budget r1292Packed 1292 r1292Den 2384 16 1 := by decide +kernel
private theorem r1292G150 : Budget r1292Packed 1292 r1292Den 2400 16 1 := by decide +kernel
private theorem r1292G151 : Budget r1292Packed 1292 r1292Den 2416 16 1 := by decide +kernel
private theorem r1292G152 : Budget r1292Packed 1292 r1292Den 2432 16 1 := by decide +kernel
private theorem r1292G153 : Budget r1292Packed 1292 r1292Den 2448 16 1 := by decide +kernel
private theorem r1292G154 : Budget r1292Packed 1292 r1292Den 2464 16 1 := by decide +kernel
private theorem r1292G155 : Budget r1292Packed 1292 r1292Den 2480 16 1 := by decide +kernel
private theorem r1292G156 : Budget r1292Packed 1292 r1292Den 2496 16 1 := by decide +kernel
private theorem r1292G157 : Budget r1292Packed 1292 r1292Den 2512 16 1 := by decide +kernel
private theorem r1292G158 : Budget r1292Packed 1292 r1292Den 2528 16 1 := by decide +kernel
private theorem r1292G159 : Budget r1292Packed 1292 r1292Den 2544 16 1 := by decide +kernel
private theorem r1292G160 : Budget r1292Packed 1292 r1292Den 2560 16 1 := by decide +kernel
private theorem r1292G161 : Budget r1292Packed 1292 r1292Den 2576 16 1 := by decide +kernel
private theorem r1292G162 : Budget r1292Packed 1292 r1292Den 2592 16 1 := by decide +kernel
private theorem r1292G163 : Budget r1292Packed 1292 r1292Den 2608 16 1 := by decide +kernel
private theorem r1292G164 : Budget r1292Packed 1292 r1292Den 2624 16 1 := by decide +kernel
private theorem r1292G165 : Budget r1292Packed 1292 r1292Den 2640 16 1 := by decide +kernel
private theorem r1292G166 : Budget r1292Packed 1292 r1292Den 2656 16 1 := by decide +kernel
private theorem r1292G167 : Budget r1292Packed 1292 r1292Den 2672 16 1 := by decide +kernel
private theorem r1292G168 : Budget r1292Packed 1292 r1292Den 2688 16 1 := by decide +kernel
private theorem r1292G169 : Budget r1292Packed 1292 r1292Den 2704 4 0 := by decide +kernel
private theorem r1292S2304N32 : Budget r1292Packed 1292 r1292Den 2304 32 2 := @join r1292Packed 1292 r1292Den 2304 16 16 1 1 r1292G144 r1292G145
private theorem r1292S2336N32 : Budget r1292Packed 1292 r1292Den 2336 32 2 := @join r1292Packed 1292 r1292Den 2336 16 16 1 1 r1292G146 r1292G147
private theorem r1292S2368N32 : Budget r1292Packed 1292 r1292Den 2368 32 2 := @join r1292Packed 1292 r1292Den 2368 16 16 1 1 r1292G148 r1292G149
private theorem r1292S2400N32 : Budget r1292Packed 1292 r1292Den 2400 32 2 := @join r1292Packed 1292 r1292Den 2400 16 16 1 1 r1292G150 r1292G151
private theorem r1292S2432N32 : Budget r1292Packed 1292 r1292Den 2432 32 2 := @join r1292Packed 1292 r1292Den 2432 16 16 1 1 r1292G152 r1292G153
private theorem r1292S2464N32 : Budget r1292Packed 1292 r1292Den 2464 32 2 := @join r1292Packed 1292 r1292Den 2464 16 16 1 1 r1292G154 r1292G155
private theorem r1292S2496N32 : Budget r1292Packed 1292 r1292Den 2496 32 2 := @join r1292Packed 1292 r1292Den 2496 16 16 1 1 r1292G156 r1292G157
private theorem r1292S2528N32 : Budget r1292Packed 1292 r1292Den 2528 32 2 := @join r1292Packed 1292 r1292Den 2528 16 16 1 1 r1292G158 r1292G159
private theorem r1292S2560N32 : Budget r1292Packed 1292 r1292Den 2560 32 2 := @join r1292Packed 1292 r1292Den 2560 16 16 1 1 r1292G160 r1292G161
private theorem r1292S2592N32 : Budget r1292Packed 1292 r1292Den 2592 32 2 := @join r1292Packed 1292 r1292Den 2592 16 16 1 1 r1292G162 r1292G163
private theorem r1292S2624N32 : Budget r1292Packed 1292 r1292Den 2624 32 2 := @join r1292Packed 1292 r1292Den 2624 16 16 1 1 r1292G164 r1292G165
private theorem r1292S2656N32 : Budget r1292Packed 1292 r1292Den 2656 32 2 := @join r1292Packed 1292 r1292Den 2656 16 16 1 1 r1292G166 r1292G167
private theorem r1292S2688N20 : Budget r1292Packed 1292 r1292Den 2688 20 1 := @join r1292Packed 1292 r1292Den 2688 16 4 1 0 r1292G168 r1292G169
private theorem r1292S2304N64 : Budget r1292Packed 1292 r1292Den 2304 64 4 := @join r1292Packed 1292 r1292Den 2304 32 32 2 2 r1292S2304N32 r1292S2336N32
private theorem r1292S2368N64 : Budget r1292Packed 1292 r1292Den 2368 64 4 := @join r1292Packed 1292 r1292Den 2368 32 32 2 2 r1292S2368N32 r1292S2400N32
private theorem r1292S2432N64 : Budget r1292Packed 1292 r1292Den 2432 64 4 := @join r1292Packed 1292 r1292Den 2432 32 32 2 2 r1292S2432N32 r1292S2464N32
private theorem r1292S2496N64 : Budget r1292Packed 1292 r1292Den 2496 64 4 := @join r1292Packed 1292 r1292Den 2496 32 32 2 2 r1292S2496N32 r1292S2528N32
private theorem r1292S2560N64 : Budget r1292Packed 1292 r1292Den 2560 64 4 := @join r1292Packed 1292 r1292Den 2560 32 32 2 2 r1292S2560N32 r1292S2592N32
private theorem r1292S2624N64 : Budget r1292Packed 1292 r1292Den 2624 64 4 := @join r1292Packed 1292 r1292Den 2624 32 32 2 2 r1292S2624N32 r1292S2656N32
private theorem r1292S2304N128 : Budget r1292Packed 1292 r1292Den 2304 128 8 := @join r1292Packed 1292 r1292Den 2304 64 64 4 4 r1292S2304N64 r1292S2368N64
private theorem r1292S2432N128 : Budget r1292Packed 1292 r1292Den 2432 128 8 := @join r1292Packed 1292 r1292Den 2432 64 64 4 4 r1292S2432N64 r1292S2496N64
private theorem r1292S2560N128 : Budget r1292Packed 1292 r1292Den 2560 128 8 := @join r1292Packed 1292 r1292Den 2560 64 64 4 4 r1292S2560N64 r1292S2624N64
private theorem r1292S2304N256 : Budget r1292Packed 1292 r1292Den 2304 256 16 := @join r1292Packed 1292 r1292Den 2304 128 128 8 8 r1292S2304N128 r1292S2432N128
private theorem r1292S2560N148 : Budget r1292Packed 1292 r1292Den 2560 148 9 := @join r1292Packed 1292 r1292Den 2560 128 20 8 1 r1292S2560N128 r1292S2688N20
private theorem r1292S2304N404 : Budget r1292Packed 1292 r1292Den 2304 404 25 := @join r1292Packed 1292 r1292Den 2304 256 148 16 9 r1292S2304N256 r1292S2560N148
theorem r1292Part3 : Budget r1292Packed 1292 r1292Den 2304 404 25 := r1292S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
