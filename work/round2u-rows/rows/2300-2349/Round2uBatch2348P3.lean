import Round2uBatch2348Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2348G144 : Budget r2348Packed 2348 r2348Den 2304 16 1 := by decide +kernel
private theorem r2348G145 : Budget r2348Packed 2348 r2348Den 2320 16 1 := by decide +kernel
private theorem r2348G146 : Budget r2348Packed 2348 r2348Den 2336 16 7 := by decide +kernel
private theorem r2348G147 : Budget r2348Packed 2348 r2348Den 2352 16 10 := by decide +kernel
private theorem r2348G148 : Budget r2348Packed 2348 r2348Den 2368 16 7 := by decide +kernel
private theorem r2348G149 : Budget r2348Packed 2348 r2348Den 2384 16 5 := by decide +kernel
private theorem r2348G150 : Budget r2348Packed 2348 r2348Den 2400 16 4 := by decide +kernel
private theorem r2348G151 : Budget r2348Packed 2348 r2348Den 2416 16 3 := by decide +kernel
private theorem r2348G152 : Budget r2348Packed 2348 r2348Den 2432 16 5 := by decide +kernel
private theorem r2348G153 : Budget r2348Packed 2348 r2348Den 2448 16 3 := by decide +kernel
private theorem r2348G154 : Budget r2348Packed 2348 r2348Den 2464 16 1 := by decide +kernel
private theorem r2348G155 : Budget r2348Packed 2348 r2348Den 2480 16 2 := by decide +kernel
private theorem r2348G156 : Budget r2348Packed 2348 r2348Den 2496 16 3 := by decide +kernel
private theorem r2348G157 : Budget r2348Packed 2348 r2348Den 2512 16 4 := by decide +kernel
private theorem r2348G158 : Budget r2348Packed 2348 r2348Den 2528 16 3 := by decide +kernel
private theorem r2348G159 : Budget r2348Packed 2348 r2348Den 2544 16 6 := by decide +kernel
private theorem r2348G160 : Budget r2348Packed 2348 r2348Den 2560 16 5 := by decide +kernel
private theorem r2348G161 : Budget r2348Packed 2348 r2348Den 2576 16 5 := by decide +kernel
private theorem r2348G162 : Budget r2348Packed 2348 r2348Den 2592 16 13 := by decide +kernel
private theorem r2348G163 : Budget r2348Packed 2348 r2348Den 2608 16 13 := by decide +kernel
private theorem r2348G164 : Budget r2348Packed 2348 r2348Den 2624 16 11 := by decide +kernel
private theorem r2348G165 : Budget r2348Packed 2348 r2348Den 2640 16 19 := by decide +kernel
private theorem r2348G166 : Budget r2348Packed 2348 r2348Den 2656 16 19 := by decide +kernel
private theorem r2348G167 : Budget r2348Packed 2348 r2348Den 2672 16 24 := by decide +kernel
private theorem r2348G168 : Budget r2348Packed 2348 r2348Den 2688 16 1 := by decide +kernel
private theorem r2348G169 : Budget r2348Packed 2348 r2348Den 2704 4 0 := by decide +kernel
private theorem r2348S2304N32 : Budget r2348Packed 2348 r2348Den 2304 32 2 := @join r2348Packed 2348 r2348Den 2304 16 16 1 1 r2348G144 r2348G145
private theorem r2348S2336N32 : Budget r2348Packed 2348 r2348Den 2336 32 17 := @join r2348Packed 2348 r2348Den 2336 16 16 7 10 r2348G146 r2348G147
private theorem r2348S2368N32 : Budget r2348Packed 2348 r2348Den 2368 32 12 := @join r2348Packed 2348 r2348Den 2368 16 16 7 5 r2348G148 r2348G149
private theorem r2348S2400N32 : Budget r2348Packed 2348 r2348Den 2400 32 7 := @join r2348Packed 2348 r2348Den 2400 16 16 4 3 r2348G150 r2348G151
private theorem r2348S2432N32 : Budget r2348Packed 2348 r2348Den 2432 32 8 := @join r2348Packed 2348 r2348Den 2432 16 16 5 3 r2348G152 r2348G153
private theorem r2348S2464N32 : Budget r2348Packed 2348 r2348Den 2464 32 3 := @join r2348Packed 2348 r2348Den 2464 16 16 1 2 r2348G154 r2348G155
private theorem r2348S2496N32 : Budget r2348Packed 2348 r2348Den 2496 32 7 := @join r2348Packed 2348 r2348Den 2496 16 16 3 4 r2348G156 r2348G157
private theorem r2348S2528N32 : Budget r2348Packed 2348 r2348Den 2528 32 9 := @join r2348Packed 2348 r2348Den 2528 16 16 3 6 r2348G158 r2348G159
private theorem r2348S2560N32 : Budget r2348Packed 2348 r2348Den 2560 32 10 := @join r2348Packed 2348 r2348Den 2560 16 16 5 5 r2348G160 r2348G161
private theorem r2348S2592N32 : Budget r2348Packed 2348 r2348Den 2592 32 26 := @join r2348Packed 2348 r2348Den 2592 16 16 13 13 r2348G162 r2348G163
private theorem r2348S2624N32 : Budget r2348Packed 2348 r2348Den 2624 32 30 := @join r2348Packed 2348 r2348Den 2624 16 16 11 19 r2348G164 r2348G165
private theorem r2348S2656N32 : Budget r2348Packed 2348 r2348Den 2656 32 43 := @join r2348Packed 2348 r2348Den 2656 16 16 19 24 r2348G166 r2348G167
private theorem r2348S2688N20 : Budget r2348Packed 2348 r2348Den 2688 20 1 := @join r2348Packed 2348 r2348Den 2688 16 4 1 0 r2348G168 r2348G169
private theorem r2348S2304N64 : Budget r2348Packed 2348 r2348Den 2304 64 19 := @join r2348Packed 2348 r2348Den 2304 32 32 2 17 r2348S2304N32 r2348S2336N32
private theorem r2348S2368N64 : Budget r2348Packed 2348 r2348Den 2368 64 19 := @join r2348Packed 2348 r2348Den 2368 32 32 12 7 r2348S2368N32 r2348S2400N32
private theorem r2348S2432N64 : Budget r2348Packed 2348 r2348Den 2432 64 11 := @join r2348Packed 2348 r2348Den 2432 32 32 8 3 r2348S2432N32 r2348S2464N32
private theorem r2348S2496N64 : Budget r2348Packed 2348 r2348Den 2496 64 16 := @join r2348Packed 2348 r2348Den 2496 32 32 7 9 r2348S2496N32 r2348S2528N32
private theorem r2348S2560N64 : Budget r2348Packed 2348 r2348Den 2560 64 36 := @join r2348Packed 2348 r2348Den 2560 32 32 10 26 r2348S2560N32 r2348S2592N32
private theorem r2348S2624N64 : Budget r2348Packed 2348 r2348Den 2624 64 73 := @join r2348Packed 2348 r2348Den 2624 32 32 30 43 r2348S2624N32 r2348S2656N32
private theorem r2348S2304N128 : Budget r2348Packed 2348 r2348Den 2304 128 38 := @join r2348Packed 2348 r2348Den 2304 64 64 19 19 r2348S2304N64 r2348S2368N64
private theorem r2348S2432N128 : Budget r2348Packed 2348 r2348Den 2432 128 27 := @join r2348Packed 2348 r2348Den 2432 64 64 11 16 r2348S2432N64 r2348S2496N64
private theorem r2348S2560N128 : Budget r2348Packed 2348 r2348Den 2560 128 109 := @join r2348Packed 2348 r2348Den 2560 64 64 36 73 r2348S2560N64 r2348S2624N64
private theorem r2348S2304N256 : Budget r2348Packed 2348 r2348Den 2304 256 65 := @join r2348Packed 2348 r2348Den 2304 128 128 38 27 r2348S2304N128 r2348S2432N128
private theorem r2348S2560N148 : Budget r2348Packed 2348 r2348Den 2560 148 110 := @join r2348Packed 2348 r2348Den 2560 128 20 109 1 r2348S2560N128 r2348S2688N20
private theorem r2348S2304N404 : Budget r2348Packed 2348 r2348Den 2304 404 175 := @join r2348Packed 2348 r2348Den 2304 256 148 65 110 r2348S2304N256 r2348S2560N148
theorem r2348Part3 : Budget r2348Packed 2348 r2348Den 2304 404 175 := r2348S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
