import Round2uBatch2655Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2655G144 : Budget r2655Packed 2655 r2655Den 2304 16 1 := by decide +kernel
private theorem r2655G145 : Budget r2655Packed 2655 r2655Den 2320 16 1 := by decide +kernel
private theorem r2655G146 : Budget r2655Packed 2655 r2655Den 2336 16 1 := by decide +kernel
private theorem r2655G147 : Budget r2655Packed 2655 r2655Den 2352 16 1 := by decide +kernel
private theorem r2655G148 : Budget r2655Packed 2655 r2655Den 2368 16 1 := by decide +kernel
private theorem r2655G149 : Budget r2655Packed 2655 r2655Den 2384 16 18 := by decide +kernel
private theorem r2655G150 : Budget r2655Packed 2655 r2655Den 2400 16 19 := by decide +kernel
private theorem r2655G151 : Budget r2655Packed 2655 r2655Den 2416 16 13 := by decide +kernel
private theorem r2655G152 : Budget r2655Packed 2655 r2655Den 2432 16 11 := by decide +kernel
private theorem r2655G153 : Budget r2655Packed 2655 r2655Den 2448 16 17 := by decide +kernel
private theorem r2655G154 : Budget r2655Packed 2655 r2655Den 2464 16 14 := by decide +kernel
private theorem r2655G155 : Budget r2655Packed 2655 r2655Den 2480 16 8 := by decide +kernel
private theorem r2655G156 : Budget r2655Packed 2655 r2655Den 2496 16 8 := by decide +kernel
private theorem r2655G157 : Budget r2655Packed 2655 r2655Den 2512 16 9 := by decide +kernel
private theorem r2655G158 : Budget r2655Packed 2655 r2655Den 2528 16 9 := by decide +kernel
private theorem r2655G159 : Budget r2655Packed 2655 r2655Den 2544 16 18 := by decide +kernel
private theorem r2655G160 : Budget r2655Packed 2655 r2655Den 2560 16 33 := by decide +kernel
private theorem r2655G161 : Budget r2655Packed 2655 r2655Den 2576 16 36 := by decide +kernel
private theorem r2655G162 : Budget r2655Packed 2655 r2655Den 2592 16 124 := by decide +kernel
private theorem r2655G163 : Budget r2655Packed 2655 r2655Den 2608 16 92 := by decide +kernel
private theorem r2655G164 : Budget r2655Packed 2655 r2655Den 2624 16 146 := by decide +kernel
private theorem r2655G165 : Budget r2655Packed 2655 r2655Den 2640 16 206 := by decide +kernel
private theorem r2655G166 : Budget r2655Packed 2655 r2655Den 2656 16 111 := by decide +kernel
private theorem r2655G167 : Budget r2655Packed 2655 r2655Den 2672 16 64 := by decide +kernel
private theorem r2655G168 : Budget r2655Packed 2655 r2655Den 2688 16 3 := by decide +kernel
private theorem r2655G169 : Budget r2655Packed 2655 r2655Den 2704 4 0 := by decide +kernel
private theorem r2655S2304N32 : Budget r2655Packed 2655 r2655Den 2304 32 2 := @join r2655Packed 2655 r2655Den 2304 16 16 1 1 r2655G144 r2655G145
private theorem r2655S2336N32 : Budget r2655Packed 2655 r2655Den 2336 32 2 := @join r2655Packed 2655 r2655Den 2336 16 16 1 1 r2655G146 r2655G147
private theorem r2655S2368N32 : Budget r2655Packed 2655 r2655Den 2368 32 19 := @join r2655Packed 2655 r2655Den 2368 16 16 1 18 r2655G148 r2655G149
private theorem r2655S2400N32 : Budget r2655Packed 2655 r2655Den 2400 32 32 := @join r2655Packed 2655 r2655Den 2400 16 16 19 13 r2655G150 r2655G151
private theorem r2655S2432N32 : Budget r2655Packed 2655 r2655Den 2432 32 28 := @join r2655Packed 2655 r2655Den 2432 16 16 11 17 r2655G152 r2655G153
private theorem r2655S2464N32 : Budget r2655Packed 2655 r2655Den 2464 32 22 := @join r2655Packed 2655 r2655Den 2464 16 16 14 8 r2655G154 r2655G155
private theorem r2655S2496N32 : Budget r2655Packed 2655 r2655Den 2496 32 17 := @join r2655Packed 2655 r2655Den 2496 16 16 8 9 r2655G156 r2655G157
private theorem r2655S2528N32 : Budget r2655Packed 2655 r2655Den 2528 32 27 := @join r2655Packed 2655 r2655Den 2528 16 16 9 18 r2655G158 r2655G159
private theorem r2655S2560N32 : Budget r2655Packed 2655 r2655Den 2560 32 69 := @join r2655Packed 2655 r2655Den 2560 16 16 33 36 r2655G160 r2655G161
private theorem r2655S2592N32 : Budget r2655Packed 2655 r2655Den 2592 32 216 := @join r2655Packed 2655 r2655Den 2592 16 16 124 92 r2655G162 r2655G163
private theorem r2655S2624N32 : Budget r2655Packed 2655 r2655Den 2624 32 352 := @join r2655Packed 2655 r2655Den 2624 16 16 146 206 r2655G164 r2655G165
private theorem r2655S2656N32 : Budget r2655Packed 2655 r2655Den 2656 32 175 := @join r2655Packed 2655 r2655Den 2656 16 16 111 64 r2655G166 r2655G167
private theorem r2655S2688N20 : Budget r2655Packed 2655 r2655Den 2688 20 3 := @join r2655Packed 2655 r2655Den 2688 16 4 3 0 r2655G168 r2655G169
private theorem r2655S2304N64 : Budget r2655Packed 2655 r2655Den 2304 64 4 := @join r2655Packed 2655 r2655Den 2304 32 32 2 2 r2655S2304N32 r2655S2336N32
private theorem r2655S2368N64 : Budget r2655Packed 2655 r2655Den 2368 64 51 := @join r2655Packed 2655 r2655Den 2368 32 32 19 32 r2655S2368N32 r2655S2400N32
private theorem r2655S2432N64 : Budget r2655Packed 2655 r2655Den 2432 64 50 := @join r2655Packed 2655 r2655Den 2432 32 32 28 22 r2655S2432N32 r2655S2464N32
private theorem r2655S2496N64 : Budget r2655Packed 2655 r2655Den 2496 64 44 := @join r2655Packed 2655 r2655Den 2496 32 32 17 27 r2655S2496N32 r2655S2528N32
private theorem r2655S2560N64 : Budget r2655Packed 2655 r2655Den 2560 64 285 := @join r2655Packed 2655 r2655Den 2560 32 32 69 216 r2655S2560N32 r2655S2592N32
private theorem r2655S2624N64 : Budget r2655Packed 2655 r2655Den 2624 64 527 := @join r2655Packed 2655 r2655Den 2624 32 32 352 175 r2655S2624N32 r2655S2656N32
private theorem r2655S2304N128 : Budget r2655Packed 2655 r2655Den 2304 128 55 := @join r2655Packed 2655 r2655Den 2304 64 64 4 51 r2655S2304N64 r2655S2368N64
private theorem r2655S2432N128 : Budget r2655Packed 2655 r2655Den 2432 128 94 := @join r2655Packed 2655 r2655Den 2432 64 64 50 44 r2655S2432N64 r2655S2496N64
private theorem r2655S2560N128 : Budget r2655Packed 2655 r2655Den 2560 128 812 := @join r2655Packed 2655 r2655Den 2560 64 64 285 527 r2655S2560N64 r2655S2624N64
private theorem r2655S2304N256 : Budget r2655Packed 2655 r2655Den 2304 256 149 := @join r2655Packed 2655 r2655Den 2304 128 128 55 94 r2655S2304N128 r2655S2432N128
private theorem r2655S2560N148 : Budget r2655Packed 2655 r2655Den 2560 148 815 := @join r2655Packed 2655 r2655Den 2560 128 20 812 3 r2655S2560N128 r2655S2688N20
private theorem r2655S2304N404 : Budget r2655Packed 2655 r2655Den 2304 404 964 := @join r2655Packed 2655 r2655Den 2304 256 148 149 815 r2655S2304N256 r2655S2560N148
theorem r2655Part3 : Budget r2655Packed 2655 r2655Den 2304 404 964 := r2655S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
