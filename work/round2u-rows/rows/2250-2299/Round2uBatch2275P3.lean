import Round2uBatch2275Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2275G144 : Budget r2275Packed 2275 r2275Den 2304 16 8 := by decide +kernel
private theorem r2275G145 : Budget r2275Packed 2275 r2275Den 2320 16 6 := by decide +kernel
private theorem r2275G146 : Budget r2275Packed 2275 r2275Den 2336 16 2 := by decide +kernel
private theorem r2275G147 : Budget r2275Packed 2275 r2275Den 2352 16 2 := by decide +kernel
private theorem r2275G148 : Budget r2275Packed 2275 r2275Den 2368 16 2 := by decide +kernel
private theorem r2275G149 : Budget r2275Packed 2275 r2275Den 2384 16 1 := by decide +kernel
private theorem r2275G150 : Budget r2275Packed 2275 r2275Den 2400 16 1 := by decide +kernel
private theorem r2275G151 : Budget r2275Packed 2275 r2275Den 2416 16 1 := by decide +kernel
private theorem r2275G152 : Budget r2275Packed 2275 r2275Den 2432 16 1 := by decide +kernel
private theorem r2275G153 : Budget r2275Packed 2275 r2275Den 2448 16 1 := by decide +kernel
private theorem r2275G154 : Budget r2275Packed 2275 r2275Den 2464 16 1 := by decide +kernel
private theorem r2275G155 : Budget r2275Packed 2275 r2275Den 2480 16 1 := by decide +kernel
private theorem r2275G156 : Budget r2275Packed 2275 r2275Den 2496 16 1 := by decide +kernel
private theorem r2275G157 : Budget r2275Packed 2275 r2275Den 2512 16 1 := by decide +kernel
private theorem r2275G158 : Budget r2275Packed 2275 r2275Den 2528 16 1 := by decide +kernel
private theorem r2275G159 : Budget r2275Packed 2275 r2275Den 2544 16 1 := by decide +kernel
private theorem r2275G160 : Budget r2275Packed 2275 r2275Den 2560 16 2 := by decide +kernel
private theorem r2275G161 : Budget r2275Packed 2275 r2275Den 2576 16 2 := by decide +kernel
private theorem r2275G162 : Budget r2275Packed 2275 r2275Den 2592 16 3 := by decide +kernel
private theorem r2275G163 : Budget r2275Packed 2275 r2275Den 2608 16 2 := by decide +kernel
private theorem r2275G164 : Budget r2275Packed 2275 r2275Den 2624 16 3 := by decide +kernel
private theorem r2275G165 : Budget r2275Packed 2275 r2275Den 2640 16 5 := by decide +kernel
private theorem r2275G166 : Budget r2275Packed 2275 r2275Den 2656 16 3 := by decide +kernel
private theorem r2275G167 : Budget r2275Packed 2275 r2275Den 2672 16 4 := by decide +kernel
private theorem r2275G168 : Budget r2275Packed 2275 r2275Den 2688 16 1 := by decide +kernel
private theorem r2275G169 : Budget r2275Packed 2275 r2275Den 2704 4 0 := by decide +kernel
private theorem r2275S2304N32 : Budget r2275Packed 2275 r2275Den 2304 32 14 := @join r2275Packed 2275 r2275Den 2304 16 16 8 6 r2275G144 r2275G145
private theorem r2275S2336N32 : Budget r2275Packed 2275 r2275Den 2336 32 4 := @join r2275Packed 2275 r2275Den 2336 16 16 2 2 r2275G146 r2275G147
private theorem r2275S2368N32 : Budget r2275Packed 2275 r2275Den 2368 32 3 := @join r2275Packed 2275 r2275Den 2368 16 16 2 1 r2275G148 r2275G149
private theorem r2275S2400N32 : Budget r2275Packed 2275 r2275Den 2400 32 2 := @join r2275Packed 2275 r2275Den 2400 16 16 1 1 r2275G150 r2275G151
private theorem r2275S2432N32 : Budget r2275Packed 2275 r2275Den 2432 32 2 := @join r2275Packed 2275 r2275Den 2432 16 16 1 1 r2275G152 r2275G153
private theorem r2275S2464N32 : Budget r2275Packed 2275 r2275Den 2464 32 2 := @join r2275Packed 2275 r2275Den 2464 16 16 1 1 r2275G154 r2275G155
private theorem r2275S2496N32 : Budget r2275Packed 2275 r2275Den 2496 32 2 := @join r2275Packed 2275 r2275Den 2496 16 16 1 1 r2275G156 r2275G157
private theorem r2275S2528N32 : Budget r2275Packed 2275 r2275Den 2528 32 2 := @join r2275Packed 2275 r2275Den 2528 16 16 1 1 r2275G158 r2275G159
private theorem r2275S2560N32 : Budget r2275Packed 2275 r2275Den 2560 32 4 := @join r2275Packed 2275 r2275Den 2560 16 16 2 2 r2275G160 r2275G161
private theorem r2275S2592N32 : Budget r2275Packed 2275 r2275Den 2592 32 5 := @join r2275Packed 2275 r2275Den 2592 16 16 3 2 r2275G162 r2275G163
private theorem r2275S2624N32 : Budget r2275Packed 2275 r2275Den 2624 32 8 := @join r2275Packed 2275 r2275Den 2624 16 16 3 5 r2275G164 r2275G165
private theorem r2275S2656N32 : Budget r2275Packed 2275 r2275Den 2656 32 7 := @join r2275Packed 2275 r2275Den 2656 16 16 3 4 r2275G166 r2275G167
private theorem r2275S2688N20 : Budget r2275Packed 2275 r2275Den 2688 20 1 := @join r2275Packed 2275 r2275Den 2688 16 4 1 0 r2275G168 r2275G169
private theorem r2275S2304N64 : Budget r2275Packed 2275 r2275Den 2304 64 18 := @join r2275Packed 2275 r2275Den 2304 32 32 14 4 r2275S2304N32 r2275S2336N32
private theorem r2275S2368N64 : Budget r2275Packed 2275 r2275Den 2368 64 5 := @join r2275Packed 2275 r2275Den 2368 32 32 3 2 r2275S2368N32 r2275S2400N32
private theorem r2275S2432N64 : Budget r2275Packed 2275 r2275Den 2432 64 4 := @join r2275Packed 2275 r2275Den 2432 32 32 2 2 r2275S2432N32 r2275S2464N32
private theorem r2275S2496N64 : Budget r2275Packed 2275 r2275Den 2496 64 4 := @join r2275Packed 2275 r2275Den 2496 32 32 2 2 r2275S2496N32 r2275S2528N32
private theorem r2275S2560N64 : Budget r2275Packed 2275 r2275Den 2560 64 9 := @join r2275Packed 2275 r2275Den 2560 32 32 4 5 r2275S2560N32 r2275S2592N32
private theorem r2275S2624N64 : Budget r2275Packed 2275 r2275Den 2624 64 15 := @join r2275Packed 2275 r2275Den 2624 32 32 8 7 r2275S2624N32 r2275S2656N32
private theorem r2275S2304N128 : Budget r2275Packed 2275 r2275Den 2304 128 23 := @join r2275Packed 2275 r2275Den 2304 64 64 18 5 r2275S2304N64 r2275S2368N64
private theorem r2275S2432N128 : Budget r2275Packed 2275 r2275Den 2432 128 8 := @join r2275Packed 2275 r2275Den 2432 64 64 4 4 r2275S2432N64 r2275S2496N64
private theorem r2275S2560N128 : Budget r2275Packed 2275 r2275Den 2560 128 24 := @join r2275Packed 2275 r2275Den 2560 64 64 9 15 r2275S2560N64 r2275S2624N64
private theorem r2275S2304N256 : Budget r2275Packed 2275 r2275Den 2304 256 31 := @join r2275Packed 2275 r2275Den 2304 128 128 23 8 r2275S2304N128 r2275S2432N128
private theorem r2275S2560N148 : Budget r2275Packed 2275 r2275Den 2560 148 25 := @join r2275Packed 2275 r2275Den 2560 128 20 24 1 r2275S2560N128 r2275S2688N20
private theorem r2275S2304N404 : Budget r2275Packed 2275 r2275Den 2304 404 56 := @join r2275Packed 2275 r2275Den 2304 256 148 31 25 r2275S2304N256 r2275S2560N148
theorem r2275Part3 : Budget r2275Packed 2275 r2275Den 2304 404 56 := r2275S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
