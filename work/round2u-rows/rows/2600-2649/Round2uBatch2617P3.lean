import Round2uBatch2617Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2617G144 : Budget r2617Packed 2617 r2617Den 2304 16 1 := by decide +kernel
private theorem r2617G145 : Budget r2617Packed 2617 r2617Den 2320 16 1 := by decide +kernel
private theorem r2617G146 : Budget r2617Packed 2617 r2617Den 2336 16 1 := by decide +kernel
private theorem r2617G147 : Budget r2617Packed 2617 r2617Den 2352 16 1 := by decide +kernel
private theorem r2617G148 : Budget r2617Packed 2617 r2617Den 2368 16 3 := by decide +kernel
private theorem r2617G149 : Budget r2617Packed 2617 r2617Den 2384 16 83 := by decide +kernel
private theorem r2617G150 : Budget r2617Packed 2617 r2617Den 2400 16 54 := by decide +kernel
private theorem r2617G151 : Budget r2617Packed 2617 r2617Den 2416 16 21 := by decide +kernel
private theorem r2617G152 : Budget r2617Packed 2617 r2617Den 2432 16 45 := by decide +kernel
private theorem r2617G153 : Budget r2617Packed 2617 r2617Den 2448 16 31 := by decide +kernel
private theorem r2617G154 : Budget r2617Packed 2617 r2617Den 2464 16 18 := by decide +kernel
private theorem r2617G155 : Budget r2617Packed 2617 r2617Den 2480 16 19 := by decide +kernel
private theorem r2617G156 : Budget r2617Packed 2617 r2617Den 2496 16 35 := by decide +kernel
private theorem r2617G157 : Budget r2617Packed 2617 r2617Den 2512 16 40 := by decide +kernel
private theorem r2617G158 : Budget r2617Packed 2617 r2617Den 2528 16 28 := by decide +kernel
private theorem r2617G159 : Budget r2617Packed 2617 r2617Den 2544 16 57 := by decide +kernel
private theorem r2617G160 : Budget r2617Packed 2617 r2617Den 2560 16 106 := by decide +kernel
private theorem r2617G161 : Budget r2617Packed 2617 r2617Den 2576 16 57 := by decide +kernel
private theorem r2617G162 : Budget r2617Packed 2617 r2617Den 2592 16 80 := by decide +kernel
private theorem r2617G163 : Budget r2617Packed 2617 r2617Den 2608 16 116 := by decide +kernel
private theorem r2617G164 : Budget r2617Packed 2617 r2617Den 2624 16 76 := by decide +kernel
private theorem r2617G165 : Budget r2617Packed 2617 r2617Den 2640 16 193 := by decide +kernel
private theorem r2617G166 : Budget r2617Packed 2617 r2617Den 2656 16 299 := by decide +kernel
private theorem r2617G167 : Budget r2617Packed 2617 r2617Den 2672 16 243 := by decide +kernel
private theorem r2617G168 : Budget r2617Packed 2617 r2617Den 2688 16 6 := by decide +kernel
private theorem r2617G169 : Budget r2617Packed 2617 r2617Den 2704 4 0 := by decide +kernel
private theorem r2617S2304N32 : Budget r2617Packed 2617 r2617Den 2304 32 2 := @join r2617Packed 2617 r2617Den 2304 16 16 1 1 r2617G144 r2617G145
private theorem r2617S2336N32 : Budget r2617Packed 2617 r2617Den 2336 32 2 := @join r2617Packed 2617 r2617Den 2336 16 16 1 1 r2617G146 r2617G147
private theorem r2617S2368N32 : Budget r2617Packed 2617 r2617Den 2368 32 86 := @join r2617Packed 2617 r2617Den 2368 16 16 3 83 r2617G148 r2617G149
private theorem r2617S2400N32 : Budget r2617Packed 2617 r2617Den 2400 32 75 := @join r2617Packed 2617 r2617Den 2400 16 16 54 21 r2617G150 r2617G151
private theorem r2617S2432N32 : Budget r2617Packed 2617 r2617Den 2432 32 76 := @join r2617Packed 2617 r2617Den 2432 16 16 45 31 r2617G152 r2617G153
private theorem r2617S2464N32 : Budget r2617Packed 2617 r2617Den 2464 32 37 := @join r2617Packed 2617 r2617Den 2464 16 16 18 19 r2617G154 r2617G155
private theorem r2617S2496N32 : Budget r2617Packed 2617 r2617Den 2496 32 75 := @join r2617Packed 2617 r2617Den 2496 16 16 35 40 r2617G156 r2617G157
private theorem r2617S2528N32 : Budget r2617Packed 2617 r2617Den 2528 32 85 := @join r2617Packed 2617 r2617Den 2528 16 16 28 57 r2617G158 r2617G159
private theorem r2617S2560N32 : Budget r2617Packed 2617 r2617Den 2560 32 163 := @join r2617Packed 2617 r2617Den 2560 16 16 106 57 r2617G160 r2617G161
private theorem r2617S2592N32 : Budget r2617Packed 2617 r2617Den 2592 32 196 := @join r2617Packed 2617 r2617Den 2592 16 16 80 116 r2617G162 r2617G163
private theorem r2617S2624N32 : Budget r2617Packed 2617 r2617Den 2624 32 269 := @join r2617Packed 2617 r2617Den 2624 16 16 76 193 r2617G164 r2617G165
private theorem r2617S2656N32 : Budget r2617Packed 2617 r2617Den 2656 32 542 := @join r2617Packed 2617 r2617Den 2656 16 16 299 243 r2617G166 r2617G167
private theorem r2617S2688N20 : Budget r2617Packed 2617 r2617Den 2688 20 6 := @join r2617Packed 2617 r2617Den 2688 16 4 6 0 r2617G168 r2617G169
private theorem r2617S2304N64 : Budget r2617Packed 2617 r2617Den 2304 64 4 := @join r2617Packed 2617 r2617Den 2304 32 32 2 2 r2617S2304N32 r2617S2336N32
private theorem r2617S2368N64 : Budget r2617Packed 2617 r2617Den 2368 64 161 := @join r2617Packed 2617 r2617Den 2368 32 32 86 75 r2617S2368N32 r2617S2400N32
private theorem r2617S2432N64 : Budget r2617Packed 2617 r2617Den 2432 64 113 := @join r2617Packed 2617 r2617Den 2432 32 32 76 37 r2617S2432N32 r2617S2464N32
private theorem r2617S2496N64 : Budget r2617Packed 2617 r2617Den 2496 64 160 := @join r2617Packed 2617 r2617Den 2496 32 32 75 85 r2617S2496N32 r2617S2528N32
private theorem r2617S2560N64 : Budget r2617Packed 2617 r2617Den 2560 64 359 := @join r2617Packed 2617 r2617Den 2560 32 32 163 196 r2617S2560N32 r2617S2592N32
private theorem r2617S2624N64 : Budget r2617Packed 2617 r2617Den 2624 64 811 := @join r2617Packed 2617 r2617Den 2624 32 32 269 542 r2617S2624N32 r2617S2656N32
private theorem r2617S2304N128 : Budget r2617Packed 2617 r2617Den 2304 128 165 := @join r2617Packed 2617 r2617Den 2304 64 64 4 161 r2617S2304N64 r2617S2368N64
private theorem r2617S2432N128 : Budget r2617Packed 2617 r2617Den 2432 128 273 := @join r2617Packed 2617 r2617Den 2432 64 64 113 160 r2617S2432N64 r2617S2496N64
private theorem r2617S2560N128 : Budget r2617Packed 2617 r2617Den 2560 128 1170 := @join r2617Packed 2617 r2617Den 2560 64 64 359 811 r2617S2560N64 r2617S2624N64
private theorem r2617S2304N256 : Budget r2617Packed 2617 r2617Den 2304 256 438 := @join r2617Packed 2617 r2617Den 2304 128 128 165 273 r2617S2304N128 r2617S2432N128
private theorem r2617S2560N148 : Budget r2617Packed 2617 r2617Den 2560 148 1176 := @join r2617Packed 2617 r2617Den 2560 128 20 1170 6 r2617S2560N128 r2617S2688N20
private theorem r2617S2304N404 : Budget r2617Packed 2617 r2617Den 2304 404 1614 := @join r2617Packed 2617 r2617Den 2304 256 148 438 1176 r2617S2304N256 r2617S2560N148
theorem r2617Part3 : Budget r2617Packed 2617 r2617Den 2304 404 1614 := r2617S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
