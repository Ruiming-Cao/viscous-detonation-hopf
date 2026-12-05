import Round2uBatch2636Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2636G144 : Budget r2636Packed 2636 r2636Den 2304 16 1 := by decide +kernel
private theorem r2636G145 : Budget r2636Packed 2636 r2636Den 2320 16 1 := by decide +kernel
private theorem r2636G146 : Budget r2636Packed 2636 r2636Den 2336 16 1 := by decide +kernel
private theorem r2636G147 : Budget r2636Packed 2636 r2636Den 2352 16 1 := by decide +kernel
private theorem r2636G148 : Budget r2636Packed 2636 r2636Den 2368 16 1 := by decide +kernel
private theorem r2636G149 : Budget r2636Packed 2636 r2636Den 2384 16 11 := by decide +kernel
private theorem r2636G150 : Budget r2636Packed 2636 r2636Den 2400 16 11 := by decide +kernel
private theorem r2636G151 : Budget r2636Packed 2636 r2636Den 2416 16 13 := by decide +kernel
private theorem r2636G152 : Budget r2636Packed 2636 r2636Den 2432 16 10 := by decide +kernel
private theorem r2636G153 : Budget r2636Packed 2636 r2636Den 2448 16 8 := by decide +kernel
private theorem r2636G154 : Budget r2636Packed 2636 r2636Den 2464 16 7 := by decide +kernel
private theorem r2636G155 : Budget r2636Packed 2636 r2636Den 2480 16 6 := by decide +kernel
private theorem r2636G156 : Budget r2636Packed 2636 r2636Den 2496 16 7 := by decide +kernel
private theorem r2636G157 : Budget r2636Packed 2636 r2636Den 2512 16 10 := by decide +kernel
private theorem r2636G158 : Budget r2636Packed 2636 r2636Den 2528 16 10 := by decide +kernel
private theorem r2636G159 : Budget r2636Packed 2636 r2636Den 2544 16 15 := by decide +kernel
private theorem r2636G160 : Budget r2636Packed 2636 r2636Den 2560 16 16 := by decide +kernel
private theorem r2636G161 : Budget r2636Packed 2636 r2636Den 2576 16 13 := by decide +kernel
private theorem r2636G162 : Budget r2636Packed 2636 r2636Den 2592 16 12 := by decide +kernel
private theorem r2636G163 : Budget r2636Packed 2636 r2636Den 2608 16 23 := by decide +kernel
private theorem r2636G164 : Budget r2636Packed 2636 r2636Den 2624 16 18 := by decide +kernel
private theorem r2636G165 : Budget r2636Packed 2636 r2636Den 2640 16 61 := by decide +kernel
private theorem r2636G166 : Budget r2636Packed 2636 r2636Den 2656 16 49 := by decide +kernel
private theorem r2636G167 : Budget r2636Packed 2636 r2636Den 2672 16 43 := by decide +kernel
private theorem r2636G168 : Budget r2636Packed 2636 r2636Den 2688 16 2 := by decide +kernel
private theorem r2636G169 : Budget r2636Packed 2636 r2636Den 2704 4 0 := by decide +kernel
private theorem r2636S2304N32 : Budget r2636Packed 2636 r2636Den 2304 32 2 := @join r2636Packed 2636 r2636Den 2304 16 16 1 1 r2636G144 r2636G145
private theorem r2636S2336N32 : Budget r2636Packed 2636 r2636Den 2336 32 2 := @join r2636Packed 2636 r2636Den 2336 16 16 1 1 r2636G146 r2636G147
private theorem r2636S2368N32 : Budget r2636Packed 2636 r2636Den 2368 32 12 := @join r2636Packed 2636 r2636Den 2368 16 16 1 11 r2636G148 r2636G149
private theorem r2636S2400N32 : Budget r2636Packed 2636 r2636Den 2400 32 24 := @join r2636Packed 2636 r2636Den 2400 16 16 11 13 r2636G150 r2636G151
private theorem r2636S2432N32 : Budget r2636Packed 2636 r2636Den 2432 32 18 := @join r2636Packed 2636 r2636Den 2432 16 16 10 8 r2636G152 r2636G153
private theorem r2636S2464N32 : Budget r2636Packed 2636 r2636Den 2464 32 13 := @join r2636Packed 2636 r2636Den 2464 16 16 7 6 r2636G154 r2636G155
private theorem r2636S2496N32 : Budget r2636Packed 2636 r2636Den 2496 32 17 := @join r2636Packed 2636 r2636Den 2496 16 16 7 10 r2636G156 r2636G157
private theorem r2636S2528N32 : Budget r2636Packed 2636 r2636Den 2528 32 25 := @join r2636Packed 2636 r2636Den 2528 16 16 10 15 r2636G158 r2636G159
private theorem r2636S2560N32 : Budget r2636Packed 2636 r2636Den 2560 32 29 := @join r2636Packed 2636 r2636Den 2560 16 16 16 13 r2636G160 r2636G161
private theorem r2636S2592N32 : Budget r2636Packed 2636 r2636Den 2592 32 35 := @join r2636Packed 2636 r2636Den 2592 16 16 12 23 r2636G162 r2636G163
private theorem r2636S2624N32 : Budget r2636Packed 2636 r2636Den 2624 32 79 := @join r2636Packed 2636 r2636Den 2624 16 16 18 61 r2636G164 r2636G165
private theorem r2636S2656N32 : Budget r2636Packed 2636 r2636Den 2656 32 92 := @join r2636Packed 2636 r2636Den 2656 16 16 49 43 r2636G166 r2636G167
private theorem r2636S2688N20 : Budget r2636Packed 2636 r2636Den 2688 20 2 := @join r2636Packed 2636 r2636Den 2688 16 4 2 0 r2636G168 r2636G169
private theorem r2636S2304N64 : Budget r2636Packed 2636 r2636Den 2304 64 4 := @join r2636Packed 2636 r2636Den 2304 32 32 2 2 r2636S2304N32 r2636S2336N32
private theorem r2636S2368N64 : Budget r2636Packed 2636 r2636Den 2368 64 36 := @join r2636Packed 2636 r2636Den 2368 32 32 12 24 r2636S2368N32 r2636S2400N32
private theorem r2636S2432N64 : Budget r2636Packed 2636 r2636Den 2432 64 31 := @join r2636Packed 2636 r2636Den 2432 32 32 18 13 r2636S2432N32 r2636S2464N32
private theorem r2636S2496N64 : Budget r2636Packed 2636 r2636Den 2496 64 42 := @join r2636Packed 2636 r2636Den 2496 32 32 17 25 r2636S2496N32 r2636S2528N32
private theorem r2636S2560N64 : Budget r2636Packed 2636 r2636Den 2560 64 64 := @join r2636Packed 2636 r2636Den 2560 32 32 29 35 r2636S2560N32 r2636S2592N32
private theorem r2636S2624N64 : Budget r2636Packed 2636 r2636Den 2624 64 171 := @join r2636Packed 2636 r2636Den 2624 32 32 79 92 r2636S2624N32 r2636S2656N32
private theorem r2636S2304N128 : Budget r2636Packed 2636 r2636Den 2304 128 40 := @join r2636Packed 2636 r2636Den 2304 64 64 4 36 r2636S2304N64 r2636S2368N64
private theorem r2636S2432N128 : Budget r2636Packed 2636 r2636Den 2432 128 73 := @join r2636Packed 2636 r2636Den 2432 64 64 31 42 r2636S2432N64 r2636S2496N64
private theorem r2636S2560N128 : Budget r2636Packed 2636 r2636Den 2560 128 235 := @join r2636Packed 2636 r2636Den 2560 64 64 64 171 r2636S2560N64 r2636S2624N64
private theorem r2636S2304N256 : Budget r2636Packed 2636 r2636Den 2304 256 113 := @join r2636Packed 2636 r2636Den 2304 128 128 40 73 r2636S2304N128 r2636S2432N128
private theorem r2636S2560N148 : Budget r2636Packed 2636 r2636Den 2560 148 237 := @join r2636Packed 2636 r2636Den 2560 128 20 235 2 r2636S2560N128 r2636S2688N20
private theorem r2636S2304N404 : Budget r2636Packed 2636 r2636Den 2304 404 350 := @join r2636Packed 2636 r2636Den 2304 256 148 113 237 r2636S2304N256 r2636S2560N148
theorem r2636Part3 : Budget r2636Packed 2636 r2636Den 2304 404 350 := r2636S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
