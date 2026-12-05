import Round2uBatch2607Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2607G144 : Budget r2607Packed 2607 r2607Den 2304 16 1 := by decide +kernel
private theorem r2607G145 : Budget r2607Packed 2607 r2607Den 2320 16 1 := by decide +kernel
private theorem r2607G146 : Budget r2607Packed 2607 r2607Den 2336 16 1 := by decide +kernel
private theorem r2607G147 : Budget r2607Packed 2607 r2607Den 2352 16 1 := by decide +kernel
private theorem r2607G148 : Budget r2607Packed 2607 r2607Den 2368 16 1 := by decide +kernel
private theorem r2607G149 : Budget r2607Packed 2607 r2607Den 2384 16 8 := by decide +kernel
private theorem r2607G150 : Budget r2607Packed 2607 r2607Den 2400 16 9 := by decide +kernel
private theorem r2607G151 : Budget r2607Packed 2607 r2607Den 2416 16 15 := by decide +kernel
private theorem r2607G152 : Budget r2607Packed 2607 r2607Den 2432 16 6 := by decide +kernel
private theorem r2607G153 : Budget r2607Packed 2607 r2607Den 2448 16 8 := by decide +kernel
private theorem r2607G154 : Budget r2607Packed 2607 r2607Den 2464 16 5 := by decide +kernel
private theorem r2607G155 : Budget r2607Packed 2607 r2607Den 2480 16 7 := by decide +kernel
private theorem r2607G156 : Budget r2607Packed 2607 r2607Den 2496 16 10 := by decide +kernel
private theorem r2607G157 : Budget r2607Packed 2607 r2607Den 2512 16 8 := by decide +kernel
private theorem r2607G158 : Budget r2607Packed 2607 r2607Den 2528 16 24 := by decide +kernel
private theorem r2607G159 : Budget r2607Packed 2607 r2607Den 2544 16 25 := by decide +kernel
private theorem r2607G160 : Budget r2607Packed 2607 r2607Den 2560 16 57 := by decide +kernel
private theorem r2607G161 : Budget r2607Packed 2607 r2607Den 2576 16 125 := by decide +kernel
private theorem r2607G162 : Budget r2607Packed 2607 r2607Den 2592 16 462 := by decide +kernel
private theorem r2607G163 : Budget r2607Packed 2607 r2607Den 2608 16 23 := by decide +kernel
private theorem r2607G164 : Budget r2607Packed 2607 r2607Den 2624 16 24 := by decide +kernel
private theorem r2607G165 : Budget r2607Packed 2607 r2607Den 2640 16 21 := by decide +kernel
private theorem r2607G166 : Budget r2607Packed 2607 r2607Den 2656 16 62 := by decide +kernel
private theorem r2607G167 : Budget r2607Packed 2607 r2607Den 2672 16 37 := by decide +kernel
private theorem r2607G168 : Budget r2607Packed 2607 r2607Den 2688 16 2 := by decide +kernel
private theorem r2607G169 : Budget r2607Packed 2607 r2607Den 2704 4 0 := by decide +kernel
private theorem r2607S2304N32 : Budget r2607Packed 2607 r2607Den 2304 32 2 := @join r2607Packed 2607 r2607Den 2304 16 16 1 1 r2607G144 r2607G145
private theorem r2607S2336N32 : Budget r2607Packed 2607 r2607Den 2336 32 2 := @join r2607Packed 2607 r2607Den 2336 16 16 1 1 r2607G146 r2607G147
private theorem r2607S2368N32 : Budget r2607Packed 2607 r2607Den 2368 32 9 := @join r2607Packed 2607 r2607Den 2368 16 16 1 8 r2607G148 r2607G149
private theorem r2607S2400N32 : Budget r2607Packed 2607 r2607Den 2400 32 24 := @join r2607Packed 2607 r2607Den 2400 16 16 9 15 r2607G150 r2607G151
private theorem r2607S2432N32 : Budget r2607Packed 2607 r2607Den 2432 32 14 := @join r2607Packed 2607 r2607Den 2432 16 16 6 8 r2607G152 r2607G153
private theorem r2607S2464N32 : Budget r2607Packed 2607 r2607Den 2464 32 12 := @join r2607Packed 2607 r2607Den 2464 16 16 5 7 r2607G154 r2607G155
private theorem r2607S2496N32 : Budget r2607Packed 2607 r2607Den 2496 32 18 := @join r2607Packed 2607 r2607Den 2496 16 16 10 8 r2607G156 r2607G157
private theorem r2607S2528N32 : Budget r2607Packed 2607 r2607Den 2528 32 49 := @join r2607Packed 2607 r2607Den 2528 16 16 24 25 r2607G158 r2607G159
private theorem r2607S2560N32 : Budget r2607Packed 2607 r2607Den 2560 32 182 := @join r2607Packed 2607 r2607Den 2560 16 16 57 125 r2607G160 r2607G161
private theorem r2607S2592N32 : Budget r2607Packed 2607 r2607Den 2592 32 485 := @join r2607Packed 2607 r2607Den 2592 16 16 462 23 r2607G162 r2607G163
private theorem r2607S2624N32 : Budget r2607Packed 2607 r2607Den 2624 32 45 := @join r2607Packed 2607 r2607Den 2624 16 16 24 21 r2607G164 r2607G165
private theorem r2607S2656N32 : Budget r2607Packed 2607 r2607Den 2656 32 99 := @join r2607Packed 2607 r2607Den 2656 16 16 62 37 r2607G166 r2607G167
private theorem r2607S2688N20 : Budget r2607Packed 2607 r2607Den 2688 20 2 := @join r2607Packed 2607 r2607Den 2688 16 4 2 0 r2607G168 r2607G169
private theorem r2607S2304N64 : Budget r2607Packed 2607 r2607Den 2304 64 4 := @join r2607Packed 2607 r2607Den 2304 32 32 2 2 r2607S2304N32 r2607S2336N32
private theorem r2607S2368N64 : Budget r2607Packed 2607 r2607Den 2368 64 33 := @join r2607Packed 2607 r2607Den 2368 32 32 9 24 r2607S2368N32 r2607S2400N32
private theorem r2607S2432N64 : Budget r2607Packed 2607 r2607Den 2432 64 26 := @join r2607Packed 2607 r2607Den 2432 32 32 14 12 r2607S2432N32 r2607S2464N32
private theorem r2607S2496N64 : Budget r2607Packed 2607 r2607Den 2496 64 67 := @join r2607Packed 2607 r2607Den 2496 32 32 18 49 r2607S2496N32 r2607S2528N32
private theorem r2607S2560N64 : Budget r2607Packed 2607 r2607Den 2560 64 667 := @join r2607Packed 2607 r2607Den 2560 32 32 182 485 r2607S2560N32 r2607S2592N32
private theorem r2607S2624N64 : Budget r2607Packed 2607 r2607Den 2624 64 144 := @join r2607Packed 2607 r2607Den 2624 32 32 45 99 r2607S2624N32 r2607S2656N32
private theorem r2607S2304N128 : Budget r2607Packed 2607 r2607Den 2304 128 37 := @join r2607Packed 2607 r2607Den 2304 64 64 4 33 r2607S2304N64 r2607S2368N64
private theorem r2607S2432N128 : Budget r2607Packed 2607 r2607Den 2432 128 93 := @join r2607Packed 2607 r2607Den 2432 64 64 26 67 r2607S2432N64 r2607S2496N64
private theorem r2607S2560N128 : Budget r2607Packed 2607 r2607Den 2560 128 811 := @join r2607Packed 2607 r2607Den 2560 64 64 667 144 r2607S2560N64 r2607S2624N64
private theorem r2607S2304N256 : Budget r2607Packed 2607 r2607Den 2304 256 130 := @join r2607Packed 2607 r2607Den 2304 128 128 37 93 r2607S2304N128 r2607S2432N128
private theorem r2607S2560N148 : Budget r2607Packed 2607 r2607Den 2560 148 813 := @join r2607Packed 2607 r2607Den 2560 128 20 811 2 r2607S2560N128 r2607S2688N20
private theorem r2607S2304N404 : Budget r2607Packed 2607 r2607Den 2304 404 943 := @join r2607Packed 2607 r2607Den 2304 256 148 130 813 r2607S2304N256 r2607S2560N148
theorem r2607Part3 : Budget r2607Packed 2607 r2607Den 2304 404 943 := r2607S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
