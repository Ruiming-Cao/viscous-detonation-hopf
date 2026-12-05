import Round2uBatch2340Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2340G144 : Budget r2340Packed 2340 r2340Den 2304 16 1 := by decide +kernel
private theorem r2340G145 : Budget r2340Packed 2340 r2340Den 2320 16 2 := by decide +kernel
private theorem r2340G146 : Budget r2340Packed 2340 r2340Den 2336 16 9 := by decide +kernel
private theorem r2340G147 : Budget r2340Packed 2340 r2340Den 2352 16 7 := by decide +kernel
private theorem r2340G148 : Budget r2340Packed 2340 r2340Den 2368 16 8 := by decide +kernel
private theorem r2340G149 : Budget r2340Packed 2340 r2340Den 2384 16 6 := by decide +kernel
private theorem r2340G150 : Budget r2340Packed 2340 r2340Den 2400 16 3 := by decide +kernel
private theorem r2340G151 : Budget r2340Packed 2340 r2340Den 2416 16 2 := by decide +kernel
private theorem r2340G152 : Budget r2340Packed 2340 r2340Den 2432 16 3 := by decide +kernel
private theorem r2340G153 : Budget r2340Packed 2340 r2340Den 2448 16 2 := by decide +kernel
private theorem r2340G154 : Budget r2340Packed 2340 r2340Den 2464 16 2 := by decide +kernel
private theorem r2340G155 : Budget r2340Packed 2340 r2340Den 2480 16 2 := by decide +kernel
private theorem r2340G156 : Budget r2340Packed 2340 r2340Den 2496 16 1 := by decide +kernel
private theorem r2340G157 : Budget r2340Packed 2340 r2340Den 2512 16 2 := by decide +kernel
private theorem r2340G158 : Budget r2340Packed 2340 r2340Den 2528 16 2 := by decide +kernel
private theorem r2340G159 : Budget r2340Packed 2340 r2340Den 2544 16 3 := by decide +kernel
private theorem r2340G160 : Budget r2340Packed 2340 r2340Den 2560 16 8 := by decide +kernel
private theorem r2340G161 : Budget r2340Packed 2340 r2340Den 2576 16 6 := by decide +kernel
private theorem r2340G162 : Budget r2340Packed 2340 r2340Den 2592 16 6 := by decide +kernel
private theorem r2340G163 : Budget r2340Packed 2340 r2340Den 2608 16 10 := by decide +kernel
private theorem r2340G164 : Budget r2340Packed 2340 r2340Den 2624 16 11 := by decide +kernel
private theorem r2340G165 : Budget r2340Packed 2340 r2340Den 2640 16 16 := by decide +kernel
private theorem r2340G166 : Budget r2340Packed 2340 r2340Den 2656 16 15 := by decide +kernel
private theorem r2340G167 : Budget r2340Packed 2340 r2340Den 2672 16 11 := by decide +kernel
private theorem r2340G168 : Budget r2340Packed 2340 r2340Den 2688 16 1 := by decide +kernel
private theorem r2340G169 : Budget r2340Packed 2340 r2340Den 2704 4 0 := by decide +kernel
private theorem r2340S2304N32 : Budget r2340Packed 2340 r2340Den 2304 32 3 := @join r2340Packed 2340 r2340Den 2304 16 16 1 2 r2340G144 r2340G145
private theorem r2340S2336N32 : Budget r2340Packed 2340 r2340Den 2336 32 16 := @join r2340Packed 2340 r2340Den 2336 16 16 9 7 r2340G146 r2340G147
private theorem r2340S2368N32 : Budget r2340Packed 2340 r2340Den 2368 32 14 := @join r2340Packed 2340 r2340Den 2368 16 16 8 6 r2340G148 r2340G149
private theorem r2340S2400N32 : Budget r2340Packed 2340 r2340Den 2400 32 5 := @join r2340Packed 2340 r2340Den 2400 16 16 3 2 r2340G150 r2340G151
private theorem r2340S2432N32 : Budget r2340Packed 2340 r2340Den 2432 32 5 := @join r2340Packed 2340 r2340Den 2432 16 16 3 2 r2340G152 r2340G153
private theorem r2340S2464N32 : Budget r2340Packed 2340 r2340Den 2464 32 4 := @join r2340Packed 2340 r2340Den 2464 16 16 2 2 r2340G154 r2340G155
private theorem r2340S2496N32 : Budget r2340Packed 2340 r2340Den 2496 32 3 := @join r2340Packed 2340 r2340Den 2496 16 16 1 2 r2340G156 r2340G157
private theorem r2340S2528N32 : Budget r2340Packed 2340 r2340Den 2528 32 5 := @join r2340Packed 2340 r2340Den 2528 16 16 2 3 r2340G158 r2340G159
private theorem r2340S2560N32 : Budget r2340Packed 2340 r2340Den 2560 32 14 := @join r2340Packed 2340 r2340Den 2560 16 16 8 6 r2340G160 r2340G161
private theorem r2340S2592N32 : Budget r2340Packed 2340 r2340Den 2592 32 16 := @join r2340Packed 2340 r2340Den 2592 16 16 6 10 r2340G162 r2340G163
private theorem r2340S2624N32 : Budget r2340Packed 2340 r2340Den 2624 32 27 := @join r2340Packed 2340 r2340Den 2624 16 16 11 16 r2340G164 r2340G165
private theorem r2340S2656N32 : Budget r2340Packed 2340 r2340Den 2656 32 26 := @join r2340Packed 2340 r2340Den 2656 16 16 15 11 r2340G166 r2340G167
private theorem r2340S2688N20 : Budget r2340Packed 2340 r2340Den 2688 20 1 := @join r2340Packed 2340 r2340Den 2688 16 4 1 0 r2340G168 r2340G169
private theorem r2340S2304N64 : Budget r2340Packed 2340 r2340Den 2304 64 19 := @join r2340Packed 2340 r2340Den 2304 32 32 3 16 r2340S2304N32 r2340S2336N32
private theorem r2340S2368N64 : Budget r2340Packed 2340 r2340Den 2368 64 19 := @join r2340Packed 2340 r2340Den 2368 32 32 14 5 r2340S2368N32 r2340S2400N32
private theorem r2340S2432N64 : Budget r2340Packed 2340 r2340Den 2432 64 9 := @join r2340Packed 2340 r2340Den 2432 32 32 5 4 r2340S2432N32 r2340S2464N32
private theorem r2340S2496N64 : Budget r2340Packed 2340 r2340Den 2496 64 8 := @join r2340Packed 2340 r2340Den 2496 32 32 3 5 r2340S2496N32 r2340S2528N32
private theorem r2340S2560N64 : Budget r2340Packed 2340 r2340Den 2560 64 30 := @join r2340Packed 2340 r2340Den 2560 32 32 14 16 r2340S2560N32 r2340S2592N32
private theorem r2340S2624N64 : Budget r2340Packed 2340 r2340Den 2624 64 53 := @join r2340Packed 2340 r2340Den 2624 32 32 27 26 r2340S2624N32 r2340S2656N32
private theorem r2340S2304N128 : Budget r2340Packed 2340 r2340Den 2304 128 38 := @join r2340Packed 2340 r2340Den 2304 64 64 19 19 r2340S2304N64 r2340S2368N64
private theorem r2340S2432N128 : Budget r2340Packed 2340 r2340Den 2432 128 17 := @join r2340Packed 2340 r2340Den 2432 64 64 9 8 r2340S2432N64 r2340S2496N64
private theorem r2340S2560N128 : Budget r2340Packed 2340 r2340Den 2560 128 83 := @join r2340Packed 2340 r2340Den 2560 64 64 30 53 r2340S2560N64 r2340S2624N64
private theorem r2340S2304N256 : Budget r2340Packed 2340 r2340Den 2304 256 55 := @join r2340Packed 2340 r2340Den 2304 128 128 38 17 r2340S2304N128 r2340S2432N128
private theorem r2340S2560N148 : Budget r2340Packed 2340 r2340Den 2560 148 84 := @join r2340Packed 2340 r2340Den 2560 128 20 83 1 r2340S2560N128 r2340S2688N20
private theorem r2340S2304N404 : Budget r2340Packed 2340 r2340Den 2304 404 139 := @join r2340Packed 2340 r2340Den 2304 256 148 55 84 r2340S2304N256 r2340S2560N148
theorem r2340Part3 : Budget r2340Packed 2340 r2340Den 2304 404 139 := r2340S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
