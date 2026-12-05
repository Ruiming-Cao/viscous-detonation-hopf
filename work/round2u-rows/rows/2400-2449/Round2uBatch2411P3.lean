import Round2uBatch2411Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2411G144 : Budget r2411Packed 2411 r2411Den 2304 16 1 := by decide +kernel
private theorem r2411G145 : Budget r2411Packed 2411 r2411Den 2320 16 1 := by decide +kernel
private theorem r2411G146 : Budget r2411Packed 2411 r2411Den 2336 16 1 := by decide +kernel
private theorem r2411G147 : Budget r2411Packed 2411 r2411Den 2352 16 1 := by decide +kernel
private theorem r2411G148 : Budget r2411Packed 2411 r2411Den 2368 16 5 := by decide +kernel
private theorem r2411G149 : Budget r2411Packed 2411 r2411Den 2384 16 49 := by decide +kernel
private theorem r2411G150 : Budget r2411Packed 2411 r2411Den 2400 16 68 := by decide +kernel
private theorem r2411G151 : Budget r2411Packed 2411 r2411Den 2416 16 21 := by decide +kernel
private theorem r2411G152 : Budget r2411Packed 2411 r2411Den 2432 16 14 := by decide +kernel
private theorem r2411G153 : Budget r2411Packed 2411 r2411Den 2448 16 11 := by decide +kernel
private theorem r2411G154 : Budget r2411Packed 2411 r2411Den 2464 16 21 := by decide +kernel
private theorem r2411G155 : Budget r2411Packed 2411 r2411Den 2480 16 10 := by decide +kernel
private theorem r2411G156 : Budget r2411Packed 2411 r2411Den 2496 16 11 := by decide +kernel
private theorem r2411G157 : Budget r2411Packed 2411 r2411Den 2512 16 23 := by decide +kernel
private theorem r2411G158 : Budget r2411Packed 2411 r2411Den 2528 16 12 := by decide +kernel
private theorem r2411G159 : Budget r2411Packed 2411 r2411Den 2544 16 23 := by decide +kernel
private theorem r2411G160 : Budget r2411Packed 2411 r2411Den 2560 16 26 := by decide +kernel
private theorem r2411G161 : Budget r2411Packed 2411 r2411Den 2576 16 15 := by decide +kernel
private theorem r2411G162 : Budget r2411Packed 2411 r2411Den 2592 16 25 := by decide +kernel
private theorem r2411G163 : Budget r2411Packed 2411 r2411Den 2608 16 35 := by decide +kernel
private theorem r2411G164 : Budget r2411Packed 2411 r2411Den 2624 16 33 := by decide +kernel
private theorem r2411G165 : Budget r2411Packed 2411 r2411Den 2640 16 80 := by decide +kernel
private theorem r2411G166 : Budget r2411Packed 2411 r2411Den 2656 16 137 := by decide +kernel
private theorem r2411G167 : Budget r2411Packed 2411 r2411Den 2672 16 122 := by decide +kernel
private theorem r2411G168 : Budget r2411Packed 2411 r2411Den 2688 16 3 := by decide +kernel
private theorem r2411G169 : Budget r2411Packed 2411 r2411Den 2704 4 0 := by decide +kernel
private theorem r2411S2304N32 : Budget r2411Packed 2411 r2411Den 2304 32 2 := @join r2411Packed 2411 r2411Den 2304 16 16 1 1 r2411G144 r2411G145
private theorem r2411S2336N32 : Budget r2411Packed 2411 r2411Den 2336 32 2 := @join r2411Packed 2411 r2411Den 2336 16 16 1 1 r2411G146 r2411G147
private theorem r2411S2368N32 : Budget r2411Packed 2411 r2411Den 2368 32 54 := @join r2411Packed 2411 r2411Den 2368 16 16 5 49 r2411G148 r2411G149
private theorem r2411S2400N32 : Budget r2411Packed 2411 r2411Den 2400 32 89 := @join r2411Packed 2411 r2411Den 2400 16 16 68 21 r2411G150 r2411G151
private theorem r2411S2432N32 : Budget r2411Packed 2411 r2411Den 2432 32 25 := @join r2411Packed 2411 r2411Den 2432 16 16 14 11 r2411G152 r2411G153
private theorem r2411S2464N32 : Budget r2411Packed 2411 r2411Den 2464 32 31 := @join r2411Packed 2411 r2411Den 2464 16 16 21 10 r2411G154 r2411G155
private theorem r2411S2496N32 : Budget r2411Packed 2411 r2411Den 2496 32 34 := @join r2411Packed 2411 r2411Den 2496 16 16 11 23 r2411G156 r2411G157
private theorem r2411S2528N32 : Budget r2411Packed 2411 r2411Den 2528 32 35 := @join r2411Packed 2411 r2411Den 2528 16 16 12 23 r2411G158 r2411G159
private theorem r2411S2560N32 : Budget r2411Packed 2411 r2411Den 2560 32 41 := @join r2411Packed 2411 r2411Den 2560 16 16 26 15 r2411G160 r2411G161
private theorem r2411S2592N32 : Budget r2411Packed 2411 r2411Den 2592 32 60 := @join r2411Packed 2411 r2411Den 2592 16 16 25 35 r2411G162 r2411G163
private theorem r2411S2624N32 : Budget r2411Packed 2411 r2411Den 2624 32 113 := @join r2411Packed 2411 r2411Den 2624 16 16 33 80 r2411G164 r2411G165
private theorem r2411S2656N32 : Budget r2411Packed 2411 r2411Den 2656 32 259 := @join r2411Packed 2411 r2411Den 2656 16 16 137 122 r2411G166 r2411G167
private theorem r2411S2688N20 : Budget r2411Packed 2411 r2411Den 2688 20 3 := @join r2411Packed 2411 r2411Den 2688 16 4 3 0 r2411G168 r2411G169
private theorem r2411S2304N64 : Budget r2411Packed 2411 r2411Den 2304 64 4 := @join r2411Packed 2411 r2411Den 2304 32 32 2 2 r2411S2304N32 r2411S2336N32
private theorem r2411S2368N64 : Budget r2411Packed 2411 r2411Den 2368 64 143 := @join r2411Packed 2411 r2411Den 2368 32 32 54 89 r2411S2368N32 r2411S2400N32
private theorem r2411S2432N64 : Budget r2411Packed 2411 r2411Den 2432 64 56 := @join r2411Packed 2411 r2411Den 2432 32 32 25 31 r2411S2432N32 r2411S2464N32
private theorem r2411S2496N64 : Budget r2411Packed 2411 r2411Den 2496 64 69 := @join r2411Packed 2411 r2411Den 2496 32 32 34 35 r2411S2496N32 r2411S2528N32
private theorem r2411S2560N64 : Budget r2411Packed 2411 r2411Den 2560 64 101 := @join r2411Packed 2411 r2411Den 2560 32 32 41 60 r2411S2560N32 r2411S2592N32
private theorem r2411S2624N64 : Budget r2411Packed 2411 r2411Den 2624 64 372 := @join r2411Packed 2411 r2411Den 2624 32 32 113 259 r2411S2624N32 r2411S2656N32
private theorem r2411S2304N128 : Budget r2411Packed 2411 r2411Den 2304 128 147 := @join r2411Packed 2411 r2411Den 2304 64 64 4 143 r2411S2304N64 r2411S2368N64
private theorem r2411S2432N128 : Budget r2411Packed 2411 r2411Den 2432 128 125 := @join r2411Packed 2411 r2411Den 2432 64 64 56 69 r2411S2432N64 r2411S2496N64
private theorem r2411S2560N128 : Budget r2411Packed 2411 r2411Den 2560 128 473 := @join r2411Packed 2411 r2411Den 2560 64 64 101 372 r2411S2560N64 r2411S2624N64
private theorem r2411S2304N256 : Budget r2411Packed 2411 r2411Den 2304 256 272 := @join r2411Packed 2411 r2411Den 2304 128 128 147 125 r2411S2304N128 r2411S2432N128
private theorem r2411S2560N148 : Budget r2411Packed 2411 r2411Den 2560 148 476 := @join r2411Packed 2411 r2411Den 2560 128 20 473 3 r2411S2560N128 r2411S2688N20
private theorem r2411S2304N404 : Budget r2411Packed 2411 r2411Den 2304 404 748 := @join r2411Packed 2411 r2411Den 2304 256 148 272 476 r2411S2304N256 r2411S2560N148
theorem r2411Part3 : Budget r2411Packed 2411 r2411Den 2304 404 748 := r2411S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
