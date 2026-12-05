import Round2uBatch2218Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2218G144 : Budget r2218Packed 2218 r2218Den 2304 16 4 := by decide +kernel
private theorem r2218G145 : Budget r2218Packed 2218 r2218Den 2320 16 4 := by decide +kernel
private theorem r2218G146 : Budget r2218Packed 2218 r2218Den 2336 16 3 := by decide +kernel
private theorem r2218G147 : Budget r2218Packed 2218 r2218Den 2352 16 2 := by decide +kernel
private theorem r2218G148 : Budget r2218Packed 2218 r2218Den 2368 16 2 := by decide +kernel
private theorem r2218G149 : Budget r2218Packed 2218 r2218Den 2384 16 1 := by decide +kernel
private theorem r2218G150 : Budget r2218Packed 2218 r2218Den 2400 16 1 := by decide +kernel
private theorem r2218G151 : Budget r2218Packed 2218 r2218Den 2416 16 1 := by decide +kernel
private theorem r2218G152 : Budget r2218Packed 2218 r2218Den 2432 16 1 := by decide +kernel
private theorem r2218G153 : Budget r2218Packed 2218 r2218Den 2448 16 1 := by decide +kernel
private theorem r2218G154 : Budget r2218Packed 2218 r2218Den 2464 16 1 := by decide +kernel
private theorem r2218G155 : Budget r2218Packed 2218 r2218Den 2480 16 1 := by decide +kernel
private theorem r2218G156 : Budget r2218Packed 2218 r2218Den 2496 16 1 := by decide +kernel
private theorem r2218G157 : Budget r2218Packed 2218 r2218Den 2512 16 1 := by decide +kernel
private theorem r2218G158 : Budget r2218Packed 2218 r2218Den 2528 16 1 := by decide +kernel
private theorem r2218G159 : Budget r2218Packed 2218 r2218Den 2544 16 1 := by decide +kernel
private theorem r2218G160 : Budget r2218Packed 2218 r2218Den 2560 16 1 := by decide +kernel
private theorem r2218G161 : Budget r2218Packed 2218 r2218Den 2576 16 1 := by decide +kernel
private theorem r2218G162 : Budget r2218Packed 2218 r2218Den 2592 16 2 := by decide +kernel
private theorem r2218G163 : Budget r2218Packed 2218 r2218Den 2608 16 2 := by decide +kernel
private theorem r2218G164 : Budget r2218Packed 2218 r2218Den 2624 16 2 := by decide +kernel
private theorem r2218G165 : Budget r2218Packed 2218 r2218Den 2640 16 2 := by decide +kernel
private theorem r2218G166 : Budget r2218Packed 2218 r2218Den 2656 16 3 := by decide +kernel
private theorem r2218G167 : Budget r2218Packed 2218 r2218Den 2672 16 3 := by decide +kernel
private theorem r2218G168 : Budget r2218Packed 2218 r2218Den 2688 16 1 := by decide +kernel
private theorem r2218G169 : Budget r2218Packed 2218 r2218Den 2704 4 0 := by decide +kernel
private theorem r2218S2304N32 : Budget r2218Packed 2218 r2218Den 2304 32 8 := @join r2218Packed 2218 r2218Den 2304 16 16 4 4 r2218G144 r2218G145
private theorem r2218S2336N32 : Budget r2218Packed 2218 r2218Den 2336 32 5 := @join r2218Packed 2218 r2218Den 2336 16 16 3 2 r2218G146 r2218G147
private theorem r2218S2368N32 : Budget r2218Packed 2218 r2218Den 2368 32 3 := @join r2218Packed 2218 r2218Den 2368 16 16 2 1 r2218G148 r2218G149
private theorem r2218S2400N32 : Budget r2218Packed 2218 r2218Den 2400 32 2 := @join r2218Packed 2218 r2218Den 2400 16 16 1 1 r2218G150 r2218G151
private theorem r2218S2432N32 : Budget r2218Packed 2218 r2218Den 2432 32 2 := @join r2218Packed 2218 r2218Den 2432 16 16 1 1 r2218G152 r2218G153
private theorem r2218S2464N32 : Budget r2218Packed 2218 r2218Den 2464 32 2 := @join r2218Packed 2218 r2218Den 2464 16 16 1 1 r2218G154 r2218G155
private theorem r2218S2496N32 : Budget r2218Packed 2218 r2218Den 2496 32 2 := @join r2218Packed 2218 r2218Den 2496 16 16 1 1 r2218G156 r2218G157
private theorem r2218S2528N32 : Budget r2218Packed 2218 r2218Den 2528 32 2 := @join r2218Packed 2218 r2218Den 2528 16 16 1 1 r2218G158 r2218G159
private theorem r2218S2560N32 : Budget r2218Packed 2218 r2218Den 2560 32 2 := @join r2218Packed 2218 r2218Den 2560 16 16 1 1 r2218G160 r2218G161
private theorem r2218S2592N32 : Budget r2218Packed 2218 r2218Den 2592 32 4 := @join r2218Packed 2218 r2218Den 2592 16 16 2 2 r2218G162 r2218G163
private theorem r2218S2624N32 : Budget r2218Packed 2218 r2218Den 2624 32 4 := @join r2218Packed 2218 r2218Den 2624 16 16 2 2 r2218G164 r2218G165
private theorem r2218S2656N32 : Budget r2218Packed 2218 r2218Den 2656 32 6 := @join r2218Packed 2218 r2218Den 2656 16 16 3 3 r2218G166 r2218G167
private theorem r2218S2688N20 : Budget r2218Packed 2218 r2218Den 2688 20 1 := @join r2218Packed 2218 r2218Den 2688 16 4 1 0 r2218G168 r2218G169
private theorem r2218S2304N64 : Budget r2218Packed 2218 r2218Den 2304 64 13 := @join r2218Packed 2218 r2218Den 2304 32 32 8 5 r2218S2304N32 r2218S2336N32
private theorem r2218S2368N64 : Budget r2218Packed 2218 r2218Den 2368 64 5 := @join r2218Packed 2218 r2218Den 2368 32 32 3 2 r2218S2368N32 r2218S2400N32
private theorem r2218S2432N64 : Budget r2218Packed 2218 r2218Den 2432 64 4 := @join r2218Packed 2218 r2218Den 2432 32 32 2 2 r2218S2432N32 r2218S2464N32
private theorem r2218S2496N64 : Budget r2218Packed 2218 r2218Den 2496 64 4 := @join r2218Packed 2218 r2218Den 2496 32 32 2 2 r2218S2496N32 r2218S2528N32
private theorem r2218S2560N64 : Budget r2218Packed 2218 r2218Den 2560 64 6 := @join r2218Packed 2218 r2218Den 2560 32 32 2 4 r2218S2560N32 r2218S2592N32
private theorem r2218S2624N64 : Budget r2218Packed 2218 r2218Den 2624 64 10 := @join r2218Packed 2218 r2218Den 2624 32 32 4 6 r2218S2624N32 r2218S2656N32
private theorem r2218S2304N128 : Budget r2218Packed 2218 r2218Den 2304 128 18 := @join r2218Packed 2218 r2218Den 2304 64 64 13 5 r2218S2304N64 r2218S2368N64
private theorem r2218S2432N128 : Budget r2218Packed 2218 r2218Den 2432 128 8 := @join r2218Packed 2218 r2218Den 2432 64 64 4 4 r2218S2432N64 r2218S2496N64
private theorem r2218S2560N128 : Budget r2218Packed 2218 r2218Den 2560 128 16 := @join r2218Packed 2218 r2218Den 2560 64 64 6 10 r2218S2560N64 r2218S2624N64
private theorem r2218S2304N256 : Budget r2218Packed 2218 r2218Den 2304 256 26 := @join r2218Packed 2218 r2218Den 2304 128 128 18 8 r2218S2304N128 r2218S2432N128
private theorem r2218S2560N148 : Budget r2218Packed 2218 r2218Den 2560 148 17 := @join r2218Packed 2218 r2218Den 2560 128 20 16 1 r2218S2560N128 r2218S2688N20
private theorem r2218S2304N404 : Budget r2218Packed 2218 r2218Den 2304 404 43 := @join r2218Packed 2218 r2218Den 2304 256 148 26 17 r2218S2304N256 r2218S2560N148
theorem r2218Part3 : Budget r2218Packed 2218 r2218Den 2304 404 43 := r2218S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
