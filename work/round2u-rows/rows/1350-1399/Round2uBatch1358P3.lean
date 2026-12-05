import Round2uBatch1358Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1358G144 : Budget r1358Packed 1358 r1358Den 2304 16 1 := by decide +kernel
private theorem r1358G145 : Budget r1358Packed 1358 r1358Den 2320 16 1 := by decide +kernel
private theorem r1358G146 : Budget r1358Packed 1358 r1358Den 2336 16 1 := by decide +kernel
private theorem r1358G147 : Budget r1358Packed 1358 r1358Den 2352 16 1 := by decide +kernel
private theorem r1358G148 : Budget r1358Packed 1358 r1358Den 2368 16 1 := by decide +kernel
private theorem r1358G149 : Budget r1358Packed 1358 r1358Den 2384 16 1 := by decide +kernel
private theorem r1358G150 : Budget r1358Packed 1358 r1358Den 2400 16 1 := by decide +kernel
private theorem r1358G151 : Budget r1358Packed 1358 r1358Den 2416 16 1 := by decide +kernel
private theorem r1358G152 : Budget r1358Packed 1358 r1358Den 2432 16 1 := by decide +kernel
private theorem r1358G153 : Budget r1358Packed 1358 r1358Den 2448 16 1 := by decide +kernel
private theorem r1358G154 : Budget r1358Packed 1358 r1358Den 2464 16 1 := by decide +kernel
private theorem r1358G155 : Budget r1358Packed 1358 r1358Den 2480 16 1 := by decide +kernel
private theorem r1358G156 : Budget r1358Packed 1358 r1358Den 2496 16 1 := by decide +kernel
private theorem r1358G157 : Budget r1358Packed 1358 r1358Den 2512 16 1 := by decide +kernel
private theorem r1358G158 : Budget r1358Packed 1358 r1358Den 2528 16 1 := by decide +kernel
private theorem r1358G159 : Budget r1358Packed 1358 r1358Den 2544 16 1 := by decide +kernel
private theorem r1358G160 : Budget r1358Packed 1358 r1358Den 2560 16 1 := by decide +kernel
private theorem r1358G161 : Budget r1358Packed 1358 r1358Den 2576 16 1 := by decide +kernel
private theorem r1358G162 : Budget r1358Packed 1358 r1358Den 2592 16 1 := by decide +kernel
private theorem r1358G163 : Budget r1358Packed 1358 r1358Den 2608 16 1 := by decide +kernel
private theorem r1358G164 : Budget r1358Packed 1358 r1358Den 2624 16 1 := by decide +kernel
private theorem r1358G165 : Budget r1358Packed 1358 r1358Den 2640 16 1 := by decide +kernel
private theorem r1358G166 : Budget r1358Packed 1358 r1358Den 2656 16 1 := by decide +kernel
private theorem r1358G167 : Budget r1358Packed 1358 r1358Den 2672 16 1 := by decide +kernel
private theorem r1358G168 : Budget r1358Packed 1358 r1358Den 2688 16 1 := by decide +kernel
private theorem r1358G169 : Budget r1358Packed 1358 r1358Den 2704 4 0 := by decide +kernel
private theorem r1358S2304N32 : Budget r1358Packed 1358 r1358Den 2304 32 2 := @join r1358Packed 1358 r1358Den 2304 16 16 1 1 r1358G144 r1358G145
private theorem r1358S2336N32 : Budget r1358Packed 1358 r1358Den 2336 32 2 := @join r1358Packed 1358 r1358Den 2336 16 16 1 1 r1358G146 r1358G147
private theorem r1358S2368N32 : Budget r1358Packed 1358 r1358Den 2368 32 2 := @join r1358Packed 1358 r1358Den 2368 16 16 1 1 r1358G148 r1358G149
private theorem r1358S2400N32 : Budget r1358Packed 1358 r1358Den 2400 32 2 := @join r1358Packed 1358 r1358Den 2400 16 16 1 1 r1358G150 r1358G151
private theorem r1358S2432N32 : Budget r1358Packed 1358 r1358Den 2432 32 2 := @join r1358Packed 1358 r1358Den 2432 16 16 1 1 r1358G152 r1358G153
private theorem r1358S2464N32 : Budget r1358Packed 1358 r1358Den 2464 32 2 := @join r1358Packed 1358 r1358Den 2464 16 16 1 1 r1358G154 r1358G155
private theorem r1358S2496N32 : Budget r1358Packed 1358 r1358Den 2496 32 2 := @join r1358Packed 1358 r1358Den 2496 16 16 1 1 r1358G156 r1358G157
private theorem r1358S2528N32 : Budget r1358Packed 1358 r1358Den 2528 32 2 := @join r1358Packed 1358 r1358Den 2528 16 16 1 1 r1358G158 r1358G159
private theorem r1358S2560N32 : Budget r1358Packed 1358 r1358Den 2560 32 2 := @join r1358Packed 1358 r1358Den 2560 16 16 1 1 r1358G160 r1358G161
private theorem r1358S2592N32 : Budget r1358Packed 1358 r1358Den 2592 32 2 := @join r1358Packed 1358 r1358Den 2592 16 16 1 1 r1358G162 r1358G163
private theorem r1358S2624N32 : Budget r1358Packed 1358 r1358Den 2624 32 2 := @join r1358Packed 1358 r1358Den 2624 16 16 1 1 r1358G164 r1358G165
private theorem r1358S2656N32 : Budget r1358Packed 1358 r1358Den 2656 32 2 := @join r1358Packed 1358 r1358Den 2656 16 16 1 1 r1358G166 r1358G167
private theorem r1358S2688N20 : Budget r1358Packed 1358 r1358Den 2688 20 1 := @join r1358Packed 1358 r1358Den 2688 16 4 1 0 r1358G168 r1358G169
private theorem r1358S2304N64 : Budget r1358Packed 1358 r1358Den 2304 64 4 := @join r1358Packed 1358 r1358Den 2304 32 32 2 2 r1358S2304N32 r1358S2336N32
private theorem r1358S2368N64 : Budget r1358Packed 1358 r1358Den 2368 64 4 := @join r1358Packed 1358 r1358Den 2368 32 32 2 2 r1358S2368N32 r1358S2400N32
private theorem r1358S2432N64 : Budget r1358Packed 1358 r1358Den 2432 64 4 := @join r1358Packed 1358 r1358Den 2432 32 32 2 2 r1358S2432N32 r1358S2464N32
private theorem r1358S2496N64 : Budget r1358Packed 1358 r1358Den 2496 64 4 := @join r1358Packed 1358 r1358Den 2496 32 32 2 2 r1358S2496N32 r1358S2528N32
private theorem r1358S2560N64 : Budget r1358Packed 1358 r1358Den 2560 64 4 := @join r1358Packed 1358 r1358Den 2560 32 32 2 2 r1358S2560N32 r1358S2592N32
private theorem r1358S2624N64 : Budget r1358Packed 1358 r1358Den 2624 64 4 := @join r1358Packed 1358 r1358Den 2624 32 32 2 2 r1358S2624N32 r1358S2656N32
private theorem r1358S2304N128 : Budget r1358Packed 1358 r1358Den 2304 128 8 := @join r1358Packed 1358 r1358Den 2304 64 64 4 4 r1358S2304N64 r1358S2368N64
private theorem r1358S2432N128 : Budget r1358Packed 1358 r1358Den 2432 128 8 := @join r1358Packed 1358 r1358Den 2432 64 64 4 4 r1358S2432N64 r1358S2496N64
private theorem r1358S2560N128 : Budget r1358Packed 1358 r1358Den 2560 128 8 := @join r1358Packed 1358 r1358Den 2560 64 64 4 4 r1358S2560N64 r1358S2624N64
private theorem r1358S2304N256 : Budget r1358Packed 1358 r1358Den 2304 256 16 := @join r1358Packed 1358 r1358Den 2304 128 128 8 8 r1358S2304N128 r1358S2432N128
private theorem r1358S2560N148 : Budget r1358Packed 1358 r1358Den 2560 148 9 := @join r1358Packed 1358 r1358Den 2560 128 20 8 1 r1358S2560N128 r1358S2688N20
private theorem r1358S2304N404 : Budget r1358Packed 1358 r1358Den 2304 404 25 := @join r1358Packed 1358 r1358Den 2304 256 148 16 9 r1358S2304N256 r1358S2560N148
theorem r1358Part3 : Budget r1358Packed 1358 r1358Den 2304 404 25 := r1358S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
