import Round2uBatch2354Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2354G144 : Budget r2354Packed 2354 r2354Den 2304 16 1 := by decide +kernel
private theorem r2354G145 : Budget r2354Packed 2354 r2354Den 2320 16 3 := by decide +kernel
private theorem r2354G146 : Budget r2354Packed 2354 r2354Den 2336 16 13 := by decide +kernel
private theorem r2354G147 : Budget r2354Packed 2354 r2354Den 2352 16 69 := by decide +kernel
private theorem r2354G148 : Budget r2354Packed 2354 r2354Den 2368 16 35 := by decide +kernel
private theorem r2354G149 : Budget r2354Packed 2354 r2354Den 2384 16 24 := by decide +kernel
private theorem r2354G150 : Budget r2354Packed 2354 r2354Den 2400 16 21 := by decide +kernel
private theorem r2354G151 : Budget r2354Packed 2354 r2354Den 2416 16 18 := by decide +kernel
private theorem r2354G152 : Budget r2354Packed 2354 r2354Den 2432 16 11 := by decide +kernel
private theorem r2354G153 : Budget r2354Packed 2354 r2354Den 2448 16 11 := by decide +kernel
private theorem r2354G154 : Budget r2354Packed 2354 r2354Den 2464 16 15 := by decide +kernel
private theorem r2354G155 : Budget r2354Packed 2354 r2354Den 2480 16 8 := by decide +kernel
private theorem r2354G156 : Budget r2354Packed 2354 r2354Den 2496 16 8 := by decide +kernel
private theorem r2354G157 : Budget r2354Packed 2354 r2354Den 2512 16 17 := by decide +kernel
private theorem r2354G158 : Budget r2354Packed 2354 r2354Den 2528 16 9 := by decide +kernel
private theorem r2354G159 : Budget r2354Packed 2354 r2354Den 2544 16 29 := by decide +kernel
private theorem r2354G160 : Budget r2354Packed 2354 r2354Den 2560 16 31 := by decide +kernel
private theorem r2354G161 : Budget r2354Packed 2354 r2354Den 2576 16 29 := by decide +kernel
private theorem r2354G162 : Budget r2354Packed 2354 r2354Den 2592 16 41 := by decide +kernel
private theorem r2354G163 : Budget r2354Packed 2354 r2354Den 2608 16 62 := by decide +kernel
private theorem r2354G164 : Budget r2354Packed 2354 r2354Den 2624 16 44 := by decide +kernel
private theorem r2354G165 : Budget r2354Packed 2354 r2354Den 2640 16 63 := by decide +kernel
private theorem r2354G166 : Budget r2354Packed 2354 r2354Den 2656 16 156 := by decide +kernel
private theorem r2354G167 : Budget r2354Packed 2354 r2354Den 2672 16 71 := by decide +kernel
private theorem r2354G168 : Budget r2354Packed 2354 r2354Den 2688 16 3 := by decide +kernel
private theorem r2354G169 : Budget r2354Packed 2354 r2354Den 2704 4 0 := by decide +kernel
private theorem r2354S2304N32 : Budget r2354Packed 2354 r2354Den 2304 32 4 := @join r2354Packed 2354 r2354Den 2304 16 16 1 3 r2354G144 r2354G145
private theorem r2354S2336N32 : Budget r2354Packed 2354 r2354Den 2336 32 82 := @join r2354Packed 2354 r2354Den 2336 16 16 13 69 r2354G146 r2354G147
private theorem r2354S2368N32 : Budget r2354Packed 2354 r2354Den 2368 32 59 := @join r2354Packed 2354 r2354Den 2368 16 16 35 24 r2354G148 r2354G149
private theorem r2354S2400N32 : Budget r2354Packed 2354 r2354Den 2400 32 39 := @join r2354Packed 2354 r2354Den 2400 16 16 21 18 r2354G150 r2354G151
private theorem r2354S2432N32 : Budget r2354Packed 2354 r2354Den 2432 32 22 := @join r2354Packed 2354 r2354Den 2432 16 16 11 11 r2354G152 r2354G153
private theorem r2354S2464N32 : Budget r2354Packed 2354 r2354Den 2464 32 23 := @join r2354Packed 2354 r2354Den 2464 16 16 15 8 r2354G154 r2354G155
private theorem r2354S2496N32 : Budget r2354Packed 2354 r2354Den 2496 32 25 := @join r2354Packed 2354 r2354Den 2496 16 16 8 17 r2354G156 r2354G157
private theorem r2354S2528N32 : Budget r2354Packed 2354 r2354Den 2528 32 38 := @join r2354Packed 2354 r2354Den 2528 16 16 9 29 r2354G158 r2354G159
private theorem r2354S2560N32 : Budget r2354Packed 2354 r2354Den 2560 32 60 := @join r2354Packed 2354 r2354Den 2560 16 16 31 29 r2354G160 r2354G161
private theorem r2354S2592N32 : Budget r2354Packed 2354 r2354Den 2592 32 103 := @join r2354Packed 2354 r2354Den 2592 16 16 41 62 r2354G162 r2354G163
private theorem r2354S2624N32 : Budget r2354Packed 2354 r2354Den 2624 32 107 := @join r2354Packed 2354 r2354Den 2624 16 16 44 63 r2354G164 r2354G165
private theorem r2354S2656N32 : Budget r2354Packed 2354 r2354Den 2656 32 227 := @join r2354Packed 2354 r2354Den 2656 16 16 156 71 r2354G166 r2354G167
private theorem r2354S2688N20 : Budget r2354Packed 2354 r2354Den 2688 20 3 := @join r2354Packed 2354 r2354Den 2688 16 4 3 0 r2354G168 r2354G169
private theorem r2354S2304N64 : Budget r2354Packed 2354 r2354Den 2304 64 86 := @join r2354Packed 2354 r2354Den 2304 32 32 4 82 r2354S2304N32 r2354S2336N32
private theorem r2354S2368N64 : Budget r2354Packed 2354 r2354Den 2368 64 98 := @join r2354Packed 2354 r2354Den 2368 32 32 59 39 r2354S2368N32 r2354S2400N32
private theorem r2354S2432N64 : Budget r2354Packed 2354 r2354Den 2432 64 45 := @join r2354Packed 2354 r2354Den 2432 32 32 22 23 r2354S2432N32 r2354S2464N32
private theorem r2354S2496N64 : Budget r2354Packed 2354 r2354Den 2496 64 63 := @join r2354Packed 2354 r2354Den 2496 32 32 25 38 r2354S2496N32 r2354S2528N32
private theorem r2354S2560N64 : Budget r2354Packed 2354 r2354Den 2560 64 163 := @join r2354Packed 2354 r2354Den 2560 32 32 60 103 r2354S2560N32 r2354S2592N32
private theorem r2354S2624N64 : Budget r2354Packed 2354 r2354Den 2624 64 334 := @join r2354Packed 2354 r2354Den 2624 32 32 107 227 r2354S2624N32 r2354S2656N32
private theorem r2354S2304N128 : Budget r2354Packed 2354 r2354Den 2304 128 184 := @join r2354Packed 2354 r2354Den 2304 64 64 86 98 r2354S2304N64 r2354S2368N64
private theorem r2354S2432N128 : Budget r2354Packed 2354 r2354Den 2432 128 108 := @join r2354Packed 2354 r2354Den 2432 64 64 45 63 r2354S2432N64 r2354S2496N64
private theorem r2354S2560N128 : Budget r2354Packed 2354 r2354Den 2560 128 497 := @join r2354Packed 2354 r2354Den 2560 64 64 163 334 r2354S2560N64 r2354S2624N64
private theorem r2354S2304N256 : Budget r2354Packed 2354 r2354Den 2304 256 292 := @join r2354Packed 2354 r2354Den 2304 128 128 184 108 r2354S2304N128 r2354S2432N128
private theorem r2354S2560N148 : Budget r2354Packed 2354 r2354Den 2560 148 500 := @join r2354Packed 2354 r2354Den 2560 128 20 497 3 r2354S2560N128 r2354S2688N20
private theorem r2354S2304N404 : Budget r2354Packed 2354 r2354Den 2304 404 792 := @join r2354Packed 2354 r2354Den 2304 256 148 292 500 r2354S2304N256 r2354S2560N148
theorem r2354Part3 : Budget r2354Packed 2354 r2354Den 2304 404 792 := r2354S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
