import Round2uBatch2680Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2680G144 : Budget r2680Packed 2680 r2680Den 2304 16 1 := by decide +kernel
private theorem r2680G145 : Budget r2680Packed 2680 r2680Den 2320 16 1 := by decide +kernel
private theorem r2680G146 : Budget r2680Packed 2680 r2680Den 2336 16 1 := by decide +kernel
private theorem r2680G147 : Budget r2680Packed 2680 r2680Den 2352 16 1 := by decide +kernel
private theorem r2680G148 : Budget r2680Packed 2680 r2680Den 2368 16 1 := by decide +kernel
private theorem r2680G149 : Budget r2680Packed 2680 r2680Den 2384 16 14 := by decide +kernel
private theorem r2680G150 : Budget r2680Packed 2680 r2680Den 2400 16 10 := by decide +kernel
private theorem r2680G151 : Budget r2680Packed 2680 r2680Den 2416 16 6 := by decide +kernel
private theorem r2680G152 : Budget r2680Packed 2680 r2680Den 2432 16 6 := by decide +kernel
private theorem r2680G153 : Budget r2680Packed 2680 r2680Den 2448 16 6 := by decide +kernel
private theorem r2680G154 : Budget r2680Packed 2680 r2680Den 2464 16 5 := by decide +kernel
private theorem r2680G155 : Budget r2680Packed 2680 r2680Den 2480 16 2 := by decide +kernel
private theorem r2680G156 : Budget r2680Packed 2680 r2680Den 2496 16 5 := by decide +kernel
private theorem r2680G157 : Budget r2680Packed 2680 r2680Den 2512 16 6 := by decide +kernel
private theorem r2680G158 : Budget r2680Packed 2680 r2680Den 2528 16 7 := by decide +kernel
private theorem r2680G159 : Budget r2680Packed 2680 r2680Den 2544 16 11 := by decide +kernel
private theorem r2680G160 : Budget r2680Packed 2680 r2680Den 2560 16 14 := by decide +kernel
private theorem r2680G161 : Budget r2680Packed 2680 r2680Den 2576 16 8 := by decide +kernel
private theorem r2680G162 : Budget r2680Packed 2680 r2680Den 2592 16 17 := by decide +kernel
private theorem r2680G163 : Budget r2680Packed 2680 r2680Den 2608 16 25 := by decide +kernel
private theorem r2680G164 : Budget r2680Packed 2680 r2680Den 2624 16 21 := by decide +kernel
private theorem r2680G165 : Budget r2680Packed 2680 r2680Den 2640 16 45 := by decide +kernel
private theorem r2680G166 : Budget r2680Packed 2680 r2680Den 2656 16 39 := by decide +kernel
private theorem r2680G167 : Budget r2680Packed 2680 r2680Den 2672 16 35 := by decide +kernel
private theorem r2680G168 : Budget r2680Packed 2680 r2680Den 2688 16 2 := by decide +kernel
private theorem r2680G169 : Budget r2680Packed 2680 r2680Den 2704 4 0 := by decide +kernel
private theorem r2680S2304N32 : Budget r2680Packed 2680 r2680Den 2304 32 2 := @join r2680Packed 2680 r2680Den 2304 16 16 1 1 r2680G144 r2680G145
private theorem r2680S2336N32 : Budget r2680Packed 2680 r2680Den 2336 32 2 := @join r2680Packed 2680 r2680Den 2336 16 16 1 1 r2680G146 r2680G147
private theorem r2680S2368N32 : Budget r2680Packed 2680 r2680Den 2368 32 15 := @join r2680Packed 2680 r2680Den 2368 16 16 1 14 r2680G148 r2680G149
private theorem r2680S2400N32 : Budget r2680Packed 2680 r2680Den 2400 32 16 := @join r2680Packed 2680 r2680Den 2400 16 16 10 6 r2680G150 r2680G151
private theorem r2680S2432N32 : Budget r2680Packed 2680 r2680Den 2432 32 12 := @join r2680Packed 2680 r2680Den 2432 16 16 6 6 r2680G152 r2680G153
private theorem r2680S2464N32 : Budget r2680Packed 2680 r2680Den 2464 32 7 := @join r2680Packed 2680 r2680Den 2464 16 16 5 2 r2680G154 r2680G155
private theorem r2680S2496N32 : Budget r2680Packed 2680 r2680Den 2496 32 11 := @join r2680Packed 2680 r2680Den 2496 16 16 5 6 r2680G156 r2680G157
private theorem r2680S2528N32 : Budget r2680Packed 2680 r2680Den 2528 32 18 := @join r2680Packed 2680 r2680Den 2528 16 16 7 11 r2680G158 r2680G159
private theorem r2680S2560N32 : Budget r2680Packed 2680 r2680Den 2560 32 22 := @join r2680Packed 2680 r2680Den 2560 16 16 14 8 r2680G160 r2680G161
private theorem r2680S2592N32 : Budget r2680Packed 2680 r2680Den 2592 32 42 := @join r2680Packed 2680 r2680Den 2592 16 16 17 25 r2680G162 r2680G163
private theorem r2680S2624N32 : Budget r2680Packed 2680 r2680Den 2624 32 66 := @join r2680Packed 2680 r2680Den 2624 16 16 21 45 r2680G164 r2680G165
private theorem r2680S2656N32 : Budget r2680Packed 2680 r2680Den 2656 32 74 := @join r2680Packed 2680 r2680Den 2656 16 16 39 35 r2680G166 r2680G167
private theorem r2680S2688N20 : Budget r2680Packed 2680 r2680Den 2688 20 2 := @join r2680Packed 2680 r2680Den 2688 16 4 2 0 r2680G168 r2680G169
private theorem r2680S2304N64 : Budget r2680Packed 2680 r2680Den 2304 64 4 := @join r2680Packed 2680 r2680Den 2304 32 32 2 2 r2680S2304N32 r2680S2336N32
private theorem r2680S2368N64 : Budget r2680Packed 2680 r2680Den 2368 64 31 := @join r2680Packed 2680 r2680Den 2368 32 32 15 16 r2680S2368N32 r2680S2400N32
private theorem r2680S2432N64 : Budget r2680Packed 2680 r2680Den 2432 64 19 := @join r2680Packed 2680 r2680Den 2432 32 32 12 7 r2680S2432N32 r2680S2464N32
private theorem r2680S2496N64 : Budget r2680Packed 2680 r2680Den 2496 64 29 := @join r2680Packed 2680 r2680Den 2496 32 32 11 18 r2680S2496N32 r2680S2528N32
private theorem r2680S2560N64 : Budget r2680Packed 2680 r2680Den 2560 64 64 := @join r2680Packed 2680 r2680Den 2560 32 32 22 42 r2680S2560N32 r2680S2592N32
private theorem r2680S2624N64 : Budget r2680Packed 2680 r2680Den 2624 64 140 := @join r2680Packed 2680 r2680Den 2624 32 32 66 74 r2680S2624N32 r2680S2656N32
private theorem r2680S2304N128 : Budget r2680Packed 2680 r2680Den 2304 128 35 := @join r2680Packed 2680 r2680Den 2304 64 64 4 31 r2680S2304N64 r2680S2368N64
private theorem r2680S2432N128 : Budget r2680Packed 2680 r2680Den 2432 128 48 := @join r2680Packed 2680 r2680Den 2432 64 64 19 29 r2680S2432N64 r2680S2496N64
private theorem r2680S2560N128 : Budget r2680Packed 2680 r2680Den 2560 128 204 := @join r2680Packed 2680 r2680Den 2560 64 64 64 140 r2680S2560N64 r2680S2624N64
private theorem r2680S2304N256 : Budget r2680Packed 2680 r2680Den 2304 256 83 := @join r2680Packed 2680 r2680Den 2304 128 128 35 48 r2680S2304N128 r2680S2432N128
private theorem r2680S2560N148 : Budget r2680Packed 2680 r2680Den 2560 148 206 := @join r2680Packed 2680 r2680Den 2560 128 20 204 2 r2680S2560N128 r2680S2688N20
private theorem r2680S2304N404 : Budget r2680Packed 2680 r2680Den 2304 404 289 := @join r2680Packed 2680 r2680Den 2304 256 148 83 206 r2680S2304N256 r2680S2560N148
theorem r2680Part3 : Budget r2680Packed 2680 r2680Den 2304 404 289 := r2680S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
