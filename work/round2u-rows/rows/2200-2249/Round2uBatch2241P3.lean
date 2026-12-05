import Round2uBatch2241Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2241G144 : Budget r2241Packed 2241 r2241Den 2304 16 5 := by decide +kernel
private theorem r2241G145 : Budget r2241Packed 2241 r2241Den 2320 16 4 := by decide +kernel
private theorem r2241G146 : Budget r2241Packed 2241 r2241Den 2336 16 2 := by decide +kernel
private theorem r2241G147 : Budget r2241Packed 2241 r2241Den 2352 16 2 := by decide +kernel
private theorem r2241G148 : Budget r2241Packed 2241 r2241Den 2368 16 1 := by decide +kernel
private theorem r2241G149 : Budget r2241Packed 2241 r2241Den 2384 16 1 := by decide +kernel
private theorem r2241G150 : Budget r2241Packed 2241 r2241Den 2400 16 1 := by decide +kernel
private theorem r2241G151 : Budget r2241Packed 2241 r2241Den 2416 16 1 := by decide +kernel
private theorem r2241G152 : Budget r2241Packed 2241 r2241Den 2432 16 1 := by decide +kernel
private theorem r2241G153 : Budget r2241Packed 2241 r2241Den 2448 16 1 := by decide +kernel
private theorem r2241G154 : Budget r2241Packed 2241 r2241Den 2464 16 1 := by decide +kernel
private theorem r2241G155 : Budget r2241Packed 2241 r2241Den 2480 16 1 := by decide +kernel
private theorem r2241G156 : Budget r2241Packed 2241 r2241Den 2496 16 1 := by decide +kernel
private theorem r2241G157 : Budget r2241Packed 2241 r2241Den 2512 16 1 := by decide +kernel
private theorem r2241G158 : Budget r2241Packed 2241 r2241Den 2528 16 1 := by decide +kernel
private theorem r2241G159 : Budget r2241Packed 2241 r2241Den 2544 16 1 := by decide +kernel
private theorem r2241G160 : Budget r2241Packed 2241 r2241Den 2560 16 1 := by decide +kernel
private theorem r2241G161 : Budget r2241Packed 2241 r2241Den 2576 16 2 := by decide +kernel
private theorem r2241G162 : Budget r2241Packed 2241 r2241Den 2592 16 2 := by decide +kernel
private theorem r2241G163 : Budget r2241Packed 2241 r2241Den 2608 16 2 := by decide +kernel
private theorem r2241G164 : Budget r2241Packed 2241 r2241Den 2624 16 3 := by decide +kernel
private theorem r2241G165 : Budget r2241Packed 2241 r2241Den 2640 16 3 := by decide +kernel
private theorem r2241G166 : Budget r2241Packed 2241 r2241Den 2656 16 4 := by decide +kernel
private theorem r2241G167 : Budget r2241Packed 2241 r2241Den 2672 16 2 := by decide +kernel
private theorem r2241G168 : Budget r2241Packed 2241 r2241Den 2688 16 1 := by decide +kernel
private theorem r2241G169 : Budget r2241Packed 2241 r2241Den 2704 4 0 := by decide +kernel
private theorem r2241S2304N32 : Budget r2241Packed 2241 r2241Den 2304 32 9 := @join r2241Packed 2241 r2241Den 2304 16 16 5 4 r2241G144 r2241G145
private theorem r2241S2336N32 : Budget r2241Packed 2241 r2241Den 2336 32 4 := @join r2241Packed 2241 r2241Den 2336 16 16 2 2 r2241G146 r2241G147
private theorem r2241S2368N32 : Budget r2241Packed 2241 r2241Den 2368 32 2 := @join r2241Packed 2241 r2241Den 2368 16 16 1 1 r2241G148 r2241G149
private theorem r2241S2400N32 : Budget r2241Packed 2241 r2241Den 2400 32 2 := @join r2241Packed 2241 r2241Den 2400 16 16 1 1 r2241G150 r2241G151
private theorem r2241S2432N32 : Budget r2241Packed 2241 r2241Den 2432 32 2 := @join r2241Packed 2241 r2241Den 2432 16 16 1 1 r2241G152 r2241G153
private theorem r2241S2464N32 : Budget r2241Packed 2241 r2241Den 2464 32 2 := @join r2241Packed 2241 r2241Den 2464 16 16 1 1 r2241G154 r2241G155
private theorem r2241S2496N32 : Budget r2241Packed 2241 r2241Den 2496 32 2 := @join r2241Packed 2241 r2241Den 2496 16 16 1 1 r2241G156 r2241G157
private theorem r2241S2528N32 : Budget r2241Packed 2241 r2241Den 2528 32 2 := @join r2241Packed 2241 r2241Den 2528 16 16 1 1 r2241G158 r2241G159
private theorem r2241S2560N32 : Budget r2241Packed 2241 r2241Den 2560 32 3 := @join r2241Packed 2241 r2241Den 2560 16 16 1 2 r2241G160 r2241G161
private theorem r2241S2592N32 : Budget r2241Packed 2241 r2241Den 2592 32 4 := @join r2241Packed 2241 r2241Den 2592 16 16 2 2 r2241G162 r2241G163
private theorem r2241S2624N32 : Budget r2241Packed 2241 r2241Den 2624 32 6 := @join r2241Packed 2241 r2241Den 2624 16 16 3 3 r2241G164 r2241G165
private theorem r2241S2656N32 : Budget r2241Packed 2241 r2241Den 2656 32 6 := @join r2241Packed 2241 r2241Den 2656 16 16 4 2 r2241G166 r2241G167
private theorem r2241S2688N20 : Budget r2241Packed 2241 r2241Den 2688 20 1 := @join r2241Packed 2241 r2241Den 2688 16 4 1 0 r2241G168 r2241G169
private theorem r2241S2304N64 : Budget r2241Packed 2241 r2241Den 2304 64 13 := @join r2241Packed 2241 r2241Den 2304 32 32 9 4 r2241S2304N32 r2241S2336N32
private theorem r2241S2368N64 : Budget r2241Packed 2241 r2241Den 2368 64 4 := @join r2241Packed 2241 r2241Den 2368 32 32 2 2 r2241S2368N32 r2241S2400N32
private theorem r2241S2432N64 : Budget r2241Packed 2241 r2241Den 2432 64 4 := @join r2241Packed 2241 r2241Den 2432 32 32 2 2 r2241S2432N32 r2241S2464N32
private theorem r2241S2496N64 : Budget r2241Packed 2241 r2241Den 2496 64 4 := @join r2241Packed 2241 r2241Den 2496 32 32 2 2 r2241S2496N32 r2241S2528N32
private theorem r2241S2560N64 : Budget r2241Packed 2241 r2241Den 2560 64 7 := @join r2241Packed 2241 r2241Den 2560 32 32 3 4 r2241S2560N32 r2241S2592N32
private theorem r2241S2624N64 : Budget r2241Packed 2241 r2241Den 2624 64 12 := @join r2241Packed 2241 r2241Den 2624 32 32 6 6 r2241S2624N32 r2241S2656N32
private theorem r2241S2304N128 : Budget r2241Packed 2241 r2241Den 2304 128 17 := @join r2241Packed 2241 r2241Den 2304 64 64 13 4 r2241S2304N64 r2241S2368N64
private theorem r2241S2432N128 : Budget r2241Packed 2241 r2241Den 2432 128 8 := @join r2241Packed 2241 r2241Den 2432 64 64 4 4 r2241S2432N64 r2241S2496N64
private theorem r2241S2560N128 : Budget r2241Packed 2241 r2241Den 2560 128 19 := @join r2241Packed 2241 r2241Den 2560 64 64 7 12 r2241S2560N64 r2241S2624N64
private theorem r2241S2304N256 : Budget r2241Packed 2241 r2241Den 2304 256 25 := @join r2241Packed 2241 r2241Den 2304 128 128 17 8 r2241S2304N128 r2241S2432N128
private theorem r2241S2560N148 : Budget r2241Packed 2241 r2241Den 2560 148 20 := @join r2241Packed 2241 r2241Den 2560 128 20 19 1 r2241S2560N128 r2241S2688N20
private theorem r2241S2304N404 : Budget r2241Packed 2241 r2241Den 2304 404 45 := @join r2241Packed 2241 r2241Den 2304 256 148 25 20 r2241S2304N256 r2241S2560N148
theorem r2241Part3 : Budget r2241Packed 2241 r2241Den 2304 404 45 := r2241S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
