import Round2uBatch0275Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0275G144 : Budget r0275Packed 275 r0275Den 2304 16 1 := by decide +kernel
private theorem r0275G145 : Budget r0275Packed 275 r0275Den 2320 16 1 := by decide +kernel
private theorem r0275G146 : Budget r0275Packed 275 r0275Den 2336 16 1 := by decide +kernel
private theorem r0275G147 : Budget r0275Packed 275 r0275Den 2352 16 1 := by decide +kernel
private theorem r0275G148 : Budget r0275Packed 275 r0275Den 2368 16 1 := by decide +kernel
private theorem r0275G149 : Budget r0275Packed 275 r0275Den 2384 16 1 := by decide +kernel
private theorem r0275G150 : Budget r0275Packed 275 r0275Den 2400 16 1 := by decide +kernel
private theorem r0275G151 : Budget r0275Packed 275 r0275Den 2416 16 1 := by decide +kernel
private theorem r0275G152 : Budget r0275Packed 275 r0275Den 2432 16 1 := by decide +kernel
private theorem r0275G153 : Budget r0275Packed 275 r0275Den 2448 16 1 := by decide +kernel
private theorem r0275G154 : Budget r0275Packed 275 r0275Den 2464 16 1 := by decide +kernel
private theorem r0275G155 : Budget r0275Packed 275 r0275Den 2480 16 1 := by decide +kernel
private theorem r0275G156 : Budget r0275Packed 275 r0275Den 2496 16 1 := by decide +kernel
private theorem r0275G157 : Budget r0275Packed 275 r0275Den 2512 16 1 := by decide +kernel
private theorem r0275G158 : Budget r0275Packed 275 r0275Den 2528 16 1 := by decide +kernel
private theorem r0275G159 : Budget r0275Packed 275 r0275Den 2544 16 1 := by decide +kernel
private theorem r0275G160 : Budget r0275Packed 275 r0275Den 2560 16 1 := by decide +kernel
private theorem r0275G161 : Budget r0275Packed 275 r0275Den 2576 16 1 := by decide +kernel
private theorem r0275G162 : Budget r0275Packed 275 r0275Den 2592 16 1 := by decide +kernel
private theorem r0275G163 : Budget r0275Packed 275 r0275Den 2608 16 1 := by decide +kernel
private theorem r0275G164 : Budget r0275Packed 275 r0275Den 2624 16 1 := by decide +kernel
private theorem r0275G165 : Budget r0275Packed 275 r0275Den 2640 16 1 := by decide +kernel
private theorem r0275G166 : Budget r0275Packed 275 r0275Den 2656 16 1 := by decide +kernel
private theorem r0275G167 : Budget r0275Packed 275 r0275Den 2672 16 1 := by decide +kernel
private theorem r0275G168 : Budget r0275Packed 275 r0275Den 2688 16 1 := by decide +kernel
private theorem r0275G169 : Budget r0275Packed 275 r0275Den 2704 4 0 := by decide +kernel
private theorem r0275S2304N32 : Budget r0275Packed 275 r0275Den 2304 32 2 := @join r0275Packed 275 r0275Den 2304 16 16 1 1 r0275G144 r0275G145
private theorem r0275S2336N32 : Budget r0275Packed 275 r0275Den 2336 32 2 := @join r0275Packed 275 r0275Den 2336 16 16 1 1 r0275G146 r0275G147
private theorem r0275S2368N32 : Budget r0275Packed 275 r0275Den 2368 32 2 := @join r0275Packed 275 r0275Den 2368 16 16 1 1 r0275G148 r0275G149
private theorem r0275S2400N32 : Budget r0275Packed 275 r0275Den 2400 32 2 := @join r0275Packed 275 r0275Den 2400 16 16 1 1 r0275G150 r0275G151
private theorem r0275S2432N32 : Budget r0275Packed 275 r0275Den 2432 32 2 := @join r0275Packed 275 r0275Den 2432 16 16 1 1 r0275G152 r0275G153
private theorem r0275S2464N32 : Budget r0275Packed 275 r0275Den 2464 32 2 := @join r0275Packed 275 r0275Den 2464 16 16 1 1 r0275G154 r0275G155
private theorem r0275S2496N32 : Budget r0275Packed 275 r0275Den 2496 32 2 := @join r0275Packed 275 r0275Den 2496 16 16 1 1 r0275G156 r0275G157
private theorem r0275S2528N32 : Budget r0275Packed 275 r0275Den 2528 32 2 := @join r0275Packed 275 r0275Den 2528 16 16 1 1 r0275G158 r0275G159
private theorem r0275S2560N32 : Budget r0275Packed 275 r0275Den 2560 32 2 := @join r0275Packed 275 r0275Den 2560 16 16 1 1 r0275G160 r0275G161
private theorem r0275S2592N32 : Budget r0275Packed 275 r0275Den 2592 32 2 := @join r0275Packed 275 r0275Den 2592 16 16 1 1 r0275G162 r0275G163
private theorem r0275S2624N32 : Budget r0275Packed 275 r0275Den 2624 32 2 := @join r0275Packed 275 r0275Den 2624 16 16 1 1 r0275G164 r0275G165
private theorem r0275S2656N32 : Budget r0275Packed 275 r0275Den 2656 32 2 := @join r0275Packed 275 r0275Den 2656 16 16 1 1 r0275G166 r0275G167
private theorem r0275S2688N20 : Budget r0275Packed 275 r0275Den 2688 20 1 := @join r0275Packed 275 r0275Den 2688 16 4 1 0 r0275G168 r0275G169
private theorem r0275S2304N64 : Budget r0275Packed 275 r0275Den 2304 64 4 := @join r0275Packed 275 r0275Den 2304 32 32 2 2 r0275S2304N32 r0275S2336N32
private theorem r0275S2368N64 : Budget r0275Packed 275 r0275Den 2368 64 4 := @join r0275Packed 275 r0275Den 2368 32 32 2 2 r0275S2368N32 r0275S2400N32
private theorem r0275S2432N64 : Budget r0275Packed 275 r0275Den 2432 64 4 := @join r0275Packed 275 r0275Den 2432 32 32 2 2 r0275S2432N32 r0275S2464N32
private theorem r0275S2496N64 : Budget r0275Packed 275 r0275Den 2496 64 4 := @join r0275Packed 275 r0275Den 2496 32 32 2 2 r0275S2496N32 r0275S2528N32
private theorem r0275S2560N64 : Budget r0275Packed 275 r0275Den 2560 64 4 := @join r0275Packed 275 r0275Den 2560 32 32 2 2 r0275S2560N32 r0275S2592N32
private theorem r0275S2624N64 : Budget r0275Packed 275 r0275Den 2624 64 4 := @join r0275Packed 275 r0275Den 2624 32 32 2 2 r0275S2624N32 r0275S2656N32
private theorem r0275S2304N128 : Budget r0275Packed 275 r0275Den 2304 128 8 := @join r0275Packed 275 r0275Den 2304 64 64 4 4 r0275S2304N64 r0275S2368N64
private theorem r0275S2432N128 : Budget r0275Packed 275 r0275Den 2432 128 8 := @join r0275Packed 275 r0275Den 2432 64 64 4 4 r0275S2432N64 r0275S2496N64
private theorem r0275S2560N128 : Budget r0275Packed 275 r0275Den 2560 128 8 := @join r0275Packed 275 r0275Den 2560 64 64 4 4 r0275S2560N64 r0275S2624N64
private theorem r0275S2304N256 : Budget r0275Packed 275 r0275Den 2304 256 16 := @join r0275Packed 275 r0275Den 2304 128 128 8 8 r0275S2304N128 r0275S2432N128
private theorem r0275S2560N148 : Budget r0275Packed 275 r0275Den 2560 148 9 := @join r0275Packed 275 r0275Den 2560 128 20 8 1 r0275S2560N128 r0275S2688N20
private theorem r0275S2304N404 : Budget r0275Packed 275 r0275Den 2304 404 25 := @join r0275Packed 275 r0275Den 2304 256 148 16 9 r0275S2304N256 r0275S2560N148
theorem r0275Part3 : Budget r0275Packed 275 r0275Den 2304 404 25 := r0275S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
