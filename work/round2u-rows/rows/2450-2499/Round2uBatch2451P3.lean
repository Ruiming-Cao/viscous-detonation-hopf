import Round2uBatch2451Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2451G144 : Budget r2451Packed 2451 r2451Den 2304 16 1 := by decide +kernel
private theorem r2451G145 : Budget r2451Packed 2451 r2451Den 2320 16 1 := by decide +kernel
private theorem r2451G146 : Budget r2451Packed 2451 r2451Den 2336 16 1 := by decide +kernel
private theorem r2451G147 : Budget r2451Packed 2451 r2451Den 2352 16 1 := by decide +kernel
private theorem r2451G148 : Budget r2451Packed 2451 r2451Den 2368 16 2 := by decide +kernel
private theorem r2451G149 : Budget r2451Packed 2451 r2451Den 2384 16 44 := by decide +kernel
private theorem r2451G150 : Budget r2451Packed 2451 r2451Den 2400 16 35 := by decide +kernel
private theorem r2451G151 : Budget r2451Packed 2451 r2451Den 2416 16 40 := by decide +kernel
private theorem r2451G152 : Budget r2451Packed 2451 r2451Den 2432 16 47 := by decide +kernel
private theorem r2451G153 : Budget r2451Packed 2451 r2451Den 2448 16 40 := by decide +kernel
private theorem r2451G154 : Budget r2451Packed 2451 r2451Den 2464 16 20 := by decide +kernel
private theorem r2451G155 : Budget r2451Packed 2451 r2451Den 2480 16 23 := by decide +kernel
private theorem r2451G156 : Budget r2451Packed 2451 r2451Den 2496 16 13 := by decide +kernel
private theorem r2451G157 : Budget r2451Packed 2451 r2451Den 2512 16 19 := by decide +kernel
private theorem r2451G158 : Budget r2451Packed 2451 r2451Den 2528 16 28 := by decide +kernel
private theorem r2451G159 : Budget r2451Packed 2451 r2451Den 2544 16 17 := by decide +kernel
private theorem r2451G160 : Budget r2451Packed 2451 r2451Den 2560 16 48 := by decide +kernel
private theorem r2451G161 : Budget r2451Packed 2451 r2451Den 2576 16 75 := by decide +kernel
private theorem r2451G162 : Budget r2451Packed 2451 r2451Den 2592 16 83 := by decide +kernel
private theorem r2451G163 : Budget r2451Packed 2451 r2451Den 2608 16 88 := by decide +kernel
private theorem r2451G164 : Budget r2451Packed 2451 r2451Den 2624 16 75 := by decide +kernel
private theorem r2451G165 : Budget r2451Packed 2451 r2451Den 2640 16 223 := by decide +kernel
private theorem r2451G166 : Budget r2451Packed 2451 r2451Den 2656 16 318 := by decide +kernel
private theorem r2451G167 : Budget r2451Packed 2451 r2451Den 2672 16 285 := by decide +kernel
private theorem r2451G168 : Budget r2451Packed 2451 r2451Den 2688 16 4 := by decide +kernel
private theorem r2451G169 : Budget r2451Packed 2451 r2451Den 2704 4 0 := by decide +kernel
private theorem r2451S2304N32 : Budget r2451Packed 2451 r2451Den 2304 32 2 := @join r2451Packed 2451 r2451Den 2304 16 16 1 1 r2451G144 r2451G145
private theorem r2451S2336N32 : Budget r2451Packed 2451 r2451Den 2336 32 2 := @join r2451Packed 2451 r2451Den 2336 16 16 1 1 r2451G146 r2451G147
private theorem r2451S2368N32 : Budget r2451Packed 2451 r2451Den 2368 32 46 := @join r2451Packed 2451 r2451Den 2368 16 16 2 44 r2451G148 r2451G149
private theorem r2451S2400N32 : Budget r2451Packed 2451 r2451Den 2400 32 75 := @join r2451Packed 2451 r2451Den 2400 16 16 35 40 r2451G150 r2451G151
private theorem r2451S2432N32 : Budget r2451Packed 2451 r2451Den 2432 32 87 := @join r2451Packed 2451 r2451Den 2432 16 16 47 40 r2451G152 r2451G153
private theorem r2451S2464N32 : Budget r2451Packed 2451 r2451Den 2464 32 43 := @join r2451Packed 2451 r2451Den 2464 16 16 20 23 r2451G154 r2451G155
private theorem r2451S2496N32 : Budget r2451Packed 2451 r2451Den 2496 32 32 := @join r2451Packed 2451 r2451Den 2496 16 16 13 19 r2451G156 r2451G157
private theorem r2451S2528N32 : Budget r2451Packed 2451 r2451Den 2528 32 45 := @join r2451Packed 2451 r2451Den 2528 16 16 28 17 r2451G158 r2451G159
private theorem r2451S2560N32 : Budget r2451Packed 2451 r2451Den 2560 32 123 := @join r2451Packed 2451 r2451Den 2560 16 16 48 75 r2451G160 r2451G161
private theorem r2451S2592N32 : Budget r2451Packed 2451 r2451Den 2592 32 171 := @join r2451Packed 2451 r2451Den 2592 16 16 83 88 r2451G162 r2451G163
private theorem r2451S2624N32 : Budget r2451Packed 2451 r2451Den 2624 32 298 := @join r2451Packed 2451 r2451Den 2624 16 16 75 223 r2451G164 r2451G165
private theorem r2451S2656N32 : Budget r2451Packed 2451 r2451Den 2656 32 603 := @join r2451Packed 2451 r2451Den 2656 16 16 318 285 r2451G166 r2451G167
private theorem r2451S2688N20 : Budget r2451Packed 2451 r2451Den 2688 20 4 := @join r2451Packed 2451 r2451Den 2688 16 4 4 0 r2451G168 r2451G169
private theorem r2451S2304N64 : Budget r2451Packed 2451 r2451Den 2304 64 4 := @join r2451Packed 2451 r2451Den 2304 32 32 2 2 r2451S2304N32 r2451S2336N32
private theorem r2451S2368N64 : Budget r2451Packed 2451 r2451Den 2368 64 121 := @join r2451Packed 2451 r2451Den 2368 32 32 46 75 r2451S2368N32 r2451S2400N32
private theorem r2451S2432N64 : Budget r2451Packed 2451 r2451Den 2432 64 130 := @join r2451Packed 2451 r2451Den 2432 32 32 87 43 r2451S2432N32 r2451S2464N32
private theorem r2451S2496N64 : Budget r2451Packed 2451 r2451Den 2496 64 77 := @join r2451Packed 2451 r2451Den 2496 32 32 32 45 r2451S2496N32 r2451S2528N32
private theorem r2451S2560N64 : Budget r2451Packed 2451 r2451Den 2560 64 294 := @join r2451Packed 2451 r2451Den 2560 32 32 123 171 r2451S2560N32 r2451S2592N32
private theorem r2451S2624N64 : Budget r2451Packed 2451 r2451Den 2624 64 901 := @join r2451Packed 2451 r2451Den 2624 32 32 298 603 r2451S2624N32 r2451S2656N32
private theorem r2451S2304N128 : Budget r2451Packed 2451 r2451Den 2304 128 125 := @join r2451Packed 2451 r2451Den 2304 64 64 4 121 r2451S2304N64 r2451S2368N64
private theorem r2451S2432N128 : Budget r2451Packed 2451 r2451Den 2432 128 207 := @join r2451Packed 2451 r2451Den 2432 64 64 130 77 r2451S2432N64 r2451S2496N64
private theorem r2451S2560N128 : Budget r2451Packed 2451 r2451Den 2560 128 1195 := @join r2451Packed 2451 r2451Den 2560 64 64 294 901 r2451S2560N64 r2451S2624N64
private theorem r2451S2304N256 : Budget r2451Packed 2451 r2451Den 2304 256 332 := @join r2451Packed 2451 r2451Den 2304 128 128 125 207 r2451S2304N128 r2451S2432N128
private theorem r2451S2560N148 : Budget r2451Packed 2451 r2451Den 2560 148 1199 := @join r2451Packed 2451 r2451Den 2560 128 20 1195 4 r2451S2560N128 r2451S2688N20
private theorem r2451S2304N404 : Budget r2451Packed 2451 r2451Den 2304 404 1531 := @join r2451Packed 2451 r2451Den 2304 256 148 332 1199 r2451S2304N256 r2451S2560N148
theorem r2451Part3 : Budget r2451Packed 2451 r2451Den 2304 404 1531 := r2451S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
