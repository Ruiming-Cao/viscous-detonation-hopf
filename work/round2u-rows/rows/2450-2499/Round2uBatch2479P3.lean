import Round2uBatch2479Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2479G144 : Budget r2479Packed 2479 r2479Den 2304 16 1 := by decide +kernel
private theorem r2479G145 : Budget r2479Packed 2479 r2479Den 2320 16 1 := by decide +kernel
private theorem r2479G146 : Budget r2479Packed 2479 r2479Den 2336 16 1 := by decide +kernel
private theorem r2479G147 : Budget r2479Packed 2479 r2479Den 2352 16 1 := by decide +kernel
private theorem r2479G148 : Budget r2479Packed 2479 r2479Den 2368 16 1 := by decide +kernel
private theorem r2479G149 : Budget r2479Packed 2479 r2479Den 2384 16 83 := by decide +kernel
private theorem r2479G150 : Budget r2479Packed 2479 r2479Den 2400 16 55 := by decide +kernel
private theorem r2479G151 : Budget r2479Packed 2479 r2479Den 2416 16 39 := by decide +kernel
private theorem r2479G152 : Budget r2479Packed 2479 r2479Den 2432 16 29 := by decide +kernel
private theorem r2479G153 : Budget r2479Packed 2479 r2479Den 2448 16 30 := by decide +kernel
private theorem r2479G154 : Budget r2479Packed 2479 r2479Den 2464 16 90 := by decide +kernel
private theorem r2479G155 : Budget r2479Packed 2479 r2479Den 2480 16 20 := by decide +kernel
private theorem r2479G156 : Budget r2479Packed 2479 r2479Den 2496 16 31 := by decide +kernel
private theorem r2479G157 : Budget r2479Packed 2479 r2479Den 2512 16 28 := by decide +kernel
private theorem r2479G158 : Budget r2479Packed 2479 r2479Den 2528 16 34 := by decide +kernel
private theorem r2479G159 : Budget r2479Packed 2479 r2479Den 2544 16 67 := by decide +kernel
private theorem r2479G160 : Budget r2479Packed 2479 r2479Den 2560 16 114 := by decide +kernel
private theorem r2479G161 : Budget r2479Packed 2479 r2479Den 2576 16 79 := by decide +kernel
private theorem r2479G162 : Budget r2479Packed 2479 r2479Den 2592 16 106 := by decide +kernel
private theorem r2479G163 : Budget r2479Packed 2479 r2479Den 2608 16 75 := by decide +kernel
private theorem r2479G164 : Budget r2479Packed 2479 r2479Den 2624 16 165 := by decide +kernel
private theorem r2479G165 : Budget r2479Packed 2479 r2479Den 2640 16 292 := by decide +kernel
private theorem r2479G166 : Budget r2479Packed 2479 r2479Den 2656 16 220 := by decide +kernel
private theorem r2479G167 : Budget r2479Packed 2479 r2479Den 2672 16 155 := by decide +kernel
private theorem r2479G168 : Budget r2479Packed 2479 r2479Den 2688 16 6 := by decide +kernel
private theorem r2479G169 : Budget r2479Packed 2479 r2479Den 2704 4 0 := by decide +kernel
private theorem r2479S2304N32 : Budget r2479Packed 2479 r2479Den 2304 32 2 := @join r2479Packed 2479 r2479Den 2304 16 16 1 1 r2479G144 r2479G145
private theorem r2479S2336N32 : Budget r2479Packed 2479 r2479Den 2336 32 2 := @join r2479Packed 2479 r2479Den 2336 16 16 1 1 r2479G146 r2479G147
private theorem r2479S2368N32 : Budget r2479Packed 2479 r2479Den 2368 32 84 := @join r2479Packed 2479 r2479Den 2368 16 16 1 83 r2479G148 r2479G149
private theorem r2479S2400N32 : Budget r2479Packed 2479 r2479Den 2400 32 94 := @join r2479Packed 2479 r2479Den 2400 16 16 55 39 r2479G150 r2479G151
private theorem r2479S2432N32 : Budget r2479Packed 2479 r2479Den 2432 32 59 := @join r2479Packed 2479 r2479Den 2432 16 16 29 30 r2479G152 r2479G153
private theorem r2479S2464N32 : Budget r2479Packed 2479 r2479Den 2464 32 110 := @join r2479Packed 2479 r2479Den 2464 16 16 90 20 r2479G154 r2479G155
private theorem r2479S2496N32 : Budget r2479Packed 2479 r2479Den 2496 32 59 := @join r2479Packed 2479 r2479Den 2496 16 16 31 28 r2479G156 r2479G157
private theorem r2479S2528N32 : Budget r2479Packed 2479 r2479Den 2528 32 101 := @join r2479Packed 2479 r2479Den 2528 16 16 34 67 r2479G158 r2479G159
private theorem r2479S2560N32 : Budget r2479Packed 2479 r2479Den 2560 32 193 := @join r2479Packed 2479 r2479Den 2560 16 16 114 79 r2479G160 r2479G161
private theorem r2479S2592N32 : Budget r2479Packed 2479 r2479Den 2592 32 181 := @join r2479Packed 2479 r2479Den 2592 16 16 106 75 r2479G162 r2479G163
private theorem r2479S2624N32 : Budget r2479Packed 2479 r2479Den 2624 32 457 := @join r2479Packed 2479 r2479Den 2624 16 16 165 292 r2479G164 r2479G165
private theorem r2479S2656N32 : Budget r2479Packed 2479 r2479Den 2656 32 375 := @join r2479Packed 2479 r2479Den 2656 16 16 220 155 r2479G166 r2479G167
private theorem r2479S2688N20 : Budget r2479Packed 2479 r2479Den 2688 20 6 := @join r2479Packed 2479 r2479Den 2688 16 4 6 0 r2479G168 r2479G169
private theorem r2479S2304N64 : Budget r2479Packed 2479 r2479Den 2304 64 4 := @join r2479Packed 2479 r2479Den 2304 32 32 2 2 r2479S2304N32 r2479S2336N32
private theorem r2479S2368N64 : Budget r2479Packed 2479 r2479Den 2368 64 178 := @join r2479Packed 2479 r2479Den 2368 32 32 84 94 r2479S2368N32 r2479S2400N32
private theorem r2479S2432N64 : Budget r2479Packed 2479 r2479Den 2432 64 169 := @join r2479Packed 2479 r2479Den 2432 32 32 59 110 r2479S2432N32 r2479S2464N32
private theorem r2479S2496N64 : Budget r2479Packed 2479 r2479Den 2496 64 160 := @join r2479Packed 2479 r2479Den 2496 32 32 59 101 r2479S2496N32 r2479S2528N32
private theorem r2479S2560N64 : Budget r2479Packed 2479 r2479Den 2560 64 374 := @join r2479Packed 2479 r2479Den 2560 32 32 193 181 r2479S2560N32 r2479S2592N32
private theorem r2479S2624N64 : Budget r2479Packed 2479 r2479Den 2624 64 832 := @join r2479Packed 2479 r2479Den 2624 32 32 457 375 r2479S2624N32 r2479S2656N32
private theorem r2479S2304N128 : Budget r2479Packed 2479 r2479Den 2304 128 182 := @join r2479Packed 2479 r2479Den 2304 64 64 4 178 r2479S2304N64 r2479S2368N64
private theorem r2479S2432N128 : Budget r2479Packed 2479 r2479Den 2432 128 329 := @join r2479Packed 2479 r2479Den 2432 64 64 169 160 r2479S2432N64 r2479S2496N64
private theorem r2479S2560N128 : Budget r2479Packed 2479 r2479Den 2560 128 1206 := @join r2479Packed 2479 r2479Den 2560 64 64 374 832 r2479S2560N64 r2479S2624N64
private theorem r2479S2304N256 : Budget r2479Packed 2479 r2479Den 2304 256 511 := @join r2479Packed 2479 r2479Den 2304 128 128 182 329 r2479S2304N128 r2479S2432N128
private theorem r2479S2560N148 : Budget r2479Packed 2479 r2479Den 2560 148 1212 := @join r2479Packed 2479 r2479Den 2560 128 20 1206 6 r2479S2560N128 r2479S2688N20
private theorem r2479S2304N404 : Budget r2479Packed 2479 r2479Den 2304 404 1723 := @join r2479Packed 2479 r2479Den 2304 256 148 511 1212 r2479S2304N256 r2479S2560N148
theorem r2479Part3 : Budget r2479Packed 2479 r2479Den 2304 404 1723 := r2479S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
