import Round2uBatch2302Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2302G144 : Budget r2302Packed 2302 r2302Den 2304 16 24 := by decide +kernel
private theorem r2302G145 : Budget r2302Packed 2302 r2302Den 2320 16 33 := by decide +kernel
private theorem r2302G146 : Budget r2302Packed 2302 r2302Den 2336 16 14 := by decide +kernel
private theorem r2302G147 : Budget r2302Packed 2302 r2302Den 2352 16 11 := by decide +kernel
private theorem r2302G148 : Budget r2302Packed 2302 r2302Den 2368 16 8 := by decide +kernel
private theorem r2302G149 : Budget r2302Packed 2302 r2302Den 2384 16 6 := by decide +kernel
private theorem r2302G150 : Budget r2302Packed 2302 r2302Den 2400 16 5 := by decide +kernel
private theorem r2302G151 : Budget r2302Packed 2302 r2302Den 2416 16 4 := by decide +kernel
private theorem r2302G152 : Budget r2302Packed 2302 r2302Den 2432 16 3 := by decide +kernel
private theorem r2302G153 : Budget r2302Packed 2302 r2302Den 2448 16 3 := by decide +kernel
private theorem r2302G154 : Budget r2302Packed 2302 r2302Den 2464 16 3 := by decide +kernel
private theorem r2302G155 : Budget r2302Packed 2302 r2302Den 2480 16 3 := by decide +kernel
private theorem r2302G156 : Budget r2302Packed 2302 r2302Den 2496 16 3 := by decide +kernel
private theorem r2302G157 : Budget r2302Packed 2302 r2302Den 2512 16 4 := by decide +kernel
private theorem r2302G158 : Budget r2302Packed 2302 r2302Den 2528 16 5 := by decide +kernel
private theorem r2302G159 : Budget r2302Packed 2302 r2302Den 2544 16 5 := by decide +kernel
private theorem r2302G160 : Budget r2302Packed 2302 r2302Den 2560 16 5 := by decide +kernel
private theorem r2302G161 : Budget r2302Packed 2302 r2302Den 2576 16 6 := by decide +kernel
private theorem r2302G162 : Budget r2302Packed 2302 r2302Den 2592 16 7 := by decide +kernel
private theorem r2302G163 : Budget r2302Packed 2302 r2302Den 2608 16 19 := by decide +kernel
private theorem r2302G164 : Budget r2302Packed 2302 r2302Den 2624 16 19 := by decide +kernel
private theorem r2302G165 : Budget r2302Packed 2302 r2302Den 2640 16 17 := by decide +kernel
private theorem r2302G166 : Budget r2302Packed 2302 r2302Den 2656 16 34 := by decide +kernel
private theorem r2302G167 : Budget r2302Packed 2302 r2302Den 2672 16 16 := by decide +kernel
private theorem r2302G168 : Budget r2302Packed 2302 r2302Den 2688 16 1 := by decide +kernel
private theorem r2302G169 : Budget r2302Packed 2302 r2302Den 2704 4 0 := by decide +kernel
private theorem r2302S2304N32 : Budget r2302Packed 2302 r2302Den 2304 32 57 := @join r2302Packed 2302 r2302Den 2304 16 16 24 33 r2302G144 r2302G145
private theorem r2302S2336N32 : Budget r2302Packed 2302 r2302Den 2336 32 25 := @join r2302Packed 2302 r2302Den 2336 16 16 14 11 r2302G146 r2302G147
private theorem r2302S2368N32 : Budget r2302Packed 2302 r2302Den 2368 32 14 := @join r2302Packed 2302 r2302Den 2368 16 16 8 6 r2302G148 r2302G149
private theorem r2302S2400N32 : Budget r2302Packed 2302 r2302Den 2400 32 9 := @join r2302Packed 2302 r2302Den 2400 16 16 5 4 r2302G150 r2302G151
private theorem r2302S2432N32 : Budget r2302Packed 2302 r2302Den 2432 32 6 := @join r2302Packed 2302 r2302Den 2432 16 16 3 3 r2302G152 r2302G153
private theorem r2302S2464N32 : Budget r2302Packed 2302 r2302Den 2464 32 6 := @join r2302Packed 2302 r2302Den 2464 16 16 3 3 r2302G154 r2302G155
private theorem r2302S2496N32 : Budget r2302Packed 2302 r2302Den 2496 32 7 := @join r2302Packed 2302 r2302Den 2496 16 16 3 4 r2302G156 r2302G157
private theorem r2302S2528N32 : Budget r2302Packed 2302 r2302Den 2528 32 10 := @join r2302Packed 2302 r2302Den 2528 16 16 5 5 r2302G158 r2302G159
private theorem r2302S2560N32 : Budget r2302Packed 2302 r2302Den 2560 32 11 := @join r2302Packed 2302 r2302Den 2560 16 16 5 6 r2302G160 r2302G161
private theorem r2302S2592N32 : Budget r2302Packed 2302 r2302Den 2592 32 26 := @join r2302Packed 2302 r2302Den 2592 16 16 7 19 r2302G162 r2302G163
private theorem r2302S2624N32 : Budget r2302Packed 2302 r2302Den 2624 32 36 := @join r2302Packed 2302 r2302Den 2624 16 16 19 17 r2302G164 r2302G165
private theorem r2302S2656N32 : Budget r2302Packed 2302 r2302Den 2656 32 50 := @join r2302Packed 2302 r2302Den 2656 16 16 34 16 r2302G166 r2302G167
private theorem r2302S2688N20 : Budget r2302Packed 2302 r2302Den 2688 20 1 := @join r2302Packed 2302 r2302Den 2688 16 4 1 0 r2302G168 r2302G169
private theorem r2302S2304N64 : Budget r2302Packed 2302 r2302Den 2304 64 82 := @join r2302Packed 2302 r2302Den 2304 32 32 57 25 r2302S2304N32 r2302S2336N32
private theorem r2302S2368N64 : Budget r2302Packed 2302 r2302Den 2368 64 23 := @join r2302Packed 2302 r2302Den 2368 32 32 14 9 r2302S2368N32 r2302S2400N32
private theorem r2302S2432N64 : Budget r2302Packed 2302 r2302Den 2432 64 12 := @join r2302Packed 2302 r2302Den 2432 32 32 6 6 r2302S2432N32 r2302S2464N32
private theorem r2302S2496N64 : Budget r2302Packed 2302 r2302Den 2496 64 17 := @join r2302Packed 2302 r2302Den 2496 32 32 7 10 r2302S2496N32 r2302S2528N32
private theorem r2302S2560N64 : Budget r2302Packed 2302 r2302Den 2560 64 37 := @join r2302Packed 2302 r2302Den 2560 32 32 11 26 r2302S2560N32 r2302S2592N32
private theorem r2302S2624N64 : Budget r2302Packed 2302 r2302Den 2624 64 86 := @join r2302Packed 2302 r2302Den 2624 32 32 36 50 r2302S2624N32 r2302S2656N32
private theorem r2302S2304N128 : Budget r2302Packed 2302 r2302Den 2304 128 105 := @join r2302Packed 2302 r2302Den 2304 64 64 82 23 r2302S2304N64 r2302S2368N64
private theorem r2302S2432N128 : Budget r2302Packed 2302 r2302Den 2432 128 29 := @join r2302Packed 2302 r2302Den 2432 64 64 12 17 r2302S2432N64 r2302S2496N64
private theorem r2302S2560N128 : Budget r2302Packed 2302 r2302Den 2560 128 123 := @join r2302Packed 2302 r2302Den 2560 64 64 37 86 r2302S2560N64 r2302S2624N64
private theorem r2302S2304N256 : Budget r2302Packed 2302 r2302Den 2304 256 134 := @join r2302Packed 2302 r2302Den 2304 128 128 105 29 r2302S2304N128 r2302S2432N128
private theorem r2302S2560N148 : Budget r2302Packed 2302 r2302Den 2560 148 124 := @join r2302Packed 2302 r2302Den 2560 128 20 123 1 r2302S2560N128 r2302S2688N20
private theorem r2302S2304N404 : Budget r2302Packed 2302 r2302Den 2304 404 258 := @join r2302Packed 2302 r2302Den 2304 256 148 134 124 r2302S2304N256 r2302S2560N148
theorem r2302Part3 : Budget r2302Packed 2302 r2302Den 2304 404 258 := r2302S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
