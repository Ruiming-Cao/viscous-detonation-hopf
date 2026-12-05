import Round2uBatch2545Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2545G144 : Budget r2545Packed 2545 r2545Den 2304 16 1 := by decide +kernel
private theorem r2545G145 : Budget r2545Packed 2545 r2545Den 2320 16 1 := by decide +kernel
private theorem r2545G146 : Budget r2545Packed 2545 r2545Den 2336 16 1 := by decide +kernel
private theorem r2545G147 : Budget r2545Packed 2545 r2545Den 2352 16 1 := by decide +kernel
private theorem r2545G148 : Budget r2545Packed 2545 r2545Den 2368 16 4 := by decide +kernel
private theorem r2545G149 : Budget r2545Packed 2545 r2545Den 2384 16 135 := by decide +kernel
private theorem r2545G150 : Budget r2545Packed 2545 r2545Den 2400 16 62 := by decide +kernel
private theorem r2545G151 : Budget r2545Packed 2545 r2545Den 2416 16 89 := by decide +kernel
private theorem r2545G152 : Budget r2545Packed 2545 r2545Den 2432 16 64 := by decide +kernel
private theorem r2545G153 : Budget r2545Packed 2545 r2545Den 2448 16 69 := by decide +kernel
private theorem r2545G154 : Budget r2545Packed 2545 r2545Den 2464 16 33 := by decide +kernel
private theorem r2545G155 : Budget r2545Packed 2545 r2545Den 2480 16 63 := by decide +kernel
private theorem r2545G156 : Budget r2545Packed 2545 r2545Den 2496 16 53 := by decide +kernel
private theorem r2545G157 : Budget r2545Packed 2545 r2545Den 2512 16 115 := by decide +kernel
private theorem r2545G158 : Budget r2545Packed 2545 r2545Den 2528 16 60 := by decide +kernel
private theorem r2545G159 : Budget r2545Packed 2545 r2545Den 2544 16 60 := by decide +kernel
private theorem r2545G160 : Budget r2545Packed 2545 r2545Den 2560 16 137 := by decide +kernel
private theorem r2545G161 : Budget r2545Packed 2545 r2545Den 2576 16 157 := by decide +kernel
private theorem r2545G162 : Budget r2545Packed 2545 r2545Den 2592 16 193 := by decide +kernel
private theorem r2545G163 : Budget r2545Packed 2545 r2545Den 2608 16 195 := by decide +kernel
private theorem r2545G164 : Budget r2545Packed 2545 r2545Den 2624 16 162 := by decide +kernel
private theorem r2545G165 : Budget r2545Packed 2545 r2545Den 2640 16 665 := by decide +kernel
private theorem r2545G166 : Budget r2545Packed 2545 r2545Den 2656 16 421 := by decide +kernel
private theorem r2545G167 : Budget r2545Packed 2545 r2545Den 2672 16 317 := by decide +kernel
private theorem r2545G168 : Budget r2545Packed 2545 r2545Den 2688 16 12 := by decide +kernel
private theorem r2545G169 : Budget r2545Packed 2545 r2545Den 2704 4 0 := by decide +kernel
private theorem r2545S2304N32 : Budget r2545Packed 2545 r2545Den 2304 32 2 := @join r2545Packed 2545 r2545Den 2304 16 16 1 1 r2545G144 r2545G145
private theorem r2545S2336N32 : Budget r2545Packed 2545 r2545Den 2336 32 2 := @join r2545Packed 2545 r2545Den 2336 16 16 1 1 r2545G146 r2545G147
private theorem r2545S2368N32 : Budget r2545Packed 2545 r2545Den 2368 32 139 := @join r2545Packed 2545 r2545Den 2368 16 16 4 135 r2545G148 r2545G149
private theorem r2545S2400N32 : Budget r2545Packed 2545 r2545Den 2400 32 151 := @join r2545Packed 2545 r2545Den 2400 16 16 62 89 r2545G150 r2545G151
private theorem r2545S2432N32 : Budget r2545Packed 2545 r2545Den 2432 32 133 := @join r2545Packed 2545 r2545Den 2432 16 16 64 69 r2545G152 r2545G153
private theorem r2545S2464N32 : Budget r2545Packed 2545 r2545Den 2464 32 96 := @join r2545Packed 2545 r2545Den 2464 16 16 33 63 r2545G154 r2545G155
private theorem r2545S2496N32 : Budget r2545Packed 2545 r2545Den 2496 32 168 := @join r2545Packed 2545 r2545Den 2496 16 16 53 115 r2545G156 r2545G157
private theorem r2545S2528N32 : Budget r2545Packed 2545 r2545Den 2528 32 120 := @join r2545Packed 2545 r2545Den 2528 16 16 60 60 r2545G158 r2545G159
private theorem r2545S2560N32 : Budget r2545Packed 2545 r2545Den 2560 32 294 := @join r2545Packed 2545 r2545Den 2560 16 16 137 157 r2545G160 r2545G161
private theorem r2545S2592N32 : Budget r2545Packed 2545 r2545Den 2592 32 388 := @join r2545Packed 2545 r2545Den 2592 16 16 193 195 r2545G162 r2545G163
private theorem r2545S2624N32 : Budget r2545Packed 2545 r2545Den 2624 32 827 := @join r2545Packed 2545 r2545Den 2624 16 16 162 665 r2545G164 r2545G165
private theorem r2545S2656N32 : Budget r2545Packed 2545 r2545Den 2656 32 738 := @join r2545Packed 2545 r2545Den 2656 16 16 421 317 r2545G166 r2545G167
private theorem r2545S2688N20 : Budget r2545Packed 2545 r2545Den 2688 20 12 := @join r2545Packed 2545 r2545Den 2688 16 4 12 0 r2545G168 r2545G169
private theorem r2545S2304N64 : Budget r2545Packed 2545 r2545Den 2304 64 4 := @join r2545Packed 2545 r2545Den 2304 32 32 2 2 r2545S2304N32 r2545S2336N32
private theorem r2545S2368N64 : Budget r2545Packed 2545 r2545Den 2368 64 290 := @join r2545Packed 2545 r2545Den 2368 32 32 139 151 r2545S2368N32 r2545S2400N32
private theorem r2545S2432N64 : Budget r2545Packed 2545 r2545Den 2432 64 229 := @join r2545Packed 2545 r2545Den 2432 32 32 133 96 r2545S2432N32 r2545S2464N32
private theorem r2545S2496N64 : Budget r2545Packed 2545 r2545Den 2496 64 288 := @join r2545Packed 2545 r2545Den 2496 32 32 168 120 r2545S2496N32 r2545S2528N32
private theorem r2545S2560N64 : Budget r2545Packed 2545 r2545Den 2560 64 682 := @join r2545Packed 2545 r2545Den 2560 32 32 294 388 r2545S2560N32 r2545S2592N32
private theorem r2545S2624N64 : Budget r2545Packed 2545 r2545Den 2624 64 1565 := @join r2545Packed 2545 r2545Den 2624 32 32 827 738 r2545S2624N32 r2545S2656N32
private theorem r2545S2304N128 : Budget r2545Packed 2545 r2545Den 2304 128 294 := @join r2545Packed 2545 r2545Den 2304 64 64 4 290 r2545S2304N64 r2545S2368N64
private theorem r2545S2432N128 : Budget r2545Packed 2545 r2545Den 2432 128 517 := @join r2545Packed 2545 r2545Den 2432 64 64 229 288 r2545S2432N64 r2545S2496N64
private theorem r2545S2560N128 : Budget r2545Packed 2545 r2545Den 2560 128 2247 := @join r2545Packed 2545 r2545Den 2560 64 64 682 1565 r2545S2560N64 r2545S2624N64
private theorem r2545S2304N256 : Budget r2545Packed 2545 r2545Den 2304 256 811 := @join r2545Packed 2545 r2545Den 2304 128 128 294 517 r2545S2304N128 r2545S2432N128
private theorem r2545S2560N148 : Budget r2545Packed 2545 r2545Den 2560 148 2259 := @join r2545Packed 2545 r2545Den 2560 128 20 2247 12 r2545S2560N128 r2545S2688N20
private theorem r2545S2304N404 : Budget r2545Packed 2545 r2545Den 2304 404 3070 := @join r2545Packed 2545 r2545Den 2304 256 148 811 2259 r2545S2304N256 r2545S2560N148
theorem r2545Part3 : Budget r2545Packed 2545 r2545Den 2304 404 3070 := r2545S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
