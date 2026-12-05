import Round2uBatch2661Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2661G144 : Budget r2661Packed 2661 r2661Den 2304 16 1 := by decide +kernel
private theorem r2661G145 : Budget r2661Packed 2661 r2661Den 2320 16 1 := by decide +kernel
private theorem r2661G146 : Budget r2661Packed 2661 r2661Den 2336 16 1 := by decide +kernel
private theorem r2661G147 : Budget r2661Packed 2661 r2661Den 2352 16 1 := by decide +kernel
private theorem r2661G148 : Budget r2661Packed 2661 r2661Den 2368 16 2 := by decide +kernel
private theorem r2661G149 : Budget r2661Packed 2661 r2661Den 2384 16 59 := by decide +kernel
private theorem r2661G150 : Budget r2661Packed 2661 r2661Den 2400 16 32 := by decide +kernel
private theorem r2661G151 : Budget r2661Packed 2661 r2661Den 2416 16 28 := by decide +kernel
private theorem r2661G152 : Budget r2661Packed 2661 r2661Den 2432 16 23 := by decide +kernel
private theorem r2661G153 : Budget r2661Packed 2661 r2661Den 2448 16 21 := by decide +kernel
private theorem r2661G154 : Budget r2661Packed 2661 r2661Den 2464 16 24 := by decide +kernel
private theorem r2661G155 : Budget r2661Packed 2661 r2661Den 2480 16 14 := by decide +kernel
private theorem r2661G156 : Budget r2661Packed 2661 r2661Den 2496 16 21 := by decide +kernel
private theorem r2661G157 : Budget r2661Packed 2661 r2661Den 2512 16 25 := by decide +kernel
private theorem r2661G158 : Budget r2661Packed 2661 r2661Den 2528 16 33 := by decide +kernel
private theorem r2661G159 : Budget r2661Packed 2661 r2661Den 2544 16 48 := by decide +kernel
private theorem r2661G160 : Budget r2661Packed 2661 r2661Den 2560 16 88 := by decide +kernel
private theorem r2661G161 : Budget r2661Packed 2661 r2661Den 2576 16 76 := by decide +kernel
private theorem r2661G162 : Budget r2661Packed 2661 r2661Den 2592 16 86 := by decide +kernel
private theorem r2661G163 : Budget r2661Packed 2661 r2661Den 2608 16 89 := by decide +kernel
private theorem r2661G164 : Budget r2661Packed 2661 r2661Den 2624 16 140 := by decide +kernel
private theorem r2661G165 : Budget r2661Packed 2661 r2661Den 2640 16 99 := by decide +kernel
private theorem r2661G166 : Budget r2661Packed 2661 r2661Den 2656 16 156 := by decide +kernel
private theorem r2661G167 : Budget r2661Packed 2661 r2661Den 2672 16 240 := by decide +kernel
private theorem r2661G168 : Budget r2661Packed 2661 r2661Den 2688 16 4 := by decide +kernel
private theorem r2661G169 : Budget r2661Packed 2661 r2661Den 2704 4 0 := by decide +kernel
private theorem r2661S2304N32 : Budget r2661Packed 2661 r2661Den 2304 32 2 := @join r2661Packed 2661 r2661Den 2304 16 16 1 1 r2661G144 r2661G145
private theorem r2661S2336N32 : Budget r2661Packed 2661 r2661Den 2336 32 2 := @join r2661Packed 2661 r2661Den 2336 16 16 1 1 r2661G146 r2661G147
private theorem r2661S2368N32 : Budget r2661Packed 2661 r2661Den 2368 32 61 := @join r2661Packed 2661 r2661Den 2368 16 16 2 59 r2661G148 r2661G149
private theorem r2661S2400N32 : Budget r2661Packed 2661 r2661Den 2400 32 60 := @join r2661Packed 2661 r2661Den 2400 16 16 32 28 r2661G150 r2661G151
private theorem r2661S2432N32 : Budget r2661Packed 2661 r2661Den 2432 32 44 := @join r2661Packed 2661 r2661Den 2432 16 16 23 21 r2661G152 r2661G153
private theorem r2661S2464N32 : Budget r2661Packed 2661 r2661Den 2464 32 38 := @join r2661Packed 2661 r2661Den 2464 16 16 24 14 r2661G154 r2661G155
private theorem r2661S2496N32 : Budget r2661Packed 2661 r2661Den 2496 32 46 := @join r2661Packed 2661 r2661Den 2496 16 16 21 25 r2661G156 r2661G157
private theorem r2661S2528N32 : Budget r2661Packed 2661 r2661Den 2528 32 81 := @join r2661Packed 2661 r2661Den 2528 16 16 33 48 r2661G158 r2661G159
private theorem r2661S2560N32 : Budget r2661Packed 2661 r2661Den 2560 32 164 := @join r2661Packed 2661 r2661Den 2560 16 16 88 76 r2661G160 r2661G161
private theorem r2661S2592N32 : Budget r2661Packed 2661 r2661Den 2592 32 175 := @join r2661Packed 2661 r2661Den 2592 16 16 86 89 r2661G162 r2661G163
private theorem r2661S2624N32 : Budget r2661Packed 2661 r2661Den 2624 32 239 := @join r2661Packed 2661 r2661Den 2624 16 16 140 99 r2661G164 r2661G165
private theorem r2661S2656N32 : Budget r2661Packed 2661 r2661Den 2656 32 396 := @join r2661Packed 2661 r2661Den 2656 16 16 156 240 r2661G166 r2661G167
private theorem r2661S2688N20 : Budget r2661Packed 2661 r2661Den 2688 20 4 := @join r2661Packed 2661 r2661Den 2688 16 4 4 0 r2661G168 r2661G169
private theorem r2661S2304N64 : Budget r2661Packed 2661 r2661Den 2304 64 4 := @join r2661Packed 2661 r2661Den 2304 32 32 2 2 r2661S2304N32 r2661S2336N32
private theorem r2661S2368N64 : Budget r2661Packed 2661 r2661Den 2368 64 121 := @join r2661Packed 2661 r2661Den 2368 32 32 61 60 r2661S2368N32 r2661S2400N32
private theorem r2661S2432N64 : Budget r2661Packed 2661 r2661Den 2432 64 82 := @join r2661Packed 2661 r2661Den 2432 32 32 44 38 r2661S2432N32 r2661S2464N32
private theorem r2661S2496N64 : Budget r2661Packed 2661 r2661Den 2496 64 127 := @join r2661Packed 2661 r2661Den 2496 32 32 46 81 r2661S2496N32 r2661S2528N32
private theorem r2661S2560N64 : Budget r2661Packed 2661 r2661Den 2560 64 339 := @join r2661Packed 2661 r2661Den 2560 32 32 164 175 r2661S2560N32 r2661S2592N32
private theorem r2661S2624N64 : Budget r2661Packed 2661 r2661Den 2624 64 635 := @join r2661Packed 2661 r2661Den 2624 32 32 239 396 r2661S2624N32 r2661S2656N32
private theorem r2661S2304N128 : Budget r2661Packed 2661 r2661Den 2304 128 125 := @join r2661Packed 2661 r2661Den 2304 64 64 4 121 r2661S2304N64 r2661S2368N64
private theorem r2661S2432N128 : Budget r2661Packed 2661 r2661Den 2432 128 209 := @join r2661Packed 2661 r2661Den 2432 64 64 82 127 r2661S2432N64 r2661S2496N64
private theorem r2661S2560N128 : Budget r2661Packed 2661 r2661Den 2560 128 974 := @join r2661Packed 2661 r2661Den 2560 64 64 339 635 r2661S2560N64 r2661S2624N64
private theorem r2661S2304N256 : Budget r2661Packed 2661 r2661Den 2304 256 334 := @join r2661Packed 2661 r2661Den 2304 128 128 125 209 r2661S2304N128 r2661S2432N128
private theorem r2661S2560N148 : Budget r2661Packed 2661 r2661Den 2560 148 978 := @join r2661Packed 2661 r2661Den 2560 128 20 974 4 r2661S2560N128 r2661S2688N20
private theorem r2661S2304N404 : Budget r2661Packed 2661 r2661Den 2304 404 1312 := @join r2661Packed 2661 r2661Den 2304 256 148 334 978 r2661S2304N256 r2661S2560N148
theorem r2661Part3 : Budget r2661Packed 2661 r2661Den 2304 404 1312 := r2661S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
