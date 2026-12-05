import Round2uBatch2538Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2538G144 : Budget r2538Packed 2538 r2538Den 2304 16 1 := by decide +kernel
private theorem r2538G145 : Budget r2538Packed 2538 r2538Den 2320 16 1 := by decide +kernel
private theorem r2538G146 : Budget r2538Packed 2538 r2538Den 2336 16 1 := by decide +kernel
private theorem r2538G147 : Budget r2538Packed 2538 r2538Den 2352 16 1 := by decide +kernel
private theorem r2538G148 : Budget r2538Packed 2538 r2538Den 2368 16 5 := by decide +kernel
private theorem r2538G149 : Budget r2538Packed 2538 r2538Den 2384 16 188 := by decide +kernel
private theorem r2538G150 : Budget r2538Packed 2538 r2538Den 2400 16 112 := by decide +kernel
private theorem r2538G151 : Budget r2538Packed 2538 r2538Den 2416 16 196 := by decide +kernel
private theorem r2538G152 : Budget r2538Packed 2538 r2538Den 2432 16 144 := by decide +kernel
private theorem r2538G153 : Budget r2538Packed 2538 r2538Den 2448 16 103 := by decide +kernel
private theorem r2538G154 : Budget r2538Packed 2538 r2538Den 2464 16 114 := by decide +kernel
private theorem r2538G155 : Budget r2538Packed 2538 r2538Den 2480 16 101 := by decide +kernel
private theorem r2538G156 : Budget r2538Packed 2538 r2538Den 2496 16 118 := by decide +kernel
private theorem r2538G157 : Budget r2538Packed 2538 r2538Den 2512 16 116 := by decide +kernel
private theorem r2538G158 : Budget r2538Packed 2538 r2538Den 2528 16 155 := by decide +kernel
private theorem r2538G159 : Budget r2538Packed 2538 r2538Den 2544 16 179 := by decide +kernel
private theorem r2538G160 : Budget r2538Packed 2538 r2538Den 2560 16 264 := by decide +kernel
private theorem r2538G161 : Budget r2538Packed 2538 r2538Den 2576 16 390 := by decide +kernel
private theorem r2538G162 : Budget r2538Packed 2538 r2538Den 2592 16 227 := by decide +kernel
private theorem r2538G163 : Budget r2538Packed 2538 r2538Den 2608 16 374 := by decide +kernel
private theorem r2538G164 : Budget r2538Packed 2538 r2538Den 2624 16 565 := by decide +kernel
private theorem r2538G165 : Budget r2538Packed 2538 r2538Den 2640 16 305 := by decide +kernel
private theorem r2538G166 : Budget r2538Packed 2538 r2538Den 2656 16 1155 := by decide +kernel
private theorem r2538G167 : Budget r2538Packed 2538 r2538Den 2672 16 792 := by decide +kernel
private theorem r2538G168 : Budget r2538Packed 2538 r2538Den 2688 16 17 := by decide +kernel
private theorem r2538G169 : Budget r2538Packed 2538 r2538Den 2704 4 0 := by decide +kernel
private theorem r2538S2304N32 : Budget r2538Packed 2538 r2538Den 2304 32 2 := @join r2538Packed 2538 r2538Den 2304 16 16 1 1 r2538G144 r2538G145
private theorem r2538S2336N32 : Budget r2538Packed 2538 r2538Den 2336 32 2 := @join r2538Packed 2538 r2538Den 2336 16 16 1 1 r2538G146 r2538G147
private theorem r2538S2368N32 : Budget r2538Packed 2538 r2538Den 2368 32 193 := @join r2538Packed 2538 r2538Den 2368 16 16 5 188 r2538G148 r2538G149
private theorem r2538S2400N32 : Budget r2538Packed 2538 r2538Den 2400 32 308 := @join r2538Packed 2538 r2538Den 2400 16 16 112 196 r2538G150 r2538G151
private theorem r2538S2432N32 : Budget r2538Packed 2538 r2538Den 2432 32 247 := @join r2538Packed 2538 r2538Den 2432 16 16 144 103 r2538G152 r2538G153
private theorem r2538S2464N32 : Budget r2538Packed 2538 r2538Den 2464 32 215 := @join r2538Packed 2538 r2538Den 2464 16 16 114 101 r2538G154 r2538G155
private theorem r2538S2496N32 : Budget r2538Packed 2538 r2538Den 2496 32 234 := @join r2538Packed 2538 r2538Den 2496 16 16 118 116 r2538G156 r2538G157
private theorem r2538S2528N32 : Budget r2538Packed 2538 r2538Den 2528 32 334 := @join r2538Packed 2538 r2538Den 2528 16 16 155 179 r2538G158 r2538G159
private theorem r2538S2560N32 : Budget r2538Packed 2538 r2538Den 2560 32 654 := @join r2538Packed 2538 r2538Den 2560 16 16 264 390 r2538G160 r2538G161
private theorem r2538S2592N32 : Budget r2538Packed 2538 r2538Den 2592 32 601 := @join r2538Packed 2538 r2538Den 2592 16 16 227 374 r2538G162 r2538G163
private theorem r2538S2624N32 : Budget r2538Packed 2538 r2538Den 2624 32 870 := @join r2538Packed 2538 r2538Den 2624 16 16 565 305 r2538G164 r2538G165
private theorem r2538S2656N32 : Budget r2538Packed 2538 r2538Den 2656 32 1947 := @join r2538Packed 2538 r2538Den 2656 16 16 1155 792 r2538G166 r2538G167
private theorem r2538S2688N20 : Budget r2538Packed 2538 r2538Den 2688 20 17 := @join r2538Packed 2538 r2538Den 2688 16 4 17 0 r2538G168 r2538G169
private theorem r2538S2304N64 : Budget r2538Packed 2538 r2538Den 2304 64 4 := @join r2538Packed 2538 r2538Den 2304 32 32 2 2 r2538S2304N32 r2538S2336N32
private theorem r2538S2368N64 : Budget r2538Packed 2538 r2538Den 2368 64 501 := @join r2538Packed 2538 r2538Den 2368 32 32 193 308 r2538S2368N32 r2538S2400N32
private theorem r2538S2432N64 : Budget r2538Packed 2538 r2538Den 2432 64 462 := @join r2538Packed 2538 r2538Den 2432 32 32 247 215 r2538S2432N32 r2538S2464N32
private theorem r2538S2496N64 : Budget r2538Packed 2538 r2538Den 2496 64 568 := @join r2538Packed 2538 r2538Den 2496 32 32 234 334 r2538S2496N32 r2538S2528N32
private theorem r2538S2560N64 : Budget r2538Packed 2538 r2538Den 2560 64 1255 := @join r2538Packed 2538 r2538Den 2560 32 32 654 601 r2538S2560N32 r2538S2592N32
private theorem r2538S2624N64 : Budget r2538Packed 2538 r2538Den 2624 64 2817 := @join r2538Packed 2538 r2538Den 2624 32 32 870 1947 r2538S2624N32 r2538S2656N32
private theorem r2538S2304N128 : Budget r2538Packed 2538 r2538Den 2304 128 505 := @join r2538Packed 2538 r2538Den 2304 64 64 4 501 r2538S2304N64 r2538S2368N64
private theorem r2538S2432N128 : Budget r2538Packed 2538 r2538Den 2432 128 1030 := @join r2538Packed 2538 r2538Den 2432 64 64 462 568 r2538S2432N64 r2538S2496N64
private theorem r2538S2560N128 : Budget r2538Packed 2538 r2538Den 2560 128 4072 := @join r2538Packed 2538 r2538Den 2560 64 64 1255 2817 r2538S2560N64 r2538S2624N64
private theorem r2538S2304N256 : Budget r2538Packed 2538 r2538Den 2304 256 1535 := @join r2538Packed 2538 r2538Den 2304 128 128 505 1030 r2538S2304N128 r2538S2432N128
private theorem r2538S2560N148 : Budget r2538Packed 2538 r2538Den 2560 148 4089 := @join r2538Packed 2538 r2538Den 2560 128 20 4072 17 r2538S2560N128 r2538S2688N20
private theorem r2538S2304N404 : Budget r2538Packed 2538 r2538Den 2304 404 5624 := @join r2538Packed 2538 r2538Den 2304 256 148 1535 4089 r2538S2304N256 r2538S2560N148
theorem r2538Part3 : Budget r2538Packed 2538 r2538Den 2304 404 5624 := r2538S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
