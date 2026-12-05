import Round2uBatch2523Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2523G144 : Budget r2523Packed 2523 r2523Den 2304 16 1 := by decide +kernel
private theorem r2523G145 : Budget r2523Packed 2523 r2523Den 2320 16 1 := by decide +kernel
private theorem r2523G146 : Budget r2523Packed 2523 r2523Den 2336 16 1 := by decide +kernel
private theorem r2523G147 : Budget r2523Packed 2523 r2523Den 2352 16 1 := by decide +kernel
private theorem r2523G148 : Budget r2523Packed 2523 r2523Den 2368 16 1 := by decide +kernel
private theorem r2523G149 : Budget r2523Packed 2523 r2523Den 2384 16 17 := by decide +kernel
private theorem r2523G150 : Budget r2523Packed 2523 r2523Den 2400 16 24 := by decide +kernel
private theorem r2523G151 : Budget r2523Packed 2523 r2523Den 2416 16 30 := by decide +kernel
private theorem r2523G152 : Budget r2523Packed 2523 r2523Den 2432 16 34 := by decide +kernel
private theorem r2523G153 : Budget r2523Packed 2523 r2523Den 2448 16 24 := by decide +kernel
private theorem r2523G154 : Budget r2523Packed 2523 r2523Den 2464 16 18 := by decide +kernel
private theorem r2523G155 : Budget r2523Packed 2523 r2523Den 2480 16 32 := by decide +kernel
private theorem r2523G156 : Budget r2523Packed 2523 r2523Den 2496 16 58 := by decide +kernel
private theorem r2523G157 : Budget r2523Packed 2523 r2523Den 2512 16 91 := by decide +kernel
private theorem r2523G158 : Budget r2523Packed 2523 r2523Den 2528 16 22 := by decide +kernel
private theorem r2523G159 : Budget r2523Packed 2523 r2523Den 2544 16 40 := by decide +kernel
private theorem r2523G160 : Budget r2523Packed 2523 r2523Den 2560 16 32 := by decide +kernel
private theorem r2523G161 : Budget r2523Packed 2523 r2523Den 2576 16 37 := by decide +kernel
private theorem r2523G162 : Budget r2523Packed 2523 r2523Den 2592 16 104 := by decide +kernel
private theorem r2523G163 : Budget r2523Packed 2523 r2523Den 2608 16 118 := by decide +kernel
private theorem r2523G164 : Budget r2523Packed 2523 r2523Den 2624 16 82 := by decide +kernel
private theorem r2523G165 : Budget r2523Packed 2523 r2523Den 2640 16 136 := by decide +kernel
private theorem r2523G166 : Budget r2523Packed 2523 r2523Den 2656 16 157 := by decide +kernel
private theorem r2523G167 : Budget r2523Packed 2523 r2523Den 2672 16 248 := by decide +kernel
private theorem r2523G168 : Budget r2523Packed 2523 r2523Den 2688 16 4 := by decide +kernel
private theorem r2523G169 : Budget r2523Packed 2523 r2523Den 2704 4 0 := by decide +kernel
private theorem r2523S2304N32 : Budget r2523Packed 2523 r2523Den 2304 32 2 := @join r2523Packed 2523 r2523Den 2304 16 16 1 1 r2523G144 r2523G145
private theorem r2523S2336N32 : Budget r2523Packed 2523 r2523Den 2336 32 2 := @join r2523Packed 2523 r2523Den 2336 16 16 1 1 r2523G146 r2523G147
private theorem r2523S2368N32 : Budget r2523Packed 2523 r2523Den 2368 32 18 := @join r2523Packed 2523 r2523Den 2368 16 16 1 17 r2523G148 r2523G149
private theorem r2523S2400N32 : Budget r2523Packed 2523 r2523Den 2400 32 54 := @join r2523Packed 2523 r2523Den 2400 16 16 24 30 r2523G150 r2523G151
private theorem r2523S2432N32 : Budget r2523Packed 2523 r2523Den 2432 32 58 := @join r2523Packed 2523 r2523Den 2432 16 16 34 24 r2523G152 r2523G153
private theorem r2523S2464N32 : Budget r2523Packed 2523 r2523Den 2464 32 50 := @join r2523Packed 2523 r2523Den 2464 16 16 18 32 r2523G154 r2523G155
private theorem r2523S2496N32 : Budget r2523Packed 2523 r2523Den 2496 32 149 := @join r2523Packed 2523 r2523Den 2496 16 16 58 91 r2523G156 r2523G157
private theorem r2523S2528N32 : Budget r2523Packed 2523 r2523Den 2528 32 62 := @join r2523Packed 2523 r2523Den 2528 16 16 22 40 r2523G158 r2523G159
private theorem r2523S2560N32 : Budget r2523Packed 2523 r2523Den 2560 32 69 := @join r2523Packed 2523 r2523Den 2560 16 16 32 37 r2523G160 r2523G161
private theorem r2523S2592N32 : Budget r2523Packed 2523 r2523Den 2592 32 222 := @join r2523Packed 2523 r2523Den 2592 16 16 104 118 r2523G162 r2523G163
private theorem r2523S2624N32 : Budget r2523Packed 2523 r2523Den 2624 32 218 := @join r2523Packed 2523 r2523Den 2624 16 16 82 136 r2523G164 r2523G165
private theorem r2523S2656N32 : Budget r2523Packed 2523 r2523Den 2656 32 405 := @join r2523Packed 2523 r2523Den 2656 16 16 157 248 r2523G166 r2523G167
private theorem r2523S2688N20 : Budget r2523Packed 2523 r2523Den 2688 20 4 := @join r2523Packed 2523 r2523Den 2688 16 4 4 0 r2523G168 r2523G169
private theorem r2523S2304N64 : Budget r2523Packed 2523 r2523Den 2304 64 4 := @join r2523Packed 2523 r2523Den 2304 32 32 2 2 r2523S2304N32 r2523S2336N32
private theorem r2523S2368N64 : Budget r2523Packed 2523 r2523Den 2368 64 72 := @join r2523Packed 2523 r2523Den 2368 32 32 18 54 r2523S2368N32 r2523S2400N32
private theorem r2523S2432N64 : Budget r2523Packed 2523 r2523Den 2432 64 108 := @join r2523Packed 2523 r2523Den 2432 32 32 58 50 r2523S2432N32 r2523S2464N32
private theorem r2523S2496N64 : Budget r2523Packed 2523 r2523Den 2496 64 211 := @join r2523Packed 2523 r2523Den 2496 32 32 149 62 r2523S2496N32 r2523S2528N32
private theorem r2523S2560N64 : Budget r2523Packed 2523 r2523Den 2560 64 291 := @join r2523Packed 2523 r2523Den 2560 32 32 69 222 r2523S2560N32 r2523S2592N32
private theorem r2523S2624N64 : Budget r2523Packed 2523 r2523Den 2624 64 623 := @join r2523Packed 2523 r2523Den 2624 32 32 218 405 r2523S2624N32 r2523S2656N32
private theorem r2523S2304N128 : Budget r2523Packed 2523 r2523Den 2304 128 76 := @join r2523Packed 2523 r2523Den 2304 64 64 4 72 r2523S2304N64 r2523S2368N64
private theorem r2523S2432N128 : Budget r2523Packed 2523 r2523Den 2432 128 319 := @join r2523Packed 2523 r2523Den 2432 64 64 108 211 r2523S2432N64 r2523S2496N64
private theorem r2523S2560N128 : Budget r2523Packed 2523 r2523Den 2560 128 914 := @join r2523Packed 2523 r2523Den 2560 64 64 291 623 r2523S2560N64 r2523S2624N64
private theorem r2523S2304N256 : Budget r2523Packed 2523 r2523Den 2304 256 395 := @join r2523Packed 2523 r2523Den 2304 128 128 76 319 r2523S2304N128 r2523S2432N128
private theorem r2523S2560N148 : Budget r2523Packed 2523 r2523Den 2560 148 918 := @join r2523Packed 2523 r2523Den 2560 128 20 914 4 r2523S2560N128 r2523S2688N20
private theorem r2523S2304N404 : Budget r2523Packed 2523 r2523Den 2304 404 1313 := @join r2523Packed 2523 r2523Den 2304 256 148 395 918 r2523S2304N256 r2523S2560N148
theorem r2523Part3 : Budget r2523Packed 2523 r2523Den 2304 404 1313 := r2523S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
