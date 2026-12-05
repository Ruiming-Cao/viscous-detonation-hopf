import Round2uBatch2292Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2292G144 : Budget r2292Packed 2292 r2292Den 2304 16 6 := by decide +kernel
private theorem r2292G145 : Budget r2292Packed 2292 r2292Den 2320 16 6 := by decide +kernel
private theorem r2292G146 : Budget r2292Packed 2292 r2292Den 2336 16 6 := by decide +kernel
private theorem r2292G147 : Budget r2292Packed 2292 r2292Den 2352 16 2 := by decide +kernel
private theorem r2292G148 : Budget r2292Packed 2292 r2292Den 2368 16 2 := by decide +kernel
private theorem r2292G149 : Budget r2292Packed 2292 r2292Den 2384 16 2 := by decide +kernel
private theorem r2292G150 : Budget r2292Packed 2292 r2292Den 2400 16 1 := by decide +kernel
private theorem r2292G151 : Budget r2292Packed 2292 r2292Den 2416 16 1 := by decide +kernel
private theorem r2292G152 : Budget r2292Packed 2292 r2292Den 2432 16 1 := by decide +kernel
private theorem r2292G153 : Budget r2292Packed 2292 r2292Den 2448 16 1 := by decide +kernel
private theorem r2292G154 : Budget r2292Packed 2292 r2292Den 2464 16 1 := by decide +kernel
private theorem r2292G155 : Budget r2292Packed 2292 r2292Den 2480 16 1 := by decide +kernel
private theorem r2292G156 : Budget r2292Packed 2292 r2292Den 2496 16 1 := by decide +kernel
private theorem r2292G157 : Budget r2292Packed 2292 r2292Den 2512 16 1 := by decide +kernel
private theorem r2292G158 : Budget r2292Packed 2292 r2292Den 2528 16 1 := by decide +kernel
private theorem r2292G159 : Budget r2292Packed 2292 r2292Den 2544 16 2 := by decide +kernel
private theorem r2292G160 : Budget r2292Packed 2292 r2292Den 2560 16 1 := by decide +kernel
private theorem r2292G161 : Budget r2292Packed 2292 r2292Den 2576 16 2 := by decide +kernel
private theorem r2292G162 : Budget r2292Packed 2292 r2292Den 2592 16 2 := by decide +kernel
private theorem r2292G163 : Budget r2292Packed 2292 r2292Den 2608 16 3 := by decide +kernel
private theorem r2292G164 : Budget r2292Packed 2292 r2292Den 2624 16 5 := by decide +kernel
private theorem r2292G165 : Budget r2292Packed 2292 r2292Den 2640 16 4 := by decide +kernel
private theorem r2292G166 : Budget r2292Packed 2292 r2292Den 2656 16 6 := by decide +kernel
private theorem r2292G167 : Budget r2292Packed 2292 r2292Den 2672 16 5 := by decide +kernel
private theorem r2292G168 : Budget r2292Packed 2292 r2292Den 2688 16 1 := by decide +kernel
private theorem r2292G169 : Budget r2292Packed 2292 r2292Den 2704 4 0 := by decide +kernel
private theorem r2292S2304N32 : Budget r2292Packed 2292 r2292Den 2304 32 12 := @join r2292Packed 2292 r2292Den 2304 16 16 6 6 r2292G144 r2292G145
private theorem r2292S2336N32 : Budget r2292Packed 2292 r2292Den 2336 32 8 := @join r2292Packed 2292 r2292Den 2336 16 16 6 2 r2292G146 r2292G147
private theorem r2292S2368N32 : Budget r2292Packed 2292 r2292Den 2368 32 4 := @join r2292Packed 2292 r2292Den 2368 16 16 2 2 r2292G148 r2292G149
private theorem r2292S2400N32 : Budget r2292Packed 2292 r2292Den 2400 32 2 := @join r2292Packed 2292 r2292Den 2400 16 16 1 1 r2292G150 r2292G151
private theorem r2292S2432N32 : Budget r2292Packed 2292 r2292Den 2432 32 2 := @join r2292Packed 2292 r2292Den 2432 16 16 1 1 r2292G152 r2292G153
private theorem r2292S2464N32 : Budget r2292Packed 2292 r2292Den 2464 32 2 := @join r2292Packed 2292 r2292Den 2464 16 16 1 1 r2292G154 r2292G155
private theorem r2292S2496N32 : Budget r2292Packed 2292 r2292Den 2496 32 2 := @join r2292Packed 2292 r2292Den 2496 16 16 1 1 r2292G156 r2292G157
private theorem r2292S2528N32 : Budget r2292Packed 2292 r2292Den 2528 32 3 := @join r2292Packed 2292 r2292Den 2528 16 16 1 2 r2292G158 r2292G159
private theorem r2292S2560N32 : Budget r2292Packed 2292 r2292Den 2560 32 3 := @join r2292Packed 2292 r2292Den 2560 16 16 1 2 r2292G160 r2292G161
private theorem r2292S2592N32 : Budget r2292Packed 2292 r2292Den 2592 32 5 := @join r2292Packed 2292 r2292Den 2592 16 16 2 3 r2292G162 r2292G163
private theorem r2292S2624N32 : Budget r2292Packed 2292 r2292Den 2624 32 9 := @join r2292Packed 2292 r2292Den 2624 16 16 5 4 r2292G164 r2292G165
private theorem r2292S2656N32 : Budget r2292Packed 2292 r2292Den 2656 32 11 := @join r2292Packed 2292 r2292Den 2656 16 16 6 5 r2292G166 r2292G167
private theorem r2292S2688N20 : Budget r2292Packed 2292 r2292Den 2688 20 1 := @join r2292Packed 2292 r2292Den 2688 16 4 1 0 r2292G168 r2292G169
private theorem r2292S2304N64 : Budget r2292Packed 2292 r2292Den 2304 64 20 := @join r2292Packed 2292 r2292Den 2304 32 32 12 8 r2292S2304N32 r2292S2336N32
private theorem r2292S2368N64 : Budget r2292Packed 2292 r2292Den 2368 64 6 := @join r2292Packed 2292 r2292Den 2368 32 32 4 2 r2292S2368N32 r2292S2400N32
private theorem r2292S2432N64 : Budget r2292Packed 2292 r2292Den 2432 64 4 := @join r2292Packed 2292 r2292Den 2432 32 32 2 2 r2292S2432N32 r2292S2464N32
private theorem r2292S2496N64 : Budget r2292Packed 2292 r2292Den 2496 64 5 := @join r2292Packed 2292 r2292Den 2496 32 32 2 3 r2292S2496N32 r2292S2528N32
private theorem r2292S2560N64 : Budget r2292Packed 2292 r2292Den 2560 64 8 := @join r2292Packed 2292 r2292Den 2560 32 32 3 5 r2292S2560N32 r2292S2592N32
private theorem r2292S2624N64 : Budget r2292Packed 2292 r2292Den 2624 64 20 := @join r2292Packed 2292 r2292Den 2624 32 32 9 11 r2292S2624N32 r2292S2656N32
private theorem r2292S2304N128 : Budget r2292Packed 2292 r2292Den 2304 128 26 := @join r2292Packed 2292 r2292Den 2304 64 64 20 6 r2292S2304N64 r2292S2368N64
private theorem r2292S2432N128 : Budget r2292Packed 2292 r2292Den 2432 128 9 := @join r2292Packed 2292 r2292Den 2432 64 64 4 5 r2292S2432N64 r2292S2496N64
private theorem r2292S2560N128 : Budget r2292Packed 2292 r2292Den 2560 128 28 := @join r2292Packed 2292 r2292Den 2560 64 64 8 20 r2292S2560N64 r2292S2624N64
private theorem r2292S2304N256 : Budget r2292Packed 2292 r2292Den 2304 256 35 := @join r2292Packed 2292 r2292Den 2304 128 128 26 9 r2292S2304N128 r2292S2432N128
private theorem r2292S2560N148 : Budget r2292Packed 2292 r2292Den 2560 148 29 := @join r2292Packed 2292 r2292Den 2560 128 20 28 1 r2292S2560N128 r2292S2688N20
private theorem r2292S2304N404 : Budget r2292Packed 2292 r2292Den 2304 404 64 := @join r2292Packed 2292 r2292Den 2304 256 148 35 29 r2292S2304N256 r2292S2560N148
theorem r2292Part3 : Budget r2292Packed 2292 r2292Den 2304 404 64 := r2292S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
