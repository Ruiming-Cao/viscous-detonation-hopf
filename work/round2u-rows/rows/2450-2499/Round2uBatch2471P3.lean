import Round2uBatch2471Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2471G144 : Budget r2471Packed 2471 r2471Den 2304 16 1 := by decide +kernel
private theorem r2471G145 : Budget r2471Packed 2471 r2471Den 2320 16 1 := by decide +kernel
private theorem r2471G146 : Budget r2471Packed 2471 r2471Den 2336 16 1 := by decide +kernel
private theorem r2471G147 : Budget r2471Packed 2471 r2471Den 2352 16 1 := by decide +kernel
private theorem r2471G148 : Budget r2471Packed 2471 r2471Den 2368 16 3 := by decide +kernel
private theorem r2471G149 : Budget r2471Packed 2471 r2471Den 2384 16 63 := by decide +kernel
private theorem r2471G150 : Budget r2471Packed 2471 r2471Den 2400 16 60 := by decide +kernel
private theorem r2471G151 : Budget r2471Packed 2471 r2471Den 2416 16 46 := by decide +kernel
private theorem r2471G152 : Budget r2471Packed 2471 r2471Den 2432 16 24 := by decide +kernel
private theorem r2471G153 : Budget r2471Packed 2471 r2471Den 2448 16 71 := by decide +kernel
private theorem r2471G154 : Budget r2471Packed 2471 r2471Den 2464 16 38 := by decide +kernel
private theorem r2471G155 : Budget r2471Packed 2471 r2471Den 2480 16 30 := by decide +kernel
private theorem r2471G156 : Budget r2471Packed 2471 r2471Den 2496 16 46 := by decide +kernel
private theorem r2471G157 : Budget r2471Packed 2471 r2471Den 2512 16 39 := by decide +kernel
private theorem r2471G158 : Budget r2471Packed 2471 r2471Den 2528 16 34 := by decide +kernel
private theorem r2471G159 : Budget r2471Packed 2471 r2471Den 2544 16 45 := by decide +kernel
private theorem r2471G160 : Budget r2471Packed 2471 r2471Den 2560 16 67 := by decide +kernel
private theorem r2471G161 : Budget r2471Packed 2471 r2471Den 2576 16 78 := by decide +kernel
private theorem r2471G162 : Budget r2471Packed 2471 r2471Den 2592 16 72 := by decide +kernel
private theorem r2471G163 : Budget r2471Packed 2471 r2471Den 2608 16 87 := by decide +kernel
private theorem r2471G164 : Budget r2471Packed 2471 r2471Den 2624 16 150 := by decide +kernel
private theorem r2471G165 : Budget r2471Packed 2471 r2471Den 2640 16 165 := by decide +kernel
private theorem r2471G166 : Budget r2471Packed 2471 r2471Den 2656 16 285 := by decide +kernel
private theorem r2471G167 : Budget r2471Packed 2471 r2471Den 2672 16 232 := by decide +kernel
private theorem r2471G168 : Budget r2471Packed 2471 r2471Den 2688 16 7 := by decide +kernel
private theorem r2471G169 : Budget r2471Packed 2471 r2471Den 2704 4 0 := by decide +kernel
private theorem r2471S2304N32 : Budget r2471Packed 2471 r2471Den 2304 32 2 := @join r2471Packed 2471 r2471Den 2304 16 16 1 1 r2471G144 r2471G145
private theorem r2471S2336N32 : Budget r2471Packed 2471 r2471Den 2336 32 2 := @join r2471Packed 2471 r2471Den 2336 16 16 1 1 r2471G146 r2471G147
private theorem r2471S2368N32 : Budget r2471Packed 2471 r2471Den 2368 32 66 := @join r2471Packed 2471 r2471Den 2368 16 16 3 63 r2471G148 r2471G149
private theorem r2471S2400N32 : Budget r2471Packed 2471 r2471Den 2400 32 106 := @join r2471Packed 2471 r2471Den 2400 16 16 60 46 r2471G150 r2471G151
private theorem r2471S2432N32 : Budget r2471Packed 2471 r2471Den 2432 32 95 := @join r2471Packed 2471 r2471Den 2432 16 16 24 71 r2471G152 r2471G153
private theorem r2471S2464N32 : Budget r2471Packed 2471 r2471Den 2464 32 68 := @join r2471Packed 2471 r2471Den 2464 16 16 38 30 r2471G154 r2471G155
private theorem r2471S2496N32 : Budget r2471Packed 2471 r2471Den 2496 32 85 := @join r2471Packed 2471 r2471Den 2496 16 16 46 39 r2471G156 r2471G157
private theorem r2471S2528N32 : Budget r2471Packed 2471 r2471Den 2528 32 79 := @join r2471Packed 2471 r2471Den 2528 16 16 34 45 r2471G158 r2471G159
private theorem r2471S2560N32 : Budget r2471Packed 2471 r2471Den 2560 32 145 := @join r2471Packed 2471 r2471Den 2560 16 16 67 78 r2471G160 r2471G161
private theorem r2471S2592N32 : Budget r2471Packed 2471 r2471Den 2592 32 159 := @join r2471Packed 2471 r2471Den 2592 16 16 72 87 r2471G162 r2471G163
private theorem r2471S2624N32 : Budget r2471Packed 2471 r2471Den 2624 32 315 := @join r2471Packed 2471 r2471Den 2624 16 16 150 165 r2471G164 r2471G165
private theorem r2471S2656N32 : Budget r2471Packed 2471 r2471Den 2656 32 517 := @join r2471Packed 2471 r2471Den 2656 16 16 285 232 r2471G166 r2471G167
private theorem r2471S2688N20 : Budget r2471Packed 2471 r2471Den 2688 20 7 := @join r2471Packed 2471 r2471Den 2688 16 4 7 0 r2471G168 r2471G169
private theorem r2471S2304N64 : Budget r2471Packed 2471 r2471Den 2304 64 4 := @join r2471Packed 2471 r2471Den 2304 32 32 2 2 r2471S2304N32 r2471S2336N32
private theorem r2471S2368N64 : Budget r2471Packed 2471 r2471Den 2368 64 172 := @join r2471Packed 2471 r2471Den 2368 32 32 66 106 r2471S2368N32 r2471S2400N32
private theorem r2471S2432N64 : Budget r2471Packed 2471 r2471Den 2432 64 163 := @join r2471Packed 2471 r2471Den 2432 32 32 95 68 r2471S2432N32 r2471S2464N32
private theorem r2471S2496N64 : Budget r2471Packed 2471 r2471Den 2496 64 164 := @join r2471Packed 2471 r2471Den 2496 32 32 85 79 r2471S2496N32 r2471S2528N32
private theorem r2471S2560N64 : Budget r2471Packed 2471 r2471Den 2560 64 304 := @join r2471Packed 2471 r2471Den 2560 32 32 145 159 r2471S2560N32 r2471S2592N32
private theorem r2471S2624N64 : Budget r2471Packed 2471 r2471Den 2624 64 832 := @join r2471Packed 2471 r2471Den 2624 32 32 315 517 r2471S2624N32 r2471S2656N32
private theorem r2471S2304N128 : Budget r2471Packed 2471 r2471Den 2304 128 176 := @join r2471Packed 2471 r2471Den 2304 64 64 4 172 r2471S2304N64 r2471S2368N64
private theorem r2471S2432N128 : Budget r2471Packed 2471 r2471Den 2432 128 327 := @join r2471Packed 2471 r2471Den 2432 64 64 163 164 r2471S2432N64 r2471S2496N64
private theorem r2471S2560N128 : Budget r2471Packed 2471 r2471Den 2560 128 1136 := @join r2471Packed 2471 r2471Den 2560 64 64 304 832 r2471S2560N64 r2471S2624N64
private theorem r2471S2304N256 : Budget r2471Packed 2471 r2471Den 2304 256 503 := @join r2471Packed 2471 r2471Den 2304 128 128 176 327 r2471S2304N128 r2471S2432N128
private theorem r2471S2560N148 : Budget r2471Packed 2471 r2471Den 2560 148 1143 := @join r2471Packed 2471 r2471Den 2560 128 20 1136 7 r2471S2560N128 r2471S2688N20
private theorem r2471S2304N404 : Budget r2471Packed 2471 r2471Den 2304 404 1646 := @join r2471Packed 2471 r2471Den 2304 256 148 503 1143 r2471S2304N256 r2471S2560N148
theorem r2471Part3 : Budget r2471Packed 2471 r2471Den 2304 404 1646 := r2471S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
