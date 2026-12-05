import Round2uBatch2628Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2628G144 : Budget r2628Packed 2628 r2628Den 2304 16 1 := by decide +kernel
private theorem r2628G145 : Budget r2628Packed 2628 r2628Den 2320 16 1 := by decide +kernel
private theorem r2628G146 : Budget r2628Packed 2628 r2628Den 2336 16 1 := by decide +kernel
private theorem r2628G147 : Budget r2628Packed 2628 r2628Den 2352 16 1 := by decide +kernel
private theorem r2628G148 : Budget r2628Packed 2628 r2628Den 2368 16 1 := by decide +kernel
private theorem r2628G149 : Budget r2628Packed 2628 r2628Den 2384 16 11 := by decide +kernel
private theorem r2628G150 : Budget r2628Packed 2628 r2628Den 2400 16 11 := by decide +kernel
private theorem r2628G151 : Budget r2628Packed 2628 r2628Den 2416 16 13 := by decide +kernel
private theorem r2628G152 : Budget r2628Packed 2628 r2628Den 2432 16 6 := by decide +kernel
private theorem r2628G153 : Budget r2628Packed 2628 r2628Den 2448 16 7 := by decide +kernel
private theorem r2628G154 : Budget r2628Packed 2628 r2628Den 2464 16 7 := by decide +kernel
private theorem r2628G155 : Budget r2628Packed 2628 r2628Den 2480 16 9 := by decide +kernel
private theorem r2628G156 : Budget r2628Packed 2628 r2628Den 2496 16 8 := by decide +kernel
private theorem r2628G157 : Budget r2628Packed 2628 r2628Den 2512 16 7 := by decide +kernel
private theorem r2628G158 : Budget r2628Packed 2628 r2628Den 2528 16 12 := by decide +kernel
private theorem r2628G159 : Budget r2628Packed 2628 r2628Den 2544 16 11 := by decide +kernel
private theorem r2628G160 : Budget r2628Packed 2628 r2628Den 2560 16 13 := by decide +kernel
private theorem r2628G161 : Budget r2628Packed 2628 r2628Den 2576 16 21 := by decide +kernel
private theorem r2628G162 : Budget r2628Packed 2628 r2628Den 2592 16 33 := by decide +kernel
private theorem r2628G163 : Budget r2628Packed 2628 r2628Den 2608 16 54 := by decide +kernel
private theorem r2628G164 : Budget r2628Packed 2628 r2628Den 2624 16 26 := by decide +kernel
private theorem r2628G165 : Budget r2628Packed 2628 r2628Den 2640 16 65 := by decide +kernel
private theorem r2628G166 : Budget r2628Packed 2628 r2628Den 2656 16 66 := by decide +kernel
private theorem r2628G167 : Budget r2628Packed 2628 r2628Den 2672 16 53 := by decide +kernel
private theorem r2628G168 : Budget r2628Packed 2628 r2628Den 2688 16 2 := by decide +kernel
private theorem r2628G169 : Budget r2628Packed 2628 r2628Den 2704 4 0 := by decide +kernel
private theorem r2628S2304N32 : Budget r2628Packed 2628 r2628Den 2304 32 2 := @join r2628Packed 2628 r2628Den 2304 16 16 1 1 r2628G144 r2628G145
private theorem r2628S2336N32 : Budget r2628Packed 2628 r2628Den 2336 32 2 := @join r2628Packed 2628 r2628Den 2336 16 16 1 1 r2628G146 r2628G147
private theorem r2628S2368N32 : Budget r2628Packed 2628 r2628Den 2368 32 12 := @join r2628Packed 2628 r2628Den 2368 16 16 1 11 r2628G148 r2628G149
private theorem r2628S2400N32 : Budget r2628Packed 2628 r2628Den 2400 32 24 := @join r2628Packed 2628 r2628Den 2400 16 16 11 13 r2628G150 r2628G151
private theorem r2628S2432N32 : Budget r2628Packed 2628 r2628Den 2432 32 13 := @join r2628Packed 2628 r2628Den 2432 16 16 6 7 r2628G152 r2628G153
private theorem r2628S2464N32 : Budget r2628Packed 2628 r2628Den 2464 32 16 := @join r2628Packed 2628 r2628Den 2464 16 16 7 9 r2628G154 r2628G155
private theorem r2628S2496N32 : Budget r2628Packed 2628 r2628Den 2496 32 15 := @join r2628Packed 2628 r2628Den 2496 16 16 8 7 r2628G156 r2628G157
private theorem r2628S2528N32 : Budget r2628Packed 2628 r2628Den 2528 32 23 := @join r2628Packed 2628 r2628Den 2528 16 16 12 11 r2628G158 r2628G159
private theorem r2628S2560N32 : Budget r2628Packed 2628 r2628Den 2560 32 34 := @join r2628Packed 2628 r2628Den 2560 16 16 13 21 r2628G160 r2628G161
private theorem r2628S2592N32 : Budget r2628Packed 2628 r2628Den 2592 32 87 := @join r2628Packed 2628 r2628Den 2592 16 16 33 54 r2628G162 r2628G163
private theorem r2628S2624N32 : Budget r2628Packed 2628 r2628Den 2624 32 91 := @join r2628Packed 2628 r2628Den 2624 16 16 26 65 r2628G164 r2628G165
private theorem r2628S2656N32 : Budget r2628Packed 2628 r2628Den 2656 32 119 := @join r2628Packed 2628 r2628Den 2656 16 16 66 53 r2628G166 r2628G167
private theorem r2628S2688N20 : Budget r2628Packed 2628 r2628Den 2688 20 2 := @join r2628Packed 2628 r2628Den 2688 16 4 2 0 r2628G168 r2628G169
private theorem r2628S2304N64 : Budget r2628Packed 2628 r2628Den 2304 64 4 := @join r2628Packed 2628 r2628Den 2304 32 32 2 2 r2628S2304N32 r2628S2336N32
private theorem r2628S2368N64 : Budget r2628Packed 2628 r2628Den 2368 64 36 := @join r2628Packed 2628 r2628Den 2368 32 32 12 24 r2628S2368N32 r2628S2400N32
private theorem r2628S2432N64 : Budget r2628Packed 2628 r2628Den 2432 64 29 := @join r2628Packed 2628 r2628Den 2432 32 32 13 16 r2628S2432N32 r2628S2464N32
private theorem r2628S2496N64 : Budget r2628Packed 2628 r2628Den 2496 64 38 := @join r2628Packed 2628 r2628Den 2496 32 32 15 23 r2628S2496N32 r2628S2528N32
private theorem r2628S2560N64 : Budget r2628Packed 2628 r2628Den 2560 64 121 := @join r2628Packed 2628 r2628Den 2560 32 32 34 87 r2628S2560N32 r2628S2592N32
private theorem r2628S2624N64 : Budget r2628Packed 2628 r2628Den 2624 64 210 := @join r2628Packed 2628 r2628Den 2624 32 32 91 119 r2628S2624N32 r2628S2656N32
private theorem r2628S2304N128 : Budget r2628Packed 2628 r2628Den 2304 128 40 := @join r2628Packed 2628 r2628Den 2304 64 64 4 36 r2628S2304N64 r2628S2368N64
private theorem r2628S2432N128 : Budget r2628Packed 2628 r2628Den 2432 128 67 := @join r2628Packed 2628 r2628Den 2432 64 64 29 38 r2628S2432N64 r2628S2496N64
private theorem r2628S2560N128 : Budget r2628Packed 2628 r2628Den 2560 128 331 := @join r2628Packed 2628 r2628Den 2560 64 64 121 210 r2628S2560N64 r2628S2624N64
private theorem r2628S2304N256 : Budget r2628Packed 2628 r2628Den 2304 256 107 := @join r2628Packed 2628 r2628Den 2304 128 128 40 67 r2628S2304N128 r2628S2432N128
private theorem r2628S2560N148 : Budget r2628Packed 2628 r2628Den 2560 148 333 := @join r2628Packed 2628 r2628Den 2560 128 20 331 2 r2628S2560N128 r2628S2688N20
private theorem r2628S2304N404 : Budget r2628Packed 2628 r2628Den 2304 404 440 := @join r2628Packed 2628 r2628Den 2304 256 148 107 333 r2628S2304N256 r2628S2560N148
theorem r2628Part3 : Budget r2628Packed 2628 r2628Den 2304 404 440 := r2628S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
