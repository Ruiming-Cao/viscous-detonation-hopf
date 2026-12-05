import Round2uBatch2298Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2298G144 : Budget r2298Packed 2298 r2298Den 2304 16 35 := by decide +kernel
private theorem r2298G145 : Budget r2298Packed 2298 r2298Den 2320 16 23 := by decide +kernel
private theorem r2298G146 : Budget r2298Packed 2298 r2298Den 2336 16 13 := by decide +kernel
private theorem r2298G147 : Budget r2298Packed 2298 r2298Den 2352 16 12 := by decide +kernel
private theorem r2298G148 : Budget r2298Packed 2298 r2298Den 2368 16 9 := by decide +kernel
private theorem r2298G149 : Budget r2298Packed 2298 r2298Den 2384 16 4 := by decide +kernel
private theorem r2298G150 : Budget r2298Packed 2298 r2298Den 2400 16 6 := by decide +kernel
private theorem r2298G151 : Budget r2298Packed 2298 r2298Den 2416 16 3 := by decide +kernel
private theorem r2298G152 : Budget r2298Packed 2298 r2298Den 2432 16 3 := by decide +kernel
private theorem r2298G153 : Budget r2298Packed 2298 r2298Den 2448 16 4 := by decide +kernel
private theorem r2298G154 : Budget r2298Packed 2298 r2298Den 2464 16 2 := by decide +kernel
private theorem r2298G155 : Budget r2298Packed 2298 r2298Den 2480 16 2 := by decide +kernel
private theorem r2298G156 : Budget r2298Packed 2298 r2298Den 2496 16 2 := by decide +kernel
private theorem r2298G157 : Budget r2298Packed 2298 r2298Den 2512 16 4 := by decide +kernel
private theorem r2298G158 : Budget r2298Packed 2298 r2298Den 2528 16 4 := by decide +kernel
private theorem r2298G159 : Budget r2298Packed 2298 r2298Den 2544 16 4 := by decide +kernel
private theorem r2298G160 : Budget r2298Packed 2298 r2298Den 2560 16 4 := by decide +kernel
private theorem r2298G161 : Budget r2298Packed 2298 r2298Den 2576 16 7 := by decide +kernel
private theorem r2298G162 : Budget r2298Packed 2298 r2298Den 2592 16 11 := by decide +kernel
private theorem r2298G163 : Budget r2298Packed 2298 r2298Den 2608 16 11 := by decide +kernel
private theorem r2298G164 : Budget r2298Packed 2298 r2298Den 2624 16 7 := by decide +kernel
private theorem r2298G165 : Budget r2298Packed 2298 r2298Den 2640 16 22 := by decide +kernel
private theorem r2298G166 : Budget r2298Packed 2298 r2298Den 2656 16 46 := by decide +kernel
private theorem r2298G167 : Budget r2298Packed 2298 r2298Den 2672 16 23 := by decide +kernel
private theorem r2298G168 : Budget r2298Packed 2298 r2298Den 2688 16 1 := by decide +kernel
private theorem r2298G169 : Budget r2298Packed 2298 r2298Den 2704 4 0 := by decide +kernel
private theorem r2298S2304N32 : Budget r2298Packed 2298 r2298Den 2304 32 58 := @join r2298Packed 2298 r2298Den 2304 16 16 35 23 r2298G144 r2298G145
private theorem r2298S2336N32 : Budget r2298Packed 2298 r2298Den 2336 32 25 := @join r2298Packed 2298 r2298Den 2336 16 16 13 12 r2298G146 r2298G147
private theorem r2298S2368N32 : Budget r2298Packed 2298 r2298Den 2368 32 13 := @join r2298Packed 2298 r2298Den 2368 16 16 9 4 r2298G148 r2298G149
private theorem r2298S2400N32 : Budget r2298Packed 2298 r2298Den 2400 32 9 := @join r2298Packed 2298 r2298Den 2400 16 16 6 3 r2298G150 r2298G151
private theorem r2298S2432N32 : Budget r2298Packed 2298 r2298Den 2432 32 7 := @join r2298Packed 2298 r2298Den 2432 16 16 3 4 r2298G152 r2298G153
private theorem r2298S2464N32 : Budget r2298Packed 2298 r2298Den 2464 32 4 := @join r2298Packed 2298 r2298Den 2464 16 16 2 2 r2298G154 r2298G155
private theorem r2298S2496N32 : Budget r2298Packed 2298 r2298Den 2496 32 6 := @join r2298Packed 2298 r2298Den 2496 16 16 2 4 r2298G156 r2298G157
private theorem r2298S2528N32 : Budget r2298Packed 2298 r2298Den 2528 32 8 := @join r2298Packed 2298 r2298Den 2528 16 16 4 4 r2298G158 r2298G159
private theorem r2298S2560N32 : Budget r2298Packed 2298 r2298Den 2560 32 11 := @join r2298Packed 2298 r2298Den 2560 16 16 4 7 r2298G160 r2298G161
private theorem r2298S2592N32 : Budget r2298Packed 2298 r2298Den 2592 32 22 := @join r2298Packed 2298 r2298Den 2592 16 16 11 11 r2298G162 r2298G163
private theorem r2298S2624N32 : Budget r2298Packed 2298 r2298Den 2624 32 29 := @join r2298Packed 2298 r2298Den 2624 16 16 7 22 r2298G164 r2298G165
private theorem r2298S2656N32 : Budget r2298Packed 2298 r2298Den 2656 32 69 := @join r2298Packed 2298 r2298Den 2656 16 16 46 23 r2298G166 r2298G167
private theorem r2298S2688N20 : Budget r2298Packed 2298 r2298Den 2688 20 1 := @join r2298Packed 2298 r2298Den 2688 16 4 1 0 r2298G168 r2298G169
private theorem r2298S2304N64 : Budget r2298Packed 2298 r2298Den 2304 64 83 := @join r2298Packed 2298 r2298Den 2304 32 32 58 25 r2298S2304N32 r2298S2336N32
private theorem r2298S2368N64 : Budget r2298Packed 2298 r2298Den 2368 64 22 := @join r2298Packed 2298 r2298Den 2368 32 32 13 9 r2298S2368N32 r2298S2400N32
private theorem r2298S2432N64 : Budget r2298Packed 2298 r2298Den 2432 64 11 := @join r2298Packed 2298 r2298Den 2432 32 32 7 4 r2298S2432N32 r2298S2464N32
private theorem r2298S2496N64 : Budget r2298Packed 2298 r2298Den 2496 64 14 := @join r2298Packed 2298 r2298Den 2496 32 32 6 8 r2298S2496N32 r2298S2528N32
private theorem r2298S2560N64 : Budget r2298Packed 2298 r2298Den 2560 64 33 := @join r2298Packed 2298 r2298Den 2560 32 32 11 22 r2298S2560N32 r2298S2592N32
private theorem r2298S2624N64 : Budget r2298Packed 2298 r2298Den 2624 64 98 := @join r2298Packed 2298 r2298Den 2624 32 32 29 69 r2298S2624N32 r2298S2656N32
private theorem r2298S2304N128 : Budget r2298Packed 2298 r2298Den 2304 128 105 := @join r2298Packed 2298 r2298Den 2304 64 64 83 22 r2298S2304N64 r2298S2368N64
private theorem r2298S2432N128 : Budget r2298Packed 2298 r2298Den 2432 128 25 := @join r2298Packed 2298 r2298Den 2432 64 64 11 14 r2298S2432N64 r2298S2496N64
private theorem r2298S2560N128 : Budget r2298Packed 2298 r2298Den 2560 128 131 := @join r2298Packed 2298 r2298Den 2560 64 64 33 98 r2298S2560N64 r2298S2624N64
private theorem r2298S2304N256 : Budget r2298Packed 2298 r2298Den 2304 256 130 := @join r2298Packed 2298 r2298Den 2304 128 128 105 25 r2298S2304N128 r2298S2432N128
private theorem r2298S2560N148 : Budget r2298Packed 2298 r2298Den 2560 148 132 := @join r2298Packed 2298 r2298Den 2560 128 20 131 1 r2298S2560N128 r2298S2688N20
private theorem r2298S2304N404 : Budget r2298Packed 2298 r2298Den 2304 404 262 := @join r2298Packed 2298 r2298Den 2304 256 148 130 132 r2298S2304N256 r2298S2560N148
theorem r2298Part3 : Budget r2298Packed 2298 r2298Den 2304 404 262 := r2298S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
