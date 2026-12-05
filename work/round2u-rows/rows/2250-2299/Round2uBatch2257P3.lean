import Round2uBatch2257Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2257G144 : Budget r2257Packed 2257 r2257Den 2304 16 5 := by decide +kernel
private theorem r2257G145 : Budget r2257Packed 2257 r2257Den 2320 16 6 := by decide +kernel
private theorem r2257G146 : Budget r2257Packed 2257 r2257Den 2336 16 5 := by decide +kernel
private theorem r2257G147 : Budget r2257Packed 2257 r2257Den 2352 16 2 := by decide +kernel
private theorem r2257G148 : Budget r2257Packed 2257 r2257Den 2368 16 2 := by decide +kernel
private theorem r2257G149 : Budget r2257Packed 2257 r2257Den 2384 16 2 := by decide +kernel
private theorem r2257G150 : Budget r2257Packed 2257 r2257Den 2400 16 1 := by decide +kernel
private theorem r2257G151 : Budget r2257Packed 2257 r2257Den 2416 16 1 := by decide +kernel
private theorem r2257G152 : Budget r2257Packed 2257 r2257Den 2432 16 1 := by decide +kernel
private theorem r2257G153 : Budget r2257Packed 2257 r2257Den 2448 16 1 := by decide +kernel
private theorem r2257G154 : Budget r2257Packed 2257 r2257Den 2464 16 1 := by decide +kernel
private theorem r2257G155 : Budget r2257Packed 2257 r2257Den 2480 16 1 := by decide +kernel
private theorem r2257G156 : Budget r2257Packed 2257 r2257Den 2496 16 1 := by decide +kernel
private theorem r2257G157 : Budget r2257Packed 2257 r2257Den 2512 16 1 := by decide +kernel
private theorem r2257G158 : Budget r2257Packed 2257 r2257Den 2528 16 1 := by decide +kernel
private theorem r2257G159 : Budget r2257Packed 2257 r2257Den 2544 16 2 := by decide +kernel
private theorem r2257G160 : Budget r2257Packed 2257 r2257Den 2560 16 2 := by decide +kernel
private theorem r2257G161 : Budget r2257Packed 2257 r2257Den 2576 16 2 := by decide +kernel
private theorem r2257G162 : Budget r2257Packed 2257 r2257Den 2592 16 3 := by decide +kernel
private theorem r2257G163 : Budget r2257Packed 2257 r2257Den 2608 16 3 := by decide +kernel
private theorem r2257G164 : Budget r2257Packed 2257 r2257Den 2624 16 2 := by decide +kernel
private theorem r2257G165 : Budget r2257Packed 2257 r2257Den 2640 16 3 := by decide +kernel
private theorem r2257G166 : Budget r2257Packed 2257 r2257Den 2656 16 5 := by decide +kernel
private theorem r2257G167 : Budget r2257Packed 2257 r2257Den 2672 16 6 := by decide +kernel
private theorem r2257G168 : Budget r2257Packed 2257 r2257Den 2688 16 1 := by decide +kernel
private theorem r2257G169 : Budget r2257Packed 2257 r2257Den 2704 4 0 := by decide +kernel
private theorem r2257S2304N32 : Budget r2257Packed 2257 r2257Den 2304 32 11 := @join r2257Packed 2257 r2257Den 2304 16 16 5 6 r2257G144 r2257G145
private theorem r2257S2336N32 : Budget r2257Packed 2257 r2257Den 2336 32 7 := @join r2257Packed 2257 r2257Den 2336 16 16 5 2 r2257G146 r2257G147
private theorem r2257S2368N32 : Budget r2257Packed 2257 r2257Den 2368 32 4 := @join r2257Packed 2257 r2257Den 2368 16 16 2 2 r2257G148 r2257G149
private theorem r2257S2400N32 : Budget r2257Packed 2257 r2257Den 2400 32 2 := @join r2257Packed 2257 r2257Den 2400 16 16 1 1 r2257G150 r2257G151
private theorem r2257S2432N32 : Budget r2257Packed 2257 r2257Den 2432 32 2 := @join r2257Packed 2257 r2257Den 2432 16 16 1 1 r2257G152 r2257G153
private theorem r2257S2464N32 : Budget r2257Packed 2257 r2257Den 2464 32 2 := @join r2257Packed 2257 r2257Den 2464 16 16 1 1 r2257G154 r2257G155
private theorem r2257S2496N32 : Budget r2257Packed 2257 r2257Den 2496 32 2 := @join r2257Packed 2257 r2257Den 2496 16 16 1 1 r2257G156 r2257G157
private theorem r2257S2528N32 : Budget r2257Packed 2257 r2257Den 2528 32 3 := @join r2257Packed 2257 r2257Den 2528 16 16 1 2 r2257G158 r2257G159
private theorem r2257S2560N32 : Budget r2257Packed 2257 r2257Den 2560 32 4 := @join r2257Packed 2257 r2257Den 2560 16 16 2 2 r2257G160 r2257G161
private theorem r2257S2592N32 : Budget r2257Packed 2257 r2257Den 2592 32 6 := @join r2257Packed 2257 r2257Den 2592 16 16 3 3 r2257G162 r2257G163
private theorem r2257S2624N32 : Budget r2257Packed 2257 r2257Den 2624 32 5 := @join r2257Packed 2257 r2257Den 2624 16 16 2 3 r2257G164 r2257G165
private theorem r2257S2656N32 : Budget r2257Packed 2257 r2257Den 2656 32 11 := @join r2257Packed 2257 r2257Den 2656 16 16 5 6 r2257G166 r2257G167
private theorem r2257S2688N20 : Budget r2257Packed 2257 r2257Den 2688 20 1 := @join r2257Packed 2257 r2257Den 2688 16 4 1 0 r2257G168 r2257G169
private theorem r2257S2304N64 : Budget r2257Packed 2257 r2257Den 2304 64 18 := @join r2257Packed 2257 r2257Den 2304 32 32 11 7 r2257S2304N32 r2257S2336N32
private theorem r2257S2368N64 : Budget r2257Packed 2257 r2257Den 2368 64 6 := @join r2257Packed 2257 r2257Den 2368 32 32 4 2 r2257S2368N32 r2257S2400N32
private theorem r2257S2432N64 : Budget r2257Packed 2257 r2257Den 2432 64 4 := @join r2257Packed 2257 r2257Den 2432 32 32 2 2 r2257S2432N32 r2257S2464N32
private theorem r2257S2496N64 : Budget r2257Packed 2257 r2257Den 2496 64 5 := @join r2257Packed 2257 r2257Den 2496 32 32 2 3 r2257S2496N32 r2257S2528N32
private theorem r2257S2560N64 : Budget r2257Packed 2257 r2257Den 2560 64 10 := @join r2257Packed 2257 r2257Den 2560 32 32 4 6 r2257S2560N32 r2257S2592N32
private theorem r2257S2624N64 : Budget r2257Packed 2257 r2257Den 2624 64 16 := @join r2257Packed 2257 r2257Den 2624 32 32 5 11 r2257S2624N32 r2257S2656N32
private theorem r2257S2304N128 : Budget r2257Packed 2257 r2257Den 2304 128 24 := @join r2257Packed 2257 r2257Den 2304 64 64 18 6 r2257S2304N64 r2257S2368N64
private theorem r2257S2432N128 : Budget r2257Packed 2257 r2257Den 2432 128 9 := @join r2257Packed 2257 r2257Den 2432 64 64 4 5 r2257S2432N64 r2257S2496N64
private theorem r2257S2560N128 : Budget r2257Packed 2257 r2257Den 2560 128 26 := @join r2257Packed 2257 r2257Den 2560 64 64 10 16 r2257S2560N64 r2257S2624N64
private theorem r2257S2304N256 : Budget r2257Packed 2257 r2257Den 2304 256 33 := @join r2257Packed 2257 r2257Den 2304 128 128 24 9 r2257S2304N128 r2257S2432N128
private theorem r2257S2560N148 : Budget r2257Packed 2257 r2257Den 2560 148 27 := @join r2257Packed 2257 r2257Den 2560 128 20 26 1 r2257S2560N128 r2257S2688N20
private theorem r2257S2304N404 : Budget r2257Packed 2257 r2257Den 2304 404 60 := @join r2257Packed 2257 r2257Den 2304 256 148 33 27 r2257S2304N256 r2257S2560N148
theorem r2257Part3 : Budget r2257Packed 2257 r2257Den 2304 404 60 := r2257S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
