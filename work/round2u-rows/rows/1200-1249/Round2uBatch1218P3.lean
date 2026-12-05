import Round2uBatch1218Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1218G144 : Budget r1218Packed 1218 r1218Den 2304 16 1 := by decide +kernel
private theorem r1218G145 : Budget r1218Packed 1218 r1218Den 2320 16 1 := by decide +kernel
private theorem r1218G146 : Budget r1218Packed 1218 r1218Den 2336 16 1 := by decide +kernel
private theorem r1218G147 : Budget r1218Packed 1218 r1218Den 2352 16 1 := by decide +kernel
private theorem r1218G148 : Budget r1218Packed 1218 r1218Den 2368 16 1 := by decide +kernel
private theorem r1218G149 : Budget r1218Packed 1218 r1218Den 2384 16 1 := by decide +kernel
private theorem r1218G150 : Budget r1218Packed 1218 r1218Den 2400 16 1 := by decide +kernel
private theorem r1218G151 : Budget r1218Packed 1218 r1218Den 2416 16 1 := by decide +kernel
private theorem r1218G152 : Budget r1218Packed 1218 r1218Den 2432 16 1 := by decide +kernel
private theorem r1218G153 : Budget r1218Packed 1218 r1218Den 2448 16 1 := by decide +kernel
private theorem r1218G154 : Budget r1218Packed 1218 r1218Den 2464 16 1 := by decide +kernel
private theorem r1218G155 : Budget r1218Packed 1218 r1218Den 2480 16 1 := by decide +kernel
private theorem r1218G156 : Budget r1218Packed 1218 r1218Den 2496 16 1 := by decide +kernel
private theorem r1218G157 : Budget r1218Packed 1218 r1218Den 2512 16 1 := by decide +kernel
private theorem r1218G158 : Budget r1218Packed 1218 r1218Den 2528 16 1 := by decide +kernel
private theorem r1218G159 : Budget r1218Packed 1218 r1218Den 2544 16 1 := by decide +kernel
private theorem r1218G160 : Budget r1218Packed 1218 r1218Den 2560 16 1 := by decide +kernel
private theorem r1218G161 : Budget r1218Packed 1218 r1218Den 2576 16 1 := by decide +kernel
private theorem r1218G162 : Budget r1218Packed 1218 r1218Den 2592 16 1 := by decide +kernel
private theorem r1218G163 : Budget r1218Packed 1218 r1218Den 2608 16 1 := by decide +kernel
private theorem r1218G164 : Budget r1218Packed 1218 r1218Den 2624 16 1 := by decide +kernel
private theorem r1218G165 : Budget r1218Packed 1218 r1218Den 2640 16 1 := by decide +kernel
private theorem r1218G166 : Budget r1218Packed 1218 r1218Den 2656 16 1 := by decide +kernel
private theorem r1218G167 : Budget r1218Packed 1218 r1218Den 2672 16 1 := by decide +kernel
private theorem r1218G168 : Budget r1218Packed 1218 r1218Den 2688 16 1 := by decide +kernel
private theorem r1218G169 : Budget r1218Packed 1218 r1218Den 2704 4 0 := by decide +kernel
private theorem r1218S2304N32 : Budget r1218Packed 1218 r1218Den 2304 32 2 := @join r1218Packed 1218 r1218Den 2304 16 16 1 1 r1218G144 r1218G145
private theorem r1218S2336N32 : Budget r1218Packed 1218 r1218Den 2336 32 2 := @join r1218Packed 1218 r1218Den 2336 16 16 1 1 r1218G146 r1218G147
private theorem r1218S2368N32 : Budget r1218Packed 1218 r1218Den 2368 32 2 := @join r1218Packed 1218 r1218Den 2368 16 16 1 1 r1218G148 r1218G149
private theorem r1218S2400N32 : Budget r1218Packed 1218 r1218Den 2400 32 2 := @join r1218Packed 1218 r1218Den 2400 16 16 1 1 r1218G150 r1218G151
private theorem r1218S2432N32 : Budget r1218Packed 1218 r1218Den 2432 32 2 := @join r1218Packed 1218 r1218Den 2432 16 16 1 1 r1218G152 r1218G153
private theorem r1218S2464N32 : Budget r1218Packed 1218 r1218Den 2464 32 2 := @join r1218Packed 1218 r1218Den 2464 16 16 1 1 r1218G154 r1218G155
private theorem r1218S2496N32 : Budget r1218Packed 1218 r1218Den 2496 32 2 := @join r1218Packed 1218 r1218Den 2496 16 16 1 1 r1218G156 r1218G157
private theorem r1218S2528N32 : Budget r1218Packed 1218 r1218Den 2528 32 2 := @join r1218Packed 1218 r1218Den 2528 16 16 1 1 r1218G158 r1218G159
private theorem r1218S2560N32 : Budget r1218Packed 1218 r1218Den 2560 32 2 := @join r1218Packed 1218 r1218Den 2560 16 16 1 1 r1218G160 r1218G161
private theorem r1218S2592N32 : Budget r1218Packed 1218 r1218Den 2592 32 2 := @join r1218Packed 1218 r1218Den 2592 16 16 1 1 r1218G162 r1218G163
private theorem r1218S2624N32 : Budget r1218Packed 1218 r1218Den 2624 32 2 := @join r1218Packed 1218 r1218Den 2624 16 16 1 1 r1218G164 r1218G165
private theorem r1218S2656N32 : Budget r1218Packed 1218 r1218Den 2656 32 2 := @join r1218Packed 1218 r1218Den 2656 16 16 1 1 r1218G166 r1218G167
private theorem r1218S2688N20 : Budget r1218Packed 1218 r1218Den 2688 20 1 := @join r1218Packed 1218 r1218Den 2688 16 4 1 0 r1218G168 r1218G169
private theorem r1218S2304N64 : Budget r1218Packed 1218 r1218Den 2304 64 4 := @join r1218Packed 1218 r1218Den 2304 32 32 2 2 r1218S2304N32 r1218S2336N32
private theorem r1218S2368N64 : Budget r1218Packed 1218 r1218Den 2368 64 4 := @join r1218Packed 1218 r1218Den 2368 32 32 2 2 r1218S2368N32 r1218S2400N32
private theorem r1218S2432N64 : Budget r1218Packed 1218 r1218Den 2432 64 4 := @join r1218Packed 1218 r1218Den 2432 32 32 2 2 r1218S2432N32 r1218S2464N32
private theorem r1218S2496N64 : Budget r1218Packed 1218 r1218Den 2496 64 4 := @join r1218Packed 1218 r1218Den 2496 32 32 2 2 r1218S2496N32 r1218S2528N32
private theorem r1218S2560N64 : Budget r1218Packed 1218 r1218Den 2560 64 4 := @join r1218Packed 1218 r1218Den 2560 32 32 2 2 r1218S2560N32 r1218S2592N32
private theorem r1218S2624N64 : Budget r1218Packed 1218 r1218Den 2624 64 4 := @join r1218Packed 1218 r1218Den 2624 32 32 2 2 r1218S2624N32 r1218S2656N32
private theorem r1218S2304N128 : Budget r1218Packed 1218 r1218Den 2304 128 8 := @join r1218Packed 1218 r1218Den 2304 64 64 4 4 r1218S2304N64 r1218S2368N64
private theorem r1218S2432N128 : Budget r1218Packed 1218 r1218Den 2432 128 8 := @join r1218Packed 1218 r1218Den 2432 64 64 4 4 r1218S2432N64 r1218S2496N64
private theorem r1218S2560N128 : Budget r1218Packed 1218 r1218Den 2560 128 8 := @join r1218Packed 1218 r1218Den 2560 64 64 4 4 r1218S2560N64 r1218S2624N64
private theorem r1218S2304N256 : Budget r1218Packed 1218 r1218Den 2304 256 16 := @join r1218Packed 1218 r1218Den 2304 128 128 8 8 r1218S2304N128 r1218S2432N128
private theorem r1218S2560N148 : Budget r1218Packed 1218 r1218Den 2560 148 9 := @join r1218Packed 1218 r1218Den 2560 128 20 8 1 r1218S2560N128 r1218S2688N20
private theorem r1218S2304N404 : Budget r1218Packed 1218 r1218Den 2304 404 25 := @join r1218Packed 1218 r1218Den 2304 256 148 16 9 r1218S2304N256 r1218S2560N148
theorem r1218Part3 : Budget r1218Packed 1218 r1218Den 2304 404 25 := r1218S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
