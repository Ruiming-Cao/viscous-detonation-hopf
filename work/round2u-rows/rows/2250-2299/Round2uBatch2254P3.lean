import Round2uBatch2254Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2254G144 : Budget r2254Packed 2254 r2254Den 2304 16 13 := by decide +kernel
private theorem r2254G145 : Budget r2254Packed 2254 r2254Den 2320 16 8 := by decide +kernel
private theorem r2254G146 : Budget r2254Packed 2254 r2254Den 2336 16 5 := by decide +kernel
private theorem r2254G147 : Budget r2254Packed 2254 r2254Den 2352 16 3 := by decide +kernel
private theorem r2254G148 : Budget r2254Packed 2254 r2254Den 2368 16 2 := by decide +kernel
private theorem r2254G149 : Budget r2254Packed 2254 r2254Den 2384 16 2 := by decide +kernel
private theorem r2254G150 : Budget r2254Packed 2254 r2254Den 2400 16 2 := by decide +kernel
private theorem r2254G151 : Budget r2254Packed 2254 r2254Den 2416 16 1 := by decide +kernel
private theorem r2254G152 : Budget r2254Packed 2254 r2254Den 2432 16 1 := by decide +kernel
private theorem r2254G153 : Budget r2254Packed 2254 r2254Den 2448 16 1 := by decide +kernel
private theorem r2254G154 : Budget r2254Packed 2254 r2254Den 2464 16 1 := by decide +kernel
private theorem r2254G155 : Budget r2254Packed 2254 r2254Den 2480 16 1 := by decide +kernel
private theorem r2254G156 : Budget r2254Packed 2254 r2254Den 2496 16 2 := by decide +kernel
private theorem r2254G157 : Budget r2254Packed 2254 r2254Den 2512 16 2 := by decide +kernel
private theorem r2254G158 : Budget r2254Packed 2254 r2254Den 2528 16 1 := by decide +kernel
private theorem r2254G159 : Budget r2254Packed 2254 r2254Den 2544 16 1 := by decide +kernel
private theorem r2254G160 : Budget r2254Packed 2254 r2254Den 2560 16 2 := by decide +kernel
private theorem r2254G161 : Budget r2254Packed 2254 r2254Den 2576 16 2 := by decide +kernel
private theorem r2254G162 : Budget r2254Packed 2254 r2254Den 2592 16 4 := by decide +kernel
private theorem r2254G163 : Budget r2254Packed 2254 r2254Den 2608 16 5 := by decide +kernel
private theorem r2254G164 : Budget r2254Packed 2254 r2254Den 2624 16 3 := by decide +kernel
private theorem r2254G165 : Budget r2254Packed 2254 r2254Den 2640 16 6 := by decide +kernel
private theorem r2254G166 : Budget r2254Packed 2254 r2254Den 2656 16 8 := by decide +kernel
private theorem r2254G167 : Budget r2254Packed 2254 r2254Den 2672 16 8 := by decide +kernel
private theorem r2254G168 : Budget r2254Packed 2254 r2254Den 2688 16 1 := by decide +kernel
private theorem r2254G169 : Budget r2254Packed 2254 r2254Den 2704 4 0 := by decide +kernel
private theorem r2254S2304N32 : Budget r2254Packed 2254 r2254Den 2304 32 21 := @join r2254Packed 2254 r2254Den 2304 16 16 13 8 r2254G144 r2254G145
private theorem r2254S2336N32 : Budget r2254Packed 2254 r2254Den 2336 32 8 := @join r2254Packed 2254 r2254Den 2336 16 16 5 3 r2254G146 r2254G147
private theorem r2254S2368N32 : Budget r2254Packed 2254 r2254Den 2368 32 4 := @join r2254Packed 2254 r2254Den 2368 16 16 2 2 r2254G148 r2254G149
private theorem r2254S2400N32 : Budget r2254Packed 2254 r2254Den 2400 32 3 := @join r2254Packed 2254 r2254Den 2400 16 16 2 1 r2254G150 r2254G151
private theorem r2254S2432N32 : Budget r2254Packed 2254 r2254Den 2432 32 2 := @join r2254Packed 2254 r2254Den 2432 16 16 1 1 r2254G152 r2254G153
private theorem r2254S2464N32 : Budget r2254Packed 2254 r2254Den 2464 32 2 := @join r2254Packed 2254 r2254Den 2464 16 16 1 1 r2254G154 r2254G155
private theorem r2254S2496N32 : Budget r2254Packed 2254 r2254Den 2496 32 4 := @join r2254Packed 2254 r2254Den 2496 16 16 2 2 r2254G156 r2254G157
private theorem r2254S2528N32 : Budget r2254Packed 2254 r2254Den 2528 32 2 := @join r2254Packed 2254 r2254Den 2528 16 16 1 1 r2254G158 r2254G159
private theorem r2254S2560N32 : Budget r2254Packed 2254 r2254Den 2560 32 4 := @join r2254Packed 2254 r2254Den 2560 16 16 2 2 r2254G160 r2254G161
private theorem r2254S2592N32 : Budget r2254Packed 2254 r2254Den 2592 32 9 := @join r2254Packed 2254 r2254Den 2592 16 16 4 5 r2254G162 r2254G163
private theorem r2254S2624N32 : Budget r2254Packed 2254 r2254Den 2624 32 9 := @join r2254Packed 2254 r2254Den 2624 16 16 3 6 r2254G164 r2254G165
private theorem r2254S2656N32 : Budget r2254Packed 2254 r2254Den 2656 32 16 := @join r2254Packed 2254 r2254Den 2656 16 16 8 8 r2254G166 r2254G167
private theorem r2254S2688N20 : Budget r2254Packed 2254 r2254Den 2688 20 1 := @join r2254Packed 2254 r2254Den 2688 16 4 1 0 r2254G168 r2254G169
private theorem r2254S2304N64 : Budget r2254Packed 2254 r2254Den 2304 64 29 := @join r2254Packed 2254 r2254Den 2304 32 32 21 8 r2254S2304N32 r2254S2336N32
private theorem r2254S2368N64 : Budget r2254Packed 2254 r2254Den 2368 64 7 := @join r2254Packed 2254 r2254Den 2368 32 32 4 3 r2254S2368N32 r2254S2400N32
private theorem r2254S2432N64 : Budget r2254Packed 2254 r2254Den 2432 64 4 := @join r2254Packed 2254 r2254Den 2432 32 32 2 2 r2254S2432N32 r2254S2464N32
private theorem r2254S2496N64 : Budget r2254Packed 2254 r2254Den 2496 64 6 := @join r2254Packed 2254 r2254Den 2496 32 32 4 2 r2254S2496N32 r2254S2528N32
private theorem r2254S2560N64 : Budget r2254Packed 2254 r2254Den 2560 64 13 := @join r2254Packed 2254 r2254Den 2560 32 32 4 9 r2254S2560N32 r2254S2592N32
private theorem r2254S2624N64 : Budget r2254Packed 2254 r2254Den 2624 64 25 := @join r2254Packed 2254 r2254Den 2624 32 32 9 16 r2254S2624N32 r2254S2656N32
private theorem r2254S2304N128 : Budget r2254Packed 2254 r2254Den 2304 128 36 := @join r2254Packed 2254 r2254Den 2304 64 64 29 7 r2254S2304N64 r2254S2368N64
private theorem r2254S2432N128 : Budget r2254Packed 2254 r2254Den 2432 128 10 := @join r2254Packed 2254 r2254Den 2432 64 64 4 6 r2254S2432N64 r2254S2496N64
private theorem r2254S2560N128 : Budget r2254Packed 2254 r2254Den 2560 128 38 := @join r2254Packed 2254 r2254Den 2560 64 64 13 25 r2254S2560N64 r2254S2624N64
private theorem r2254S2304N256 : Budget r2254Packed 2254 r2254Den 2304 256 46 := @join r2254Packed 2254 r2254Den 2304 128 128 36 10 r2254S2304N128 r2254S2432N128
private theorem r2254S2560N148 : Budget r2254Packed 2254 r2254Den 2560 148 39 := @join r2254Packed 2254 r2254Den 2560 128 20 38 1 r2254S2560N128 r2254S2688N20
private theorem r2254S2304N404 : Budget r2254Packed 2254 r2254Den 2304 404 85 := @join r2254Packed 2254 r2254Den 2304 256 148 46 39 r2254S2304N256 r2254S2560N148
theorem r2254Part3 : Budget r2254Packed 2254 r2254Den 2304 404 85 := r2254S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
