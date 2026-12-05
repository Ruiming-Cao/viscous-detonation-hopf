import Round2uBatch2605Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2605G144 : Budget r2605Packed 2605 r2605Den 2304 16 1 := by decide +kernel
private theorem r2605G145 : Budget r2605Packed 2605 r2605Den 2320 16 1 := by decide +kernel
private theorem r2605G146 : Budget r2605Packed 2605 r2605Den 2336 16 1 := by decide +kernel
private theorem r2605G147 : Budget r2605Packed 2605 r2605Den 2352 16 1 := by decide +kernel
private theorem r2605G148 : Budget r2605Packed 2605 r2605Den 2368 16 3 := by decide +kernel
private theorem r2605G149 : Budget r2605Packed 2605 r2605Den 2384 16 52 := by decide +kernel
private theorem r2605G150 : Budget r2605Packed 2605 r2605Den 2400 16 61 := by decide +kernel
private theorem r2605G151 : Budget r2605Packed 2605 r2605Den 2416 16 51 := by decide +kernel
private theorem r2605G152 : Budget r2605Packed 2605 r2605Den 2432 16 29 := by decide +kernel
private theorem r2605G153 : Budget r2605Packed 2605 r2605Den 2448 16 25 := by decide +kernel
private theorem r2605G154 : Budget r2605Packed 2605 r2605Den 2464 16 25 := by decide +kernel
private theorem r2605G155 : Budget r2605Packed 2605 r2605Den 2480 16 29 := by decide +kernel
private theorem r2605G156 : Budget r2605Packed 2605 r2605Den 2496 16 32 := by decide +kernel
private theorem r2605G157 : Budget r2605Packed 2605 r2605Den 2512 16 62 := by decide +kernel
private theorem r2605G158 : Budget r2605Packed 2605 r2605Den 2528 16 41 := by decide +kernel
private theorem r2605G159 : Budget r2605Packed 2605 r2605Den 2544 16 80 := by decide +kernel
private theorem r2605G160 : Budget r2605Packed 2605 r2605Den 2560 16 102 := by decide +kernel
private theorem r2605G161 : Budget r2605Packed 2605 r2605Den 2576 16 117 := by decide +kernel
private theorem r2605G162 : Budget r2605Packed 2605 r2605Den 2592 16 100 := by decide +kernel
private theorem r2605G163 : Budget r2605Packed 2605 r2605Den 2608 16 188 := by decide +kernel
private theorem r2605G164 : Budget r2605Packed 2605 r2605Den 2624 16 145 := by decide +kernel
private theorem r2605G165 : Budget r2605Packed 2605 r2605Den 2640 16 231 := by decide +kernel
private theorem r2605G166 : Budget r2605Packed 2605 r2605Den 2656 16 300 := by decide +kernel
private theorem r2605G167 : Budget r2605Packed 2605 r2605Den 2672 16 298 := by decide +kernel
private theorem r2605G168 : Budget r2605Packed 2605 r2605Den 2688 16 8 := by decide +kernel
private theorem r2605G169 : Budget r2605Packed 2605 r2605Den 2704 4 0 := by decide +kernel
private theorem r2605S2304N32 : Budget r2605Packed 2605 r2605Den 2304 32 2 := @join r2605Packed 2605 r2605Den 2304 16 16 1 1 r2605G144 r2605G145
private theorem r2605S2336N32 : Budget r2605Packed 2605 r2605Den 2336 32 2 := @join r2605Packed 2605 r2605Den 2336 16 16 1 1 r2605G146 r2605G147
private theorem r2605S2368N32 : Budget r2605Packed 2605 r2605Den 2368 32 55 := @join r2605Packed 2605 r2605Den 2368 16 16 3 52 r2605G148 r2605G149
private theorem r2605S2400N32 : Budget r2605Packed 2605 r2605Den 2400 32 112 := @join r2605Packed 2605 r2605Den 2400 16 16 61 51 r2605G150 r2605G151
private theorem r2605S2432N32 : Budget r2605Packed 2605 r2605Den 2432 32 54 := @join r2605Packed 2605 r2605Den 2432 16 16 29 25 r2605G152 r2605G153
private theorem r2605S2464N32 : Budget r2605Packed 2605 r2605Den 2464 32 54 := @join r2605Packed 2605 r2605Den 2464 16 16 25 29 r2605G154 r2605G155
private theorem r2605S2496N32 : Budget r2605Packed 2605 r2605Den 2496 32 94 := @join r2605Packed 2605 r2605Den 2496 16 16 32 62 r2605G156 r2605G157
private theorem r2605S2528N32 : Budget r2605Packed 2605 r2605Den 2528 32 121 := @join r2605Packed 2605 r2605Den 2528 16 16 41 80 r2605G158 r2605G159
private theorem r2605S2560N32 : Budget r2605Packed 2605 r2605Den 2560 32 219 := @join r2605Packed 2605 r2605Den 2560 16 16 102 117 r2605G160 r2605G161
private theorem r2605S2592N32 : Budget r2605Packed 2605 r2605Den 2592 32 288 := @join r2605Packed 2605 r2605Den 2592 16 16 100 188 r2605G162 r2605G163
private theorem r2605S2624N32 : Budget r2605Packed 2605 r2605Den 2624 32 376 := @join r2605Packed 2605 r2605Den 2624 16 16 145 231 r2605G164 r2605G165
private theorem r2605S2656N32 : Budget r2605Packed 2605 r2605Den 2656 32 598 := @join r2605Packed 2605 r2605Den 2656 16 16 300 298 r2605G166 r2605G167
private theorem r2605S2688N20 : Budget r2605Packed 2605 r2605Den 2688 20 8 := @join r2605Packed 2605 r2605Den 2688 16 4 8 0 r2605G168 r2605G169
private theorem r2605S2304N64 : Budget r2605Packed 2605 r2605Den 2304 64 4 := @join r2605Packed 2605 r2605Den 2304 32 32 2 2 r2605S2304N32 r2605S2336N32
private theorem r2605S2368N64 : Budget r2605Packed 2605 r2605Den 2368 64 167 := @join r2605Packed 2605 r2605Den 2368 32 32 55 112 r2605S2368N32 r2605S2400N32
private theorem r2605S2432N64 : Budget r2605Packed 2605 r2605Den 2432 64 108 := @join r2605Packed 2605 r2605Den 2432 32 32 54 54 r2605S2432N32 r2605S2464N32
private theorem r2605S2496N64 : Budget r2605Packed 2605 r2605Den 2496 64 215 := @join r2605Packed 2605 r2605Den 2496 32 32 94 121 r2605S2496N32 r2605S2528N32
private theorem r2605S2560N64 : Budget r2605Packed 2605 r2605Den 2560 64 507 := @join r2605Packed 2605 r2605Den 2560 32 32 219 288 r2605S2560N32 r2605S2592N32
private theorem r2605S2624N64 : Budget r2605Packed 2605 r2605Den 2624 64 974 := @join r2605Packed 2605 r2605Den 2624 32 32 376 598 r2605S2624N32 r2605S2656N32
private theorem r2605S2304N128 : Budget r2605Packed 2605 r2605Den 2304 128 171 := @join r2605Packed 2605 r2605Den 2304 64 64 4 167 r2605S2304N64 r2605S2368N64
private theorem r2605S2432N128 : Budget r2605Packed 2605 r2605Den 2432 128 323 := @join r2605Packed 2605 r2605Den 2432 64 64 108 215 r2605S2432N64 r2605S2496N64
private theorem r2605S2560N128 : Budget r2605Packed 2605 r2605Den 2560 128 1481 := @join r2605Packed 2605 r2605Den 2560 64 64 507 974 r2605S2560N64 r2605S2624N64
private theorem r2605S2304N256 : Budget r2605Packed 2605 r2605Den 2304 256 494 := @join r2605Packed 2605 r2605Den 2304 128 128 171 323 r2605S2304N128 r2605S2432N128
private theorem r2605S2560N148 : Budget r2605Packed 2605 r2605Den 2560 148 1489 := @join r2605Packed 2605 r2605Den 2560 128 20 1481 8 r2605S2560N128 r2605S2688N20
private theorem r2605S2304N404 : Budget r2605Packed 2605 r2605Den 2304 404 1983 := @join r2605Packed 2605 r2605Den 2304 256 148 494 1489 r2605S2304N256 r2605S2560N148
theorem r2605Part3 : Budget r2605Packed 2605 r2605Den 2304 404 1983 := r2605S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
