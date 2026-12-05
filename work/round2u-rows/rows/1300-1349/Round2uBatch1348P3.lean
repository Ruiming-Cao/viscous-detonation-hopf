import Round2uBatch1348Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1348G144 : Budget r1348Packed 1348 r1348Den 2304 16 1 := by decide +kernel
private theorem r1348G145 : Budget r1348Packed 1348 r1348Den 2320 16 1 := by decide +kernel
private theorem r1348G146 : Budget r1348Packed 1348 r1348Den 2336 16 1 := by decide +kernel
private theorem r1348G147 : Budget r1348Packed 1348 r1348Den 2352 16 1 := by decide +kernel
private theorem r1348G148 : Budget r1348Packed 1348 r1348Den 2368 16 1 := by decide +kernel
private theorem r1348G149 : Budget r1348Packed 1348 r1348Den 2384 16 1 := by decide +kernel
private theorem r1348G150 : Budget r1348Packed 1348 r1348Den 2400 16 1 := by decide +kernel
private theorem r1348G151 : Budget r1348Packed 1348 r1348Den 2416 16 1 := by decide +kernel
private theorem r1348G152 : Budget r1348Packed 1348 r1348Den 2432 16 1 := by decide +kernel
private theorem r1348G153 : Budget r1348Packed 1348 r1348Den 2448 16 1 := by decide +kernel
private theorem r1348G154 : Budget r1348Packed 1348 r1348Den 2464 16 1 := by decide +kernel
private theorem r1348G155 : Budget r1348Packed 1348 r1348Den 2480 16 1 := by decide +kernel
private theorem r1348G156 : Budget r1348Packed 1348 r1348Den 2496 16 1 := by decide +kernel
private theorem r1348G157 : Budget r1348Packed 1348 r1348Den 2512 16 1 := by decide +kernel
private theorem r1348G158 : Budget r1348Packed 1348 r1348Den 2528 16 1 := by decide +kernel
private theorem r1348G159 : Budget r1348Packed 1348 r1348Den 2544 16 1 := by decide +kernel
private theorem r1348G160 : Budget r1348Packed 1348 r1348Den 2560 16 1 := by decide +kernel
private theorem r1348G161 : Budget r1348Packed 1348 r1348Den 2576 16 1 := by decide +kernel
private theorem r1348G162 : Budget r1348Packed 1348 r1348Den 2592 16 1 := by decide +kernel
private theorem r1348G163 : Budget r1348Packed 1348 r1348Den 2608 16 1 := by decide +kernel
private theorem r1348G164 : Budget r1348Packed 1348 r1348Den 2624 16 1 := by decide +kernel
private theorem r1348G165 : Budget r1348Packed 1348 r1348Den 2640 16 1 := by decide +kernel
private theorem r1348G166 : Budget r1348Packed 1348 r1348Den 2656 16 1 := by decide +kernel
private theorem r1348G167 : Budget r1348Packed 1348 r1348Den 2672 16 1 := by decide +kernel
private theorem r1348G168 : Budget r1348Packed 1348 r1348Den 2688 16 1 := by decide +kernel
private theorem r1348G169 : Budget r1348Packed 1348 r1348Den 2704 4 0 := by decide +kernel
private theorem r1348S2304N32 : Budget r1348Packed 1348 r1348Den 2304 32 2 := @join r1348Packed 1348 r1348Den 2304 16 16 1 1 r1348G144 r1348G145
private theorem r1348S2336N32 : Budget r1348Packed 1348 r1348Den 2336 32 2 := @join r1348Packed 1348 r1348Den 2336 16 16 1 1 r1348G146 r1348G147
private theorem r1348S2368N32 : Budget r1348Packed 1348 r1348Den 2368 32 2 := @join r1348Packed 1348 r1348Den 2368 16 16 1 1 r1348G148 r1348G149
private theorem r1348S2400N32 : Budget r1348Packed 1348 r1348Den 2400 32 2 := @join r1348Packed 1348 r1348Den 2400 16 16 1 1 r1348G150 r1348G151
private theorem r1348S2432N32 : Budget r1348Packed 1348 r1348Den 2432 32 2 := @join r1348Packed 1348 r1348Den 2432 16 16 1 1 r1348G152 r1348G153
private theorem r1348S2464N32 : Budget r1348Packed 1348 r1348Den 2464 32 2 := @join r1348Packed 1348 r1348Den 2464 16 16 1 1 r1348G154 r1348G155
private theorem r1348S2496N32 : Budget r1348Packed 1348 r1348Den 2496 32 2 := @join r1348Packed 1348 r1348Den 2496 16 16 1 1 r1348G156 r1348G157
private theorem r1348S2528N32 : Budget r1348Packed 1348 r1348Den 2528 32 2 := @join r1348Packed 1348 r1348Den 2528 16 16 1 1 r1348G158 r1348G159
private theorem r1348S2560N32 : Budget r1348Packed 1348 r1348Den 2560 32 2 := @join r1348Packed 1348 r1348Den 2560 16 16 1 1 r1348G160 r1348G161
private theorem r1348S2592N32 : Budget r1348Packed 1348 r1348Den 2592 32 2 := @join r1348Packed 1348 r1348Den 2592 16 16 1 1 r1348G162 r1348G163
private theorem r1348S2624N32 : Budget r1348Packed 1348 r1348Den 2624 32 2 := @join r1348Packed 1348 r1348Den 2624 16 16 1 1 r1348G164 r1348G165
private theorem r1348S2656N32 : Budget r1348Packed 1348 r1348Den 2656 32 2 := @join r1348Packed 1348 r1348Den 2656 16 16 1 1 r1348G166 r1348G167
private theorem r1348S2688N20 : Budget r1348Packed 1348 r1348Den 2688 20 1 := @join r1348Packed 1348 r1348Den 2688 16 4 1 0 r1348G168 r1348G169
private theorem r1348S2304N64 : Budget r1348Packed 1348 r1348Den 2304 64 4 := @join r1348Packed 1348 r1348Den 2304 32 32 2 2 r1348S2304N32 r1348S2336N32
private theorem r1348S2368N64 : Budget r1348Packed 1348 r1348Den 2368 64 4 := @join r1348Packed 1348 r1348Den 2368 32 32 2 2 r1348S2368N32 r1348S2400N32
private theorem r1348S2432N64 : Budget r1348Packed 1348 r1348Den 2432 64 4 := @join r1348Packed 1348 r1348Den 2432 32 32 2 2 r1348S2432N32 r1348S2464N32
private theorem r1348S2496N64 : Budget r1348Packed 1348 r1348Den 2496 64 4 := @join r1348Packed 1348 r1348Den 2496 32 32 2 2 r1348S2496N32 r1348S2528N32
private theorem r1348S2560N64 : Budget r1348Packed 1348 r1348Den 2560 64 4 := @join r1348Packed 1348 r1348Den 2560 32 32 2 2 r1348S2560N32 r1348S2592N32
private theorem r1348S2624N64 : Budget r1348Packed 1348 r1348Den 2624 64 4 := @join r1348Packed 1348 r1348Den 2624 32 32 2 2 r1348S2624N32 r1348S2656N32
private theorem r1348S2304N128 : Budget r1348Packed 1348 r1348Den 2304 128 8 := @join r1348Packed 1348 r1348Den 2304 64 64 4 4 r1348S2304N64 r1348S2368N64
private theorem r1348S2432N128 : Budget r1348Packed 1348 r1348Den 2432 128 8 := @join r1348Packed 1348 r1348Den 2432 64 64 4 4 r1348S2432N64 r1348S2496N64
private theorem r1348S2560N128 : Budget r1348Packed 1348 r1348Den 2560 128 8 := @join r1348Packed 1348 r1348Den 2560 64 64 4 4 r1348S2560N64 r1348S2624N64
private theorem r1348S2304N256 : Budget r1348Packed 1348 r1348Den 2304 256 16 := @join r1348Packed 1348 r1348Den 2304 128 128 8 8 r1348S2304N128 r1348S2432N128
private theorem r1348S2560N148 : Budget r1348Packed 1348 r1348Den 2560 148 9 := @join r1348Packed 1348 r1348Den 2560 128 20 8 1 r1348S2560N128 r1348S2688N20
private theorem r1348S2304N404 : Budget r1348Packed 1348 r1348Den 2304 404 25 := @join r1348Packed 1348 r1348Den 2304 256 148 16 9 r1348S2304N256 r1348S2560N148
theorem r1348Part3 : Budget r1348Packed 1348 r1348Den 2304 404 25 := r1348S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
