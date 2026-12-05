import Round2uBatch2641Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2641G144 : Budget r2641Packed 2641 r2641Den 2304 16 1 := by decide +kernel
private theorem r2641G145 : Budget r2641Packed 2641 r2641Den 2320 16 1 := by decide +kernel
private theorem r2641G146 : Budget r2641Packed 2641 r2641Den 2336 16 1 := by decide +kernel
private theorem r2641G147 : Budget r2641Packed 2641 r2641Den 2352 16 1 := by decide +kernel
private theorem r2641G148 : Budget r2641Packed 2641 r2641Den 2368 16 1 := by decide +kernel
private theorem r2641G149 : Budget r2641Packed 2641 r2641Den 2384 16 27 := by decide +kernel
private theorem r2641G150 : Budget r2641Packed 2641 r2641Den 2400 16 38 := by decide +kernel
private theorem r2641G151 : Budget r2641Packed 2641 r2641Den 2416 16 54 := by decide +kernel
private theorem r2641G152 : Budget r2641Packed 2641 r2641Den 2432 16 32 := by decide +kernel
private theorem r2641G153 : Budget r2641Packed 2641 r2641Den 2448 16 25 := by decide +kernel
private theorem r2641G154 : Budget r2641Packed 2641 r2641Den 2464 16 15 := by decide +kernel
private theorem r2641G155 : Budget r2641Packed 2641 r2641Den 2480 16 22 := by decide +kernel
private theorem r2641G156 : Budget r2641Packed 2641 r2641Den 2496 16 25 := by decide +kernel
private theorem r2641G157 : Budget r2641Packed 2641 r2641Den 2512 16 29 := by decide +kernel
private theorem r2641G158 : Budget r2641Packed 2641 r2641Den 2528 16 32 := by decide +kernel
private theorem r2641G159 : Budget r2641Packed 2641 r2641Den 2544 16 44 := by decide +kernel
private theorem r2641G160 : Budget r2641Packed 2641 r2641Den 2560 16 49 := by decide +kernel
private theorem r2641G161 : Budget r2641Packed 2641 r2641Den 2576 16 58 := by decide +kernel
private theorem r2641G162 : Budget r2641Packed 2641 r2641Den 2592 16 140 := by decide +kernel
private theorem r2641G163 : Budget r2641Packed 2641 r2641Den 2608 16 129 := by decide +kernel
private theorem r2641G164 : Budget r2641Packed 2641 r2641Den 2624 16 195 := by decide +kernel
private theorem r2641G165 : Budget r2641Packed 2641 r2641Den 2640 16 103 := by decide +kernel
private theorem r2641G166 : Budget r2641Packed 2641 r2641Den 2656 16 214 := by decide +kernel
private theorem r2641G167 : Budget r2641Packed 2641 r2641Den 2672 16 111 := by decide +kernel
private theorem r2641G168 : Budget r2641Packed 2641 r2641Den 2688 16 6 := by decide +kernel
private theorem r2641G169 : Budget r2641Packed 2641 r2641Den 2704 4 0 := by decide +kernel
private theorem r2641S2304N32 : Budget r2641Packed 2641 r2641Den 2304 32 2 := @join r2641Packed 2641 r2641Den 2304 16 16 1 1 r2641G144 r2641G145
private theorem r2641S2336N32 : Budget r2641Packed 2641 r2641Den 2336 32 2 := @join r2641Packed 2641 r2641Den 2336 16 16 1 1 r2641G146 r2641G147
private theorem r2641S2368N32 : Budget r2641Packed 2641 r2641Den 2368 32 28 := @join r2641Packed 2641 r2641Den 2368 16 16 1 27 r2641G148 r2641G149
private theorem r2641S2400N32 : Budget r2641Packed 2641 r2641Den 2400 32 92 := @join r2641Packed 2641 r2641Den 2400 16 16 38 54 r2641G150 r2641G151
private theorem r2641S2432N32 : Budget r2641Packed 2641 r2641Den 2432 32 57 := @join r2641Packed 2641 r2641Den 2432 16 16 32 25 r2641G152 r2641G153
private theorem r2641S2464N32 : Budget r2641Packed 2641 r2641Den 2464 32 37 := @join r2641Packed 2641 r2641Den 2464 16 16 15 22 r2641G154 r2641G155
private theorem r2641S2496N32 : Budget r2641Packed 2641 r2641Den 2496 32 54 := @join r2641Packed 2641 r2641Den 2496 16 16 25 29 r2641G156 r2641G157
private theorem r2641S2528N32 : Budget r2641Packed 2641 r2641Den 2528 32 76 := @join r2641Packed 2641 r2641Den 2528 16 16 32 44 r2641G158 r2641G159
private theorem r2641S2560N32 : Budget r2641Packed 2641 r2641Den 2560 32 107 := @join r2641Packed 2641 r2641Den 2560 16 16 49 58 r2641G160 r2641G161
private theorem r2641S2592N32 : Budget r2641Packed 2641 r2641Den 2592 32 269 := @join r2641Packed 2641 r2641Den 2592 16 16 140 129 r2641G162 r2641G163
private theorem r2641S2624N32 : Budget r2641Packed 2641 r2641Den 2624 32 298 := @join r2641Packed 2641 r2641Den 2624 16 16 195 103 r2641G164 r2641G165
private theorem r2641S2656N32 : Budget r2641Packed 2641 r2641Den 2656 32 325 := @join r2641Packed 2641 r2641Den 2656 16 16 214 111 r2641G166 r2641G167
private theorem r2641S2688N20 : Budget r2641Packed 2641 r2641Den 2688 20 6 := @join r2641Packed 2641 r2641Den 2688 16 4 6 0 r2641G168 r2641G169
private theorem r2641S2304N64 : Budget r2641Packed 2641 r2641Den 2304 64 4 := @join r2641Packed 2641 r2641Den 2304 32 32 2 2 r2641S2304N32 r2641S2336N32
private theorem r2641S2368N64 : Budget r2641Packed 2641 r2641Den 2368 64 120 := @join r2641Packed 2641 r2641Den 2368 32 32 28 92 r2641S2368N32 r2641S2400N32
private theorem r2641S2432N64 : Budget r2641Packed 2641 r2641Den 2432 64 94 := @join r2641Packed 2641 r2641Den 2432 32 32 57 37 r2641S2432N32 r2641S2464N32
private theorem r2641S2496N64 : Budget r2641Packed 2641 r2641Den 2496 64 130 := @join r2641Packed 2641 r2641Den 2496 32 32 54 76 r2641S2496N32 r2641S2528N32
private theorem r2641S2560N64 : Budget r2641Packed 2641 r2641Den 2560 64 376 := @join r2641Packed 2641 r2641Den 2560 32 32 107 269 r2641S2560N32 r2641S2592N32
private theorem r2641S2624N64 : Budget r2641Packed 2641 r2641Den 2624 64 623 := @join r2641Packed 2641 r2641Den 2624 32 32 298 325 r2641S2624N32 r2641S2656N32
private theorem r2641S2304N128 : Budget r2641Packed 2641 r2641Den 2304 128 124 := @join r2641Packed 2641 r2641Den 2304 64 64 4 120 r2641S2304N64 r2641S2368N64
private theorem r2641S2432N128 : Budget r2641Packed 2641 r2641Den 2432 128 224 := @join r2641Packed 2641 r2641Den 2432 64 64 94 130 r2641S2432N64 r2641S2496N64
private theorem r2641S2560N128 : Budget r2641Packed 2641 r2641Den 2560 128 999 := @join r2641Packed 2641 r2641Den 2560 64 64 376 623 r2641S2560N64 r2641S2624N64
private theorem r2641S2304N256 : Budget r2641Packed 2641 r2641Den 2304 256 348 := @join r2641Packed 2641 r2641Den 2304 128 128 124 224 r2641S2304N128 r2641S2432N128
private theorem r2641S2560N148 : Budget r2641Packed 2641 r2641Den 2560 148 1005 := @join r2641Packed 2641 r2641Den 2560 128 20 999 6 r2641S2560N128 r2641S2688N20
private theorem r2641S2304N404 : Budget r2641Packed 2641 r2641Den 2304 404 1353 := @join r2641Packed 2641 r2641Den 2304 256 148 348 1005 r2641S2304N256 r2641S2560N148
theorem r2641Part3 : Budget r2641Packed 2641 r2641Den 2304 404 1353 := r2641S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
