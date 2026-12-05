import Round2uBatch2295Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2295G144 : Budget r2295Packed 2295 r2295Den 2304 16 6 := by decide +kernel
private theorem r2295G145 : Budget r2295Packed 2295 r2295Den 2320 16 11 := by decide +kernel
private theorem r2295G146 : Budget r2295Packed 2295 r2295Den 2336 16 5 := by decide +kernel
private theorem r2295G147 : Budget r2295Packed 2295 r2295Den 2352 16 3 := by decide +kernel
private theorem r2295G148 : Budget r2295Packed 2295 r2295Den 2368 16 2 := by decide +kernel
private theorem r2295G149 : Budget r2295Packed 2295 r2295Den 2384 16 2 := by decide +kernel
private theorem r2295G150 : Budget r2295Packed 2295 r2295Den 2400 16 2 := by decide +kernel
private theorem r2295G151 : Budget r2295Packed 2295 r2295Den 2416 16 2 := by decide +kernel
private theorem r2295G152 : Budget r2295Packed 2295 r2295Den 2432 16 1 := by decide +kernel
private theorem r2295G153 : Budget r2295Packed 2295 r2295Den 2448 16 1 := by decide +kernel
private theorem r2295G154 : Budget r2295Packed 2295 r2295Den 2464 16 1 := by decide +kernel
private theorem r2295G155 : Budget r2295Packed 2295 r2295Den 2480 16 1 := by decide +kernel
private theorem r2295G156 : Budget r2295Packed 2295 r2295Den 2496 16 1 := by decide +kernel
private theorem r2295G157 : Budget r2295Packed 2295 r2295Den 2512 16 2 := by decide +kernel
private theorem r2295G158 : Budget r2295Packed 2295 r2295Den 2528 16 1 := by decide +kernel
private theorem r2295G159 : Budget r2295Packed 2295 r2295Den 2544 16 2 := by decide +kernel
private theorem r2295G160 : Budget r2295Packed 2295 r2295Den 2560 16 3 := by decide +kernel
private theorem r2295G161 : Budget r2295Packed 2295 r2295Den 2576 16 3 := by decide +kernel
private theorem r2295G162 : Budget r2295Packed 2295 r2295Den 2592 16 3 := by decide +kernel
private theorem r2295G163 : Budget r2295Packed 2295 r2295Den 2608 16 3 := by decide +kernel
private theorem r2295G164 : Budget r2295Packed 2295 r2295Den 2624 16 4 := by decide +kernel
private theorem r2295G165 : Budget r2295Packed 2295 r2295Den 2640 16 8 := by decide +kernel
private theorem r2295G166 : Budget r2295Packed 2295 r2295Den 2656 16 8 := by decide +kernel
private theorem r2295G167 : Budget r2295Packed 2295 r2295Den 2672 16 5 := by decide +kernel
private theorem r2295G168 : Budget r2295Packed 2295 r2295Den 2688 16 1 := by decide +kernel
private theorem r2295G169 : Budget r2295Packed 2295 r2295Den 2704 4 0 := by decide +kernel
private theorem r2295S2304N32 : Budget r2295Packed 2295 r2295Den 2304 32 17 := @join r2295Packed 2295 r2295Den 2304 16 16 6 11 r2295G144 r2295G145
private theorem r2295S2336N32 : Budget r2295Packed 2295 r2295Den 2336 32 8 := @join r2295Packed 2295 r2295Den 2336 16 16 5 3 r2295G146 r2295G147
private theorem r2295S2368N32 : Budget r2295Packed 2295 r2295Den 2368 32 4 := @join r2295Packed 2295 r2295Den 2368 16 16 2 2 r2295G148 r2295G149
private theorem r2295S2400N32 : Budget r2295Packed 2295 r2295Den 2400 32 4 := @join r2295Packed 2295 r2295Den 2400 16 16 2 2 r2295G150 r2295G151
private theorem r2295S2432N32 : Budget r2295Packed 2295 r2295Den 2432 32 2 := @join r2295Packed 2295 r2295Den 2432 16 16 1 1 r2295G152 r2295G153
private theorem r2295S2464N32 : Budget r2295Packed 2295 r2295Den 2464 32 2 := @join r2295Packed 2295 r2295Den 2464 16 16 1 1 r2295G154 r2295G155
private theorem r2295S2496N32 : Budget r2295Packed 2295 r2295Den 2496 32 3 := @join r2295Packed 2295 r2295Den 2496 16 16 1 2 r2295G156 r2295G157
private theorem r2295S2528N32 : Budget r2295Packed 2295 r2295Den 2528 32 3 := @join r2295Packed 2295 r2295Den 2528 16 16 1 2 r2295G158 r2295G159
private theorem r2295S2560N32 : Budget r2295Packed 2295 r2295Den 2560 32 6 := @join r2295Packed 2295 r2295Den 2560 16 16 3 3 r2295G160 r2295G161
private theorem r2295S2592N32 : Budget r2295Packed 2295 r2295Den 2592 32 6 := @join r2295Packed 2295 r2295Den 2592 16 16 3 3 r2295G162 r2295G163
private theorem r2295S2624N32 : Budget r2295Packed 2295 r2295Den 2624 32 12 := @join r2295Packed 2295 r2295Den 2624 16 16 4 8 r2295G164 r2295G165
private theorem r2295S2656N32 : Budget r2295Packed 2295 r2295Den 2656 32 13 := @join r2295Packed 2295 r2295Den 2656 16 16 8 5 r2295G166 r2295G167
private theorem r2295S2688N20 : Budget r2295Packed 2295 r2295Den 2688 20 1 := @join r2295Packed 2295 r2295Den 2688 16 4 1 0 r2295G168 r2295G169
private theorem r2295S2304N64 : Budget r2295Packed 2295 r2295Den 2304 64 25 := @join r2295Packed 2295 r2295Den 2304 32 32 17 8 r2295S2304N32 r2295S2336N32
private theorem r2295S2368N64 : Budget r2295Packed 2295 r2295Den 2368 64 8 := @join r2295Packed 2295 r2295Den 2368 32 32 4 4 r2295S2368N32 r2295S2400N32
private theorem r2295S2432N64 : Budget r2295Packed 2295 r2295Den 2432 64 4 := @join r2295Packed 2295 r2295Den 2432 32 32 2 2 r2295S2432N32 r2295S2464N32
private theorem r2295S2496N64 : Budget r2295Packed 2295 r2295Den 2496 64 6 := @join r2295Packed 2295 r2295Den 2496 32 32 3 3 r2295S2496N32 r2295S2528N32
private theorem r2295S2560N64 : Budget r2295Packed 2295 r2295Den 2560 64 12 := @join r2295Packed 2295 r2295Den 2560 32 32 6 6 r2295S2560N32 r2295S2592N32
private theorem r2295S2624N64 : Budget r2295Packed 2295 r2295Den 2624 64 25 := @join r2295Packed 2295 r2295Den 2624 32 32 12 13 r2295S2624N32 r2295S2656N32
private theorem r2295S2304N128 : Budget r2295Packed 2295 r2295Den 2304 128 33 := @join r2295Packed 2295 r2295Den 2304 64 64 25 8 r2295S2304N64 r2295S2368N64
private theorem r2295S2432N128 : Budget r2295Packed 2295 r2295Den 2432 128 10 := @join r2295Packed 2295 r2295Den 2432 64 64 4 6 r2295S2432N64 r2295S2496N64
private theorem r2295S2560N128 : Budget r2295Packed 2295 r2295Den 2560 128 37 := @join r2295Packed 2295 r2295Den 2560 64 64 12 25 r2295S2560N64 r2295S2624N64
private theorem r2295S2304N256 : Budget r2295Packed 2295 r2295Den 2304 256 43 := @join r2295Packed 2295 r2295Den 2304 128 128 33 10 r2295S2304N128 r2295S2432N128
private theorem r2295S2560N148 : Budget r2295Packed 2295 r2295Den 2560 148 38 := @join r2295Packed 2295 r2295Den 2560 128 20 37 1 r2295S2560N128 r2295S2688N20
private theorem r2295S2304N404 : Budget r2295Packed 2295 r2295Den 2304 404 81 := @join r2295Packed 2295 r2295Den 2304 256 148 43 38 r2295S2304N256 r2295S2560N148
theorem r2295Part3 : Budget r2295Packed 2295 r2295Den 2304 404 81 := r2295S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
