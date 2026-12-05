import Round2uBatch2608Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2608G144 : Budget r2608Packed 2608 r2608Den 2304 16 1 := by decide +kernel
private theorem r2608G145 : Budget r2608Packed 2608 r2608Den 2320 16 1 := by decide +kernel
private theorem r2608G146 : Budget r2608Packed 2608 r2608Den 2336 16 1 := by decide +kernel
private theorem r2608G147 : Budget r2608Packed 2608 r2608Den 2352 16 1 := by decide +kernel
private theorem r2608G148 : Budget r2608Packed 2608 r2608Den 2368 16 1 := by decide +kernel
private theorem r2608G149 : Budget r2608Packed 2608 r2608Den 2384 16 11 := by decide +kernel
private theorem r2608G150 : Budget r2608Packed 2608 r2608Den 2400 16 19 := by decide +kernel
private theorem r2608G151 : Budget r2608Packed 2608 r2608Den 2416 16 9 := by decide +kernel
private theorem r2608G152 : Budget r2608Packed 2608 r2608Den 2432 16 9 := by decide +kernel
private theorem r2608G153 : Budget r2608Packed 2608 r2608Den 2448 16 6 := by decide +kernel
private theorem r2608G154 : Budget r2608Packed 2608 r2608Den 2464 16 10 := by decide +kernel
private theorem r2608G155 : Budget r2608Packed 2608 r2608Den 2480 16 12 := by decide +kernel
private theorem r2608G156 : Budget r2608Packed 2608 r2608Den 2496 16 9 := by decide +kernel
private theorem r2608G157 : Budget r2608Packed 2608 r2608Den 2512 16 10 := by decide +kernel
private theorem r2608G158 : Budget r2608Packed 2608 r2608Den 2528 16 9 := by decide +kernel
private theorem r2608G159 : Budget r2608Packed 2608 r2608Den 2544 16 13 := by decide +kernel
private theorem r2608G160 : Budget r2608Packed 2608 r2608Den 2560 16 33 := by decide +kernel
private theorem r2608G161 : Budget r2608Packed 2608 r2608Den 2576 16 30 := by decide +kernel
private theorem r2608G162 : Budget r2608Packed 2608 r2608Den 2592 16 18 := by decide +kernel
private theorem r2608G163 : Budget r2608Packed 2608 r2608Den 2608 16 46 := by decide +kernel
private theorem r2608G164 : Budget r2608Packed 2608 r2608Den 2624 16 35 := by decide +kernel
private theorem r2608G165 : Budget r2608Packed 2608 r2608Den 2640 16 62 := by decide +kernel
private theorem r2608G166 : Budget r2608Packed 2608 r2608Den 2656 16 59 := by decide +kernel
private theorem r2608G167 : Budget r2608Packed 2608 r2608Den 2672 16 71 := by decide +kernel
private theorem r2608G168 : Budget r2608Packed 2608 r2608Den 2688 16 2 := by decide +kernel
private theorem r2608G169 : Budget r2608Packed 2608 r2608Den 2704 4 0 := by decide +kernel
private theorem r2608S2304N32 : Budget r2608Packed 2608 r2608Den 2304 32 2 := @join r2608Packed 2608 r2608Den 2304 16 16 1 1 r2608G144 r2608G145
private theorem r2608S2336N32 : Budget r2608Packed 2608 r2608Den 2336 32 2 := @join r2608Packed 2608 r2608Den 2336 16 16 1 1 r2608G146 r2608G147
private theorem r2608S2368N32 : Budget r2608Packed 2608 r2608Den 2368 32 12 := @join r2608Packed 2608 r2608Den 2368 16 16 1 11 r2608G148 r2608G149
private theorem r2608S2400N32 : Budget r2608Packed 2608 r2608Den 2400 32 28 := @join r2608Packed 2608 r2608Den 2400 16 16 19 9 r2608G150 r2608G151
private theorem r2608S2432N32 : Budget r2608Packed 2608 r2608Den 2432 32 15 := @join r2608Packed 2608 r2608Den 2432 16 16 9 6 r2608G152 r2608G153
private theorem r2608S2464N32 : Budget r2608Packed 2608 r2608Den 2464 32 22 := @join r2608Packed 2608 r2608Den 2464 16 16 10 12 r2608G154 r2608G155
private theorem r2608S2496N32 : Budget r2608Packed 2608 r2608Den 2496 32 19 := @join r2608Packed 2608 r2608Den 2496 16 16 9 10 r2608G156 r2608G157
private theorem r2608S2528N32 : Budget r2608Packed 2608 r2608Den 2528 32 22 := @join r2608Packed 2608 r2608Den 2528 16 16 9 13 r2608G158 r2608G159
private theorem r2608S2560N32 : Budget r2608Packed 2608 r2608Den 2560 32 63 := @join r2608Packed 2608 r2608Den 2560 16 16 33 30 r2608G160 r2608G161
private theorem r2608S2592N32 : Budget r2608Packed 2608 r2608Den 2592 32 64 := @join r2608Packed 2608 r2608Den 2592 16 16 18 46 r2608G162 r2608G163
private theorem r2608S2624N32 : Budget r2608Packed 2608 r2608Den 2624 32 97 := @join r2608Packed 2608 r2608Den 2624 16 16 35 62 r2608G164 r2608G165
private theorem r2608S2656N32 : Budget r2608Packed 2608 r2608Den 2656 32 130 := @join r2608Packed 2608 r2608Den 2656 16 16 59 71 r2608G166 r2608G167
private theorem r2608S2688N20 : Budget r2608Packed 2608 r2608Den 2688 20 2 := @join r2608Packed 2608 r2608Den 2688 16 4 2 0 r2608G168 r2608G169
private theorem r2608S2304N64 : Budget r2608Packed 2608 r2608Den 2304 64 4 := @join r2608Packed 2608 r2608Den 2304 32 32 2 2 r2608S2304N32 r2608S2336N32
private theorem r2608S2368N64 : Budget r2608Packed 2608 r2608Den 2368 64 40 := @join r2608Packed 2608 r2608Den 2368 32 32 12 28 r2608S2368N32 r2608S2400N32
private theorem r2608S2432N64 : Budget r2608Packed 2608 r2608Den 2432 64 37 := @join r2608Packed 2608 r2608Den 2432 32 32 15 22 r2608S2432N32 r2608S2464N32
private theorem r2608S2496N64 : Budget r2608Packed 2608 r2608Den 2496 64 41 := @join r2608Packed 2608 r2608Den 2496 32 32 19 22 r2608S2496N32 r2608S2528N32
private theorem r2608S2560N64 : Budget r2608Packed 2608 r2608Den 2560 64 127 := @join r2608Packed 2608 r2608Den 2560 32 32 63 64 r2608S2560N32 r2608S2592N32
private theorem r2608S2624N64 : Budget r2608Packed 2608 r2608Den 2624 64 227 := @join r2608Packed 2608 r2608Den 2624 32 32 97 130 r2608S2624N32 r2608S2656N32
private theorem r2608S2304N128 : Budget r2608Packed 2608 r2608Den 2304 128 44 := @join r2608Packed 2608 r2608Den 2304 64 64 4 40 r2608S2304N64 r2608S2368N64
private theorem r2608S2432N128 : Budget r2608Packed 2608 r2608Den 2432 128 78 := @join r2608Packed 2608 r2608Den 2432 64 64 37 41 r2608S2432N64 r2608S2496N64
private theorem r2608S2560N128 : Budget r2608Packed 2608 r2608Den 2560 128 354 := @join r2608Packed 2608 r2608Den 2560 64 64 127 227 r2608S2560N64 r2608S2624N64
private theorem r2608S2304N256 : Budget r2608Packed 2608 r2608Den 2304 256 122 := @join r2608Packed 2608 r2608Den 2304 128 128 44 78 r2608S2304N128 r2608S2432N128
private theorem r2608S2560N148 : Budget r2608Packed 2608 r2608Den 2560 148 356 := @join r2608Packed 2608 r2608Den 2560 128 20 354 2 r2608S2560N128 r2608S2688N20
private theorem r2608S2304N404 : Budget r2608Packed 2608 r2608Den 2304 404 478 := @join r2608Packed 2608 r2608Den 2304 256 148 122 356 r2608S2304N256 r2608S2560N148
theorem r2608Part3 : Budget r2608Packed 2608 r2608Den 2304 404 478 := r2608S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
