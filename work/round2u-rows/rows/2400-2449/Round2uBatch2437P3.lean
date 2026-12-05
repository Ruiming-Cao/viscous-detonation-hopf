import Round2uBatch2437Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2437G144 : Budget r2437Packed 2437 r2437Den 2304 16 1 := by decide +kernel
private theorem r2437G145 : Budget r2437Packed 2437 r2437Den 2320 16 1 := by decide +kernel
private theorem r2437G146 : Budget r2437Packed 2437 r2437Den 2336 16 1 := by decide +kernel
private theorem r2437G147 : Budget r2437Packed 2437 r2437Den 2352 16 1 := by decide +kernel
private theorem r2437G148 : Budget r2437Packed 2437 r2437Den 2368 16 3 := by decide +kernel
private theorem r2437G149 : Budget r2437Packed 2437 r2437Den 2384 16 67 := by decide +kernel
private theorem r2437G150 : Budget r2437Packed 2437 r2437Den 2400 16 68 := by decide +kernel
private theorem r2437G151 : Budget r2437Packed 2437 r2437Den 2416 16 52 := by decide +kernel
private theorem r2437G152 : Budget r2437Packed 2437 r2437Den 2432 16 57 := by decide +kernel
private theorem r2437G153 : Budget r2437Packed 2437 r2437Den 2448 16 32 := by decide +kernel
private theorem r2437G154 : Budget r2437Packed 2437 r2437Den 2464 16 26 := by decide +kernel
private theorem r2437G155 : Budget r2437Packed 2437 r2437Den 2480 16 27 := by decide +kernel
private theorem r2437G156 : Budget r2437Packed 2437 r2437Den 2496 16 37 := by decide +kernel
private theorem r2437G157 : Budget r2437Packed 2437 r2437Den 2512 16 40 := by decide +kernel
private theorem r2437G158 : Budget r2437Packed 2437 r2437Den 2528 16 34 := by decide +kernel
private theorem r2437G159 : Budget r2437Packed 2437 r2437Den 2544 16 68 := by decide +kernel
private theorem r2437G160 : Budget r2437Packed 2437 r2437Den 2560 16 83 := by decide +kernel
private theorem r2437G161 : Budget r2437Packed 2437 r2437Den 2576 16 77 := by decide +kernel
private theorem r2437G162 : Budget r2437Packed 2437 r2437Den 2592 16 104 := by decide +kernel
private theorem r2437G163 : Budget r2437Packed 2437 r2437Den 2608 16 230 := by decide +kernel
private theorem r2437G164 : Budget r2437Packed 2437 r2437Den 2624 16 227 := by decide +kernel
private theorem r2437G165 : Budget r2437Packed 2437 r2437Den 2640 16 336 := by decide +kernel
private theorem r2437G166 : Budget r2437Packed 2437 r2437Den 2656 16 398 := by decide +kernel
private theorem r2437G167 : Budget r2437Packed 2437 r2437Den 2672 16 241 := by decide +kernel
private theorem r2437G168 : Budget r2437Packed 2437 r2437Den 2688 16 9 := by decide +kernel
private theorem r2437G169 : Budget r2437Packed 2437 r2437Den 2704 4 0 := by decide +kernel
private theorem r2437S2304N32 : Budget r2437Packed 2437 r2437Den 2304 32 2 := @join r2437Packed 2437 r2437Den 2304 16 16 1 1 r2437G144 r2437G145
private theorem r2437S2336N32 : Budget r2437Packed 2437 r2437Den 2336 32 2 := @join r2437Packed 2437 r2437Den 2336 16 16 1 1 r2437G146 r2437G147
private theorem r2437S2368N32 : Budget r2437Packed 2437 r2437Den 2368 32 70 := @join r2437Packed 2437 r2437Den 2368 16 16 3 67 r2437G148 r2437G149
private theorem r2437S2400N32 : Budget r2437Packed 2437 r2437Den 2400 32 120 := @join r2437Packed 2437 r2437Den 2400 16 16 68 52 r2437G150 r2437G151
private theorem r2437S2432N32 : Budget r2437Packed 2437 r2437Den 2432 32 89 := @join r2437Packed 2437 r2437Den 2432 16 16 57 32 r2437G152 r2437G153
private theorem r2437S2464N32 : Budget r2437Packed 2437 r2437Den 2464 32 53 := @join r2437Packed 2437 r2437Den 2464 16 16 26 27 r2437G154 r2437G155
private theorem r2437S2496N32 : Budget r2437Packed 2437 r2437Den 2496 32 77 := @join r2437Packed 2437 r2437Den 2496 16 16 37 40 r2437G156 r2437G157
private theorem r2437S2528N32 : Budget r2437Packed 2437 r2437Den 2528 32 102 := @join r2437Packed 2437 r2437Den 2528 16 16 34 68 r2437G158 r2437G159
private theorem r2437S2560N32 : Budget r2437Packed 2437 r2437Den 2560 32 160 := @join r2437Packed 2437 r2437Den 2560 16 16 83 77 r2437G160 r2437G161
private theorem r2437S2592N32 : Budget r2437Packed 2437 r2437Den 2592 32 334 := @join r2437Packed 2437 r2437Den 2592 16 16 104 230 r2437G162 r2437G163
private theorem r2437S2624N32 : Budget r2437Packed 2437 r2437Den 2624 32 563 := @join r2437Packed 2437 r2437Den 2624 16 16 227 336 r2437G164 r2437G165
private theorem r2437S2656N32 : Budget r2437Packed 2437 r2437Den 2656 32 639 := @join r2437Packed 2437 r2437Den 2656 16 16 398 241 r2437G166 r2437G167
private theorem r2437S2688N20 : Budget r2437Packed 2437 r2437Den 2688 20 9 := @join r2437Packed 2437 r2437Den 2688 16 4 9 0 r2437G168 r2437G169
private theorem r2437S2304N64 : Budget r2437Packed 2437 r2437Den 2304 64 4 := @join r2437Packed 2437 r2437Den 2304 32 32 2 2 r2437S2304N32 r2437S2336N32
private theorem r2437S2368N64 : Budget r2437Packed 2437 r2437Den 2368 64 190 := @join r2437Packed 2437 r2437Den 2368 32 32 70 120 r2437S2368N32 r2437S2400N32
private theorem r2437S2432N64 : Budget r2437Packed 2437 r2437Den 2432 64 142 := @join r2437Packed 2437 r2437Den 2432 32 32 89 53 r2437S2432N32 r2437S2464N32
private theorem r2437S2496N64 : Budget r2437Packed 2437 r2437Den 2496 64 179 := @join r2437Packed 2437 r2437Den 2496 32 32 77 102 r2437S2496N32 r2437S2528N32
private theorem r2437S2560N64 : Budget r2437Packed 2437 r2437Den 2560 64 494 := @join r2437Packed 2437 r2437Den 2560 32 32 160 334 r2437S2560N32 r2437S2592N32
private theorem r2437S2624N64 : Budget r2437Packed 2437 r2437Den 2624 64 1202 := @join r2437Packed 2437 r2437Den 2624 32 32 563 639 r2437S2624N32 r2437S2656N32
private theorem r2437S2304N128 : Budget r2437Packed 2437 r2437Den 2304 128 194 := @join r2437Packed 2437 r2437Den 2304 64 64 4 190 r2437S2304N64 r2437S2368N64
private theorem r2437S2432N128 : Budget r2437Packed 2437 r2437Den 2432 128 321 := @join r2437Packed 2437 r2437Den 2432 64 64 142 179 r2437S2432N64 r2437S2496N64
private theorem r2437S2560N128 : Budget r2437Packed 2437 r2437Den 2560 128 1696 := @join r2437Packed 2437 r2437Den 2560 64 64 494 1202 r2437S2560N64 r2437S2624N64
private theorem r2437S2304N256 : Budget r2437Packed 2437 r2437Den 2304 256 515 := @join r2437Packed 2437 r2437Den 2304 128 128 194 321 r2437S2304N128 r2437S2432N128
private theorem r2437S2560N148 : Budget r2437Packed 2437 r2437Den 2560 148 1705 := @join r2437Packed 2437 r2437Den 2560 128 20 1696 9 r2437S2560N128 r2437S2688N20
private theorem r2437S2304N404 : Budget r2437Packed 2437 r2437Den 2304 404 2220 := @join r2437Packed 2437 r2437Den 2304 256 148 515 1705 r2437S2304N256 r2437S2560N148
theorem r2437Part3 : Budget r2437Packed 2437 r2437Den 2304 404 2220 := r2437S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
