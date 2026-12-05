import Round2uBatch2339Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2339G144 : Budget r2339Packed 2339 r2339Den 2304 16 6 := by decide +kernel
private theorem r2339G145 : Budget r2339Packed 2339 r2339Den 2320 16 30 := by decide +kernel
private theorem r2339G146 : Budget r2339Packed 2339 r2339Den 2336 16 21 := by decide +kernel
private theorem r2339G147 : Budget r2339Packed 2339 r2339Den 2352 16 6 := by decide +kernel
private theorem r2339G148 : Budget r2339Packed 2339 r2339Den 2368 16 5 := by decide +kernel
private theorem r2339G149 : Budget r2339Packed 2339 r2339Den 2384 16 4 := by decide +kernel
private theorem r2339G150 : Budget r2339Packed 2339 r2339Den 2400 16 3 := by decide +kernel
private theorem r2339G151 : Budget r2339Packed 2339 r2339Den 2416 16 3 := by decide +kernel
private theorem r2339G152 : Budget r2339Packed 2339 r2339Den 2432 16 4 := by decide +kernel
private theorem r2339G153 : Budget r2339Packed 2339 r2339Den 2448 16 2 := by decide +kernel
private theorem r2339G154 : Budget r2339Packed 2339 r2339Den 2464 16 2 := by decide +kernel
private theorem r2339G155 : Budget r2339Packed 2339 r2339Den 2480 16 2 := by decide +kernel
private theorem r2339G156 : Budget r2339Packed 2339 r2339Den 2496 16 4 := by decide +kernel
private theorem r2339G157 : Budget r2339Packed 2339 r2339Den 2512 16 3 := by decide +kernel
private theorem r2339G158 : Budget r2339Packed 2339 r2339Den 2528 16 4 := by decide +kernel
private theorem r2339G159 : Budget r2339Packed 2339 r2339Den 2544 16 5 := by decide +kernel
private theorem r2339G160 : Budget r2339Packed 2339 r2339Den 2560 16 7 := by decide +kernel
private theorem r2339G161 : Budget r2339Packed 2339 r2339Den 2576 16 7 := by decide +kernel
private theorem r2339G162 : Budget r2339Packed 2339 r2339Den 2592 16 7 := by decide +kernel
private theorem r2339G163 : Budget r2339Packed 2339 r2339Den 2608 16 10 := by decide +kernel
private theorem r2339G164 : Budget r2339Packed 2339 r2339Den 2624 16 7 := by decide +kernel
private theorem r2339G165 : Budget r2339Packed 2339 r2339Den 2640 16 11 := by decide +kernel
private theorem r2339G166 : Budget r2339Packed 2339 r2339Den 2656 16 30 := by decide +kernel
private theorem r2339G167 : Budget r2339Packed 2339 r2339Den 2672 16 14 := by decide +kernel
private theorem r2339G168 : Budget r2339Packed 2339 r2339Den 2688 16 1 := by decide +kernel
private theorem r2339G169 : Budget r2339Packed 2339 r2339Den 2704 4 0 := by decide +kernel
private theorem r2339S2304N32 : Budget r2339Packed 2339 r2339Den 2304 32 36 := @join r2339Packed 2339 r2339Den 2304 16 16 6 30 r2339G144 r2339G145
private theorem r2339S2336N32 : Budget r2339Packed 2339 r2339Den 2336 32 27 := @join r2339Packed 2339 r2339Den 2336 16 16 21 6 r2339G146 r2339G147
private theorem r2339S2368N32 : Budget r2339Packed 2339 r2339Den 2368 32 9 := @join r2339Packed 2339 r2339Den 2368 16 16 5 4 r2339G148 r2339G149
private theorem r2339S2400N32 : Budget r2339Packed 2339 r2339Den 2400 32 6 := @join r2339Packed 2339 r2339Den 2400 16 16 3 3 r2339G150 r2339G151
private theorem r2339S2432N32 : Budget r2339Packed 2339 r2339Den 2432 32 6 := @join r2339Packed 2339 r2339Den 2432 16 16 4 2 r2339G152 r2339G153
private theorem r2339S2464N32 : Budget r2339Packed 2339 r2339Den 2464 32 4 := @join r2339Packed 2339 r2339Den 2464 16 16 2 2 r2339G154 r2339G155
private theorem r2339S2496N32 : Budget r2339Packed 2339 r2339Den 2496 32 7 := @join r2339Packed 2339 r2339Den 2496 16 16 4 3 r2339G156 r2339G157
private theorem r2339S2528N32 : Budget r2339Packed 2339 r2339Den 2528 32 9 := @join r2339Packed 2339 r2339Den 2528 16 16 4 5 r2339G158 r2339G159
private theorem r2339S2560N32 : Budget r2339Packed 2339 r2339Den 2560 32 14 := @join r2339Packed 2339 r2339Den 2560 16 16 7 7 r2339G160 r2339G161
private theorem r2339S2592N32 : Budget r2339Packed 2339 r2339Den 2592 32 17 := @join r2339Packed 2339 r2339Den 2592 16 16 7 10 r2339G162 r2339G163
private theorem r2339S2624N32 : Budget r2339Packed 2339 r2339Den 2624 32 18 := @join r2339Packed 2339 r2339Den 2624 16 16 7 11 r2339G164 r2339G165
private theorem r2339S2656N32 : Budget r2339Packed 2339 r2339Den 2656 32 44 := @join r2339Packed 2339 r2339Den 2656 16 16 30 14 r2339G166 r2339G167
private theorem r2339S2688N20 : Budget r2339Packed 2339 r2339Den 2688 20 1 := @join r2339Packed 2339 r2339Den 2688 16 4 1 0 r2339G168 r2339G169
private theorem r2339S2304N64 : Budget r2339Packed 2339 r2339Den 2304 64 63 := @join r2339Packed 2339 r2339Den 2304 32 32 36 27 r2339S2304N32 r2339S2336N32
private theorem r2339S2368N64 : Budget r2339Packed 2339 r2339Den 2368 64 15 := @join r2339Packed 2339 r2339Den 2368 32 32 9 6 r2339S2368N32 r2339S2400N32
private theorem r2339S2432N64 : Budget r2339Packed 2339 r2339Den 2432 64 10 := @join r2339Packed 2339 r2339Den 2432 32 32 6 4 r2339S2432N32 r2339S2464N32
private theorem r2339S2496N64 : Budget r2339Packed 2339 r2339Den 2496 64 16 := @join r2339Packed 2339 r2339Den 2496 32 32 7 9 r2339S2496N32 r2339S2528N32
private theorem r2339S2560N64 : Budget r2339Packed 2339 r2339Den 2560 64 31 := @join r2339Packed 2339 r2339Den 2560 32 32 14 17 r2339S2560N32 r2339S2592N32
private theorem r2339S2624N64 : Budget r2339Packed 2339 r2339Den 2624 64 62 := @join r2339Packed 2339 r2339Den 2624 32 32 18 44 r2339S2624N32 r2339S2656N32
private theorem r2339S2304N128 : Budget r2339Packed 2339 r2339Den 2304 128 78 := @join r2339Packed 2339 r2339Den 2304 64 64 63 15 r2339S2304N64 r2339S2368N64
private theorem r2339S2432N128 : Budget r2339Packed 2339 r2339Den 2432 128 26 := @join r2339Packed 2339 r2339Den 2432 64 64 10 16 r2339S2432N64 r2339S2496N64
private theorem r2339S2560N128 : Budget r2339Packed 2339 r2339Den 2560 128 93 := @join r2339Packed 2339 r2339Den 2560 64 64 31 62 r2339S2560N64 r2339S2624N64
private theorem r2339S2304N256 : Budget r2339Packed 2339 r2339Den 2304 256 104 := @join r2339Packed 2339 r2339Den 2304 128 128 78 26 r2339S2304N128 r2339S2432N128
private theorem r2339S2560N148 : Budget r2339Packed 2339 r2339Den 2560 148 94 := @join r2339Packed 2339 r2339Den 2560 128 20 93 1 r2339S2560N128 r2339S2688N20
private theorem r2339S2304N404 : Budget r2339Packed 2339 r2339Den 2304 404 198 := @join r2339Packed 2339 r2339Den 2304 256 148 104 94 r2339S2304N256 r2339S2560N148
theorem r2339Part3 : Budget r2339Packed 2339 r2339Den 2304 404 198 := r2339S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
