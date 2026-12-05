import Round2uBatch2529Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2529G144 : Budget r2529Packed 2529 r2529Den 2304 16 1 := by decide +kernel
private theorem r2529G145 : Budget r2529Packed 2529 r2529Den 2320 16 1 := by decide +kernel
private theorem r2529G146 : Budget r2529Packed 2529 r2529Den 2336 16 1 := by decide +kernel
private theorem r2529G147 : Budget r2529Packed 2529 r2529Den 2352 16 1 := by decide +kernel
private theorem r2529G148 : Budget r2529Packed 2529 r2529Den 2368 16 3 := by decide +kernel
private theorem r2529G149 : Budget r2529Packed 2529 r2529Den 2384 16 79 := by decide +kernel
private theorem r2529G150 : Budget r2529Packed 2529 r2529Den 2400 16 60 := by decide +kernel
private theorem r2529G151 : Budget r2529Packed 2529 r2529Den 2416 16 105 := by decide +kernel
private theorem r2529G152 : Budget r2529Packed 2529 r2529Den 2432 16 46 := by decide +kernel
private theorem r2529G153 : Budget r2529Packed 2529 r2529Den 2448 16 56 := by decide +kernel
private theorem r2529G154 : Budget r2529Packed 2529 r2529Den 2464 16 67 := by decide +kernel
private theorem r2529G155 : Budget r2529Packed 2529 r2529Den 2480 16 43 := by decide +kernel
private theorem r2529G156 : Budget r2529Packed 2529 r2529Den 2496 16 95 := by decide +kernel
private theorem r2529G157 : Budget r2529Packed 2529 r2529Den 2512 16 61 := by decide +kernel
private theorem r2529G158 : Budget r2529Packed 2529 r2529Den 2528 16 55 := by decide +kernel
private theorem r2529G159 : Budget r2529Packed 2529 r2529Den 2544 16 77 := by decide +kernel
private theorem r2529G160 : Budget r2529Packed 2529 r2529Den 2560 16 86 := by decide +kernel
private theorem r2529G161 : Budget r2529Packed 2529 r2529Den 2576 16 91 := by decide +kernel
private theorem r2529G162 : Budget r2529Packed 2529 r2529Den 2592 16 219 := by decide +kernel
private theorem r2529G163 : Budget r2529Packed 2529 r2529Den 2608 16 391 := by decide +kernel
private theorem r2529G164 : Budget r2529Packed 2529 r2529Den 2624 16 602 := by decide +kernel
private theorem r2529G165 : Budget r2529Packed 2529 r2529Den 2640 16 600 := by decide +kernel
private theorem r2529G166 : Budget r2529Packed 2529 r2529Den 2656 16 579 := by decide +kernel
private theorem r2529G167 : Budget r2529Packed 2529 r2529Den 2672 16 455 := by decide +kernel
private theorem r2529G168 : Budget r2529Packed 2529 r2529Den 2688 16 14 := by decide +kernel
private theorem r2529G169 : Budget r2529Packed 2529 r2529Den 2704 4 0 := by decide +kernel
private theorem r2529S2304N32 : Budget r2529Packed 2529 r2529Den 2304 32 2 := @join r2529Packed 2529 r2529Den 2304 16 16 1 1 r2529G144 r2529G145
private theorem r2529S2336N32 : Budget r2529Packed 2529 r2529Den 2336 32 2 := @join r2529Packed 2529 r2529Den 2336 16 16 1 1 r2529G146 r2529G147
private theorem r2529S2368N32 : Budget r2529Packed 2529 r2529Den 2368 32 82 := @join r2529Packed 2529 r2529Den 2368 16 16 3 79 r2529G148 r2529G149
private theorem r2529S2400N32 : Budget r2529Packed 2529 r2529Den 2400 32 165 := @join r2529Packed 2529 r2529Den 2400 16 16 60 105 r2529G150 r2529G151
private theorem r2529S2432N32 : Budget r2529Packed 2529 r2529Den 2432 32 102 := @join r2529Packed 2529 r2529Den 2432 16 16 46 56 r2529G152 r2529G153
private theorem r2529S2464N32 : Budget r2529Packed 2529 r2529Den 2464 32 110 := @join r2529Packed 2529 r2529Den 2464 16 16 67 43 r2529G154 r2529G155
private theorem r2529S2496N32 : Budget r2529Packed 2529 r2529Den 2496 32 156 := @join r2529Packed 2529 r2529Den 2496 16 16 95 61 r2529G156 r2529G157
private theorem r2529S2528N32 : Budget r2529Packed 2529 r2529Den 2528 32 132 := @join r2529Packed 2529 r2529Den 2528 16 16 55 77 r2529G158 r2529G159
private theorem r2529S2560N32 : Budget r2529Packed 2529 r2529Den 2560 32 177 := @join r2529Packed 2529 r2529Den 2560 16 16 86 91 r2529G160 r2529G161
private theorem r2529S2592N32 : Budget r2529Packed 2529 r2529Den 2592 32 610 := @join r2529Packed 2529 r2529Den 2592 16 16 219 391 r2529G162 r2529G163
private theorem r2529S2624N32 : Budget r2529Packed 2529 r2529Den 2624 32 1202 := @join r2529Packed 2529 r2529Den 2624 16 16 602 600 r2529G164 r2529G165
private theorem r2529S2656N32 : Budget r2529Packed 2529 r2529Den 2656 32 1034 := @join r2529Packed 2529 r2529Den 2656 16 16 579 455 r2529G166 r2529G167
private theorem r2529S2688N20 : Budget r2529Packed 2529 r2529Den 2688 20 14 := @join r2529Packed 2529 r2529Den 2688 16 4 14 0 r2529G168 r2529G169
private theorem r2529S2304N64 : Budget r2529Packed 2529 r2529Den 2304 64 4 := @join r2529Packed 2529 r2529Den 2304 32 32 2 2 r2529S2304N32 r2529S2336N32
private theorem r2529S2368N64 : Budget r2529Packed 2529 r2529Den 2368 64 247 := @join r2529Packed 2529 r2529Den 2368 32 32 82 165 r2529S2368N32 r2529S2400N32
private theorem r2529S2432N64 : Budget r2529Packed 2529 r2529Den 2432 64 212 := @join r2529Packed 2529 r2529Den 2432 32 32 102 110 r2529S2432N32 r2529S2464N32
private theorem r2529S2496N64 : Budget r2529Packed 2529 r2529Den 2496 64 288 := @join r2529Packed 2529 r2529Den 2496 32 32 156 132 r2529S2496N32 r2529S2528N32
private theorem r2529S2560N64 : Budget r2529Packed 2529 r2529Den 2560 64 787 := @join r2529Packed 2529 r2529Den 2560 32 32 177 610 r2529S2560N32 r2529S2592N32
private theorem r2529S2624N64 : Budget r2529Packed 2529 r2529Den 2624 64 2236 := @join r2529Packed 2529 r2529Den 2624 32 32 1202 1034 r2529S2624N32 r2529S2656N32
private theorem r2529S2304N128 : Budget r2529Packed 2529 r2529Den 2304 128 251 := @join r2529Packed 2529 r2529Den 2304 64 64 4 247 r2529S2304N64 r2529S2368N64
private theorem r2529S2432N128 : Budget r2529Packed 2529 r2529Den 2432 128 500 := @join r2529Packed 2529 r2529Den 2432 64 64 212 288 r2529S2432N64 r2529S2496N64
private theorem r2529S2560N128 : Budget r2529Packed 2529 r2529Den 2560 128 3023 := @join r2529Packed 2529 r2529Den 2560 64 64 787 2236 r2529S2560N64 r2529S2624N64
private theorem r2529S2304N256 : Budget r2529Packed 2529 r2529Den 2304 256 751 := @join r2529Packed 2529 r2529Den 2304 128 128 251 500 r2529S2304N128 r2529S2432N128
private theorem r2529S2560N148 : Budget r2529Packed 2529 r2529Den 2560 148 3037 := @join r2529Packed 2529 r2529Den 2560 128 20 3023 14 r2529S2560N128 r2529S2688N20
private theorem r2529S2304N404 : Budget r2529Packed 2529 r2529Den 2304 404 3788 := @join r2529Packed 2529 r2529Den 2304 256 148 751 3037 r2529S2304N256 r2529S2560N148
theorem r2529Part3 : Budget r2529Packed 2529 r2529Den 2304 404 3788 := r2529S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
