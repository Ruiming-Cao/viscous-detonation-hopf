import Round2uBatch2382Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2382G144 : Budget r2382Packed 2382 r2382Den 2304 16 1 := by decide +kernel
private theorem r2382G145 : Budget r2382Packed 2382 r2382Den 2320 16 1 := by decide +kernel
private theorem r2382G146 : Budget r2382Packed 2382 r2382Den 2336 16 2 := by decide +kernel
private theorem r2382G147 : Budget r2382Packed 2382 r2382Den 2352 16 5 := by decide +kernel
private theorem r2382G148 : Budget r2382Packed 2382 r2382Den 2368 16 34 := by decide +kernel
private theorem r2382G149 : Budget r2382Packed 2382 r2382Den 2384 16 34 := by decide +kernel
private theorem r2382G150 : Budget r2382Packed 2382 r2382Den 2400 16 16 := by decide +kernel
private theorem r2382G151 : Budget r2382Packed 2382 r2382Den 2416 16 18 := by decide +kernel
private theorem r2382G152 : Budget r2382Packed 2382 r2382Den 2432 16 29 := by decide +kernel
private theorem r2382G153 : Budget r2382Packed 2382 r2382Den 2448 16 18 := by decide +kernel
private theorem r2382G154 : Budget r2382Packed 2382 r2382Den 2464 16 24 := by decide +kernel
private theorem r2382G155 : Budget r2382Packed 2382 r2382Den 2480 16 15 := by decide +kernel
private theorem r2382G156 : Budget r2382Packed 2382 r2382Den 2496 16 19 := by decide +kernel
private theorem r2382G157 : Budget r2382Packed 2382 r2382Den 2512 16 19 := by decide +kernel
private theorem r2382G158 : Budget r2382Packed 2382 r2382Den 2528 16 33 := by decide +kernel
private theorem r2382G159 : Budget r2382Packed 2382 r2382Den 2544 16 30 := by decide +kernel
private theorem r2382G160 : Budget r2382Packed 2382 r2382Den 2560 16 38 := by decide +kernel
private theorem r2382G161 : Budget r2382Packed 2382 r2382Den 2576 16 37 := by decide +kernel
private theorem r2382G162 : Budget r2382Packed 2382 r2382Den 2592 16 113 := by decide +kernel
private theorem r2382G163 : Budget r2382Packed 2382 r2382Den 2608 16 99 := by decide +kernel
private theorem r2382G164 : Budget r2382Packed 2382 r2382Den 2624 16 133 := by decide +kernel
private theorem r2382G165 : Budget r2382Packed 2382 r2382Den 2640 16 127 := by decide +kernel
private theorem r2382G166 : Budget r2382Packed 2382 r2382Den 2656 16 212 := by decide +kernel
private theorem r2382G167 : Budget r2382Packed 2382 r2382Den 2672 16 143 := by decide +kernel
private theorem r2382G168 : Budget r2382Packed 2382 r2382Den 2688 16 6 := by decide +kernel
private theorem r2382G169 : Budget r2382Packed 2382 r2382Den 2704 4 0 := by decide +kernel
private theorem r2382S2304N32 : Budget r2382Packed 2382 r2382Den 2304 32 2 := @join r2382Packed 2382 r2382Den 2304 16 16 1 1 r2382G144 r2382G145
private theorem r2382S2336N32 : Budget r2382Packed 2382 r2382Den 2336 32 7 := @join r2382Packed 2382 r2382Den 2336 16 16 2 5 r2382G146 r2382G147
private theorem r2382S2368N32 : Budget r2382Packed 2382 r2382Den 2368 32 68 := @join r2382Packed 2382 r2382Den 2368 16 16 34 34 r2382G148 r2382G149
private theorem r2382S2400N32 : Budget r2382Packed 2382 r2382Den 2400 32 34 := @join r2382Packed 2382 r2382Den 2400 16 16 16 18 r2382G150 r2382G151
private theorem r2382S2432N32 : Budget r2382Packed 2382 r2382Den 2432 32 47 := @join r2382Packed 2382 r2382Den 2432 16 16 29 18 r2382G152 r2382G153
private theorem r2382S2464N32 : Budget r2382Packed 2382 r2382Den 2464 32 39 := @join r2382Packed 2382 r2382Den 2464 16 16 24 15 r2382G154 r2382G155
private theorem r2382S2496N32 : Budget r2382Packed 2382 r2382Den 2496 32 38 := @join r2382Packed 2382 r2382Den 2496 16 16 19 19 r2382G156 r2382G157
private theorem r2382S2528N32 : Budget r2382Packed 2382 r2382Den 2528 32 63 := @join r2382Packed 2382 r2382Den 2528 16 16 33 30 r2382G158 r2382G159
private theorem r2382S2560N32 : Budget r2382Packed 2382 r2382Den 2560 32 75 := @join r2382Packed 2382 r2382Den 2560 16 16 38 37 r2382G160 r2382G161
private theorem r2382S2592N32 : Budget r2382Packed 2382 r2382Den 2592 32 212 := @join r2382Packed 2382 r2382Den 2592 16 16 113 99 r2382G162 r2382G163
private theorem r2382S2624N32 : Budget r2382Packed 2382 r2382Den 2624 32 260 := @join r2382Packed 2382 r2382Den 2624 16 16 133 127 r2382G164 r2382G165
private theorem r2382S2656N32 : Budget r2382Packed 2382 r2382Den 2656 32 355 := @join r2382Packed 2382 r2382Den 2656 16 16 212 143 r2382G166 r2382G167
private theorem r2382S2688N20 : Budget r2382Packed 2382 r2382Den 2688 20 6 := @join r2382Packed 2382 r2382Den 2688 16 4 6 0 r2382G168 r2382G169
private theorem r2382S2304N64 : Budget r2382Packed 2382 r2382Den 2304 64 9 := @join r2382Packed 2382 r2382Den 2304 32 32 2 7 r2382S2304N32 r2382S2336N32
private theorem r2382S2368N64 : Budget r2382Packed 2382 r2382Den 2368 64 102 := @join r2382Packed 2382 r2382Den 2368 32 32 68 34 r2382S2368N32 r2382S2400N32
private theorem r2382S2432N64 : Budget r2382Packed 2382 r2382Den 2432 64 86 := @join r2382Packed 2382 r2382Den 2432 32 32 47 39 r2382S2432N32 r2382S2464N32
private theorem r2382S2496N64 : Budget r2382Packed 2382 r2382Den 2496 64 101 := @join r2382Packed 2382 r2382Den 2496 32 32 38 63 r2382S2496N32 r2382S2528N32
private theorem r2382S2560N64 : Budget r2382Packed 2382 r2382Den 2560 64 287 := @join r2382Packed 2382 r2382Den 2560 32 32 75 212 r2382S2560N32 r2382S2592N32
private theorem r2382S2624N64 : Budget r2382Packed 2382 r2382Den 2624 64 615 := @join r2382Packed 2382 r2382Den 2624 32 32 260 355 r2382S2624N32 r2382S2656N32
private theorem r2382S2304N128 : Budget r2382Packed 2382 r2382Den 2304 128 111 := @join r2382Packed 2382 r2382Den 2304 64 64 9 102 r2382S2304N64 r2382S2368N64
private theorem r2382S2432N128 : Budget r2382Packed 2382 r2382Den 2432 128 187 := @join r2382Packed 2382 r2382Den 2432 64 64 86 101 r2382S2432N64 r2382S2496N64
private theorem r2382S2560N128 : Budget r2382Packed 2382 r2382Den 2560 128 902 := @join r2382Packed 2382 r2382Den 2560 64 64 287 615 r2382S2560N64 r2382S2624N64
private theorem r2382S2304N256 : Budget r2382Packed 2382 r2382Den 2304 256 298 := @join r2382Packed 2382 r2382Den 2304 128 128 111 187 r2382S2304N128 r2382S2432N128
private theorem r2382S2560N148 : Budget r2382Packed 2382 r2382Den 2560 148 908 := @join r2382Packed 2382 r2382Den 2560 128 20 902 6 r2382S2560N128 r2382S2688N20
private theorem r2382S2304N404 : Budget r2382Packed 2382 r2382Den 2304 404 1206 := @join r2382Packed 2382 r2382Den 2304 256 148 298 908 r2382S2304N256 r2382S2560N148
theorem r2382Part3 : Budget r2382Packed 2382 r2382Den 2304 404 1206 := r2382S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
