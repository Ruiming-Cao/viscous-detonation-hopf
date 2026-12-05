import Round2uBatch2394Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2394G144 : Budget r2394Packed 2394 r2394Den 2304 16 1 := by decide +kernel
private theorem r2394G145 : Budget r2394Packed 2394 r2394Den 2320 16 1 := by decide +kernel
private theorem r2394G146 : Budget r2394Packed 2394 r2394Den 2336 16 1 := by decide +kernel
private theorem r2394G147 : Budget r2394Packed 2394 r2394Den 2352 16 3 := by decide +kernel
private theorem r2394G148 : Budget r2394Packed 2394 r2394Den 2368 16 18 := by decide +kernel
private theorem r2394G149 : Budget r2394Packed 2394 r2394Den 2384 16 55 := by decide +kernel
private theorem r2394G150 : Budget r2394Packed 2394 r2394Den 2400 16 41 := by decide +kernel
private theorem r2394G151 : Budget r2394Packed 2394 r2394Den 2416 16 32 := by decide +kernel
private theorem r2394G152 : Budget r2394Packed 2394 r2394Den 2432 16 27 := by decide +kernel
private theorem r2394G153 : Budget r2394Packed 2394 r2394Den 2448 16 30 := by decide +kernel
private theorem r2394G154 : Budget r2394Packed 2394 r2394Den 2464 16 22 := by decide +kernel
private theorem r2394G155 : Budget r2394Packed 2394 r2394Den 2480 16 20 := by decide +kernel
private theorem r2394G156 : Budget r2394Packed 2394 r2394Den 2496 16 29 := by decide +kernel
private theorem r2394G157 : Budget r2394Packed 2394 r2394Den 2512 16 20 := by decide +kernel
private theorem r2394G158 : Budget r2394Packed 2394 r2394Den 2528 16 26 := by decide +kernel
private theorem r2394G159 : Budget r2394Packed 2394 r2394Den 2544 16 39 := by decide +kernel
private theorem r2394G160 : Budget r2394Packed 2394 r2394Den 2560 16 52 := by decide +kernel
private theorem r2394G161 : Budget r2394Packed 2394 r2394Den 2576 16 43 := by decide +kernel
private theorem r2394G162 : Budget r2394Packed 2394 r2394Den 2592 16 78 := by decide +kernel
private theorem r2394G163 : Budget r2394Packed 2394 r2394Den 2608 16 101 := by decide +kernel
private theorem r2394G164 : Budget r2394Packed 2394 r2394Den 2624 16 140 := by decide +kernel
private theorem r2394G165 : Budget r2394Packed 2394 r2394Den 2640 16 242 := by decide +kernel
private theorem r2394G166 : Budget r2394Packed 2394 r2394Den 2656 16 218 := by decide +kernel
private theorem r2394G167 : Budget r2394Packed 2394 r2394Den 2672 16 95 := by decide +kernel
private theorem r2394G168 : Budget r2394Packed 2394 r2394Den 2688 16 6 := by decide +kernel
private theorem r2394G169 : Budget r2394Packed 2394 r2394Den 2704 4 0 := by decide +kernel
private theorem r2394S2304N32 : Budget r2394Packed 2394 r2394Den 2304 32 2 := @join r2394Packed 2394 r2394Den 2304 16 16 1 1 r2394G144 r2394G145
private theorem r2394S2336N32 : Budget r2394Packed 2394 r2394Den 2336 32 4 := @join r2394Packed 2394 r2394Den 2336 16 16 1 3 r2394G146 r2394G147
private theorem r2394S2368N32 : Budget r2394Packed 2394 r2394Den 2368 32 73 := @join r2394Packed 2394 r2394Den 2368 16 16 18 55 r2394G148 r2394G149
private theorem r2394S2400N32 : Budget r2394Packed 2394 r2394Den 2400 32 73 := @join r2394Packed 2394 r2394Den 2400 16 16 41 32 r2394G150 r2394G151
private theorem r2394S2432N32 : Budget r2394Packed 2394 r2394Den 2432 32 57 := @join r2394Packed 2394 r2394Den 2432 16 16 27 30 r2394G152 r2394G153
private theorem r2394S2464N32 : Budget r2394Packed 2394 r2394Den 2464 32 42 := @join r2394Packed 2394 r2394Den 2464 16 16 22 20 r2394G154 r2394G155
private theorem r2394S2496N32 : Budget r2394Packed 2394 r2394Den 2496 32 49 := @join r2394Packed 2394 r2394Den 2496 16 16 29 20 r2394G156 r2394G157
private theorem r2394S2528N32 : Budget r2394Packed 2394 r2394Den 2528 32 65 := @join r2394Packed 2394 r2394Den 2528 16 16 26 39 r2394G158 r2394G159
private theorem r2394S2560N32 : Budget r2394Packed 2394 r2394Den 2560 32 95 := @join r2394Packed 2394 r2394Den 2560 16 16 52 43 r2394G160 r2394G161
private theorem r2394S2592N32 : Budget r2394Packed 2394 r2394Den 2592 32 179 := @join r2394Packed 2394 r2394Den 2592 16 16 78 101 r2394G162 r2394G163
private theorem r2394S2624N32 : Budget r2394Packed 2394 r2394Den 2624 32 382 := @join r2394Packed 2394 r2394Den 2624 16 16 140 242 r2394G164 r2394G165
private theorem r2394S2656N32 : Budget r2394Packed 2394 r2394Den 2656 32 313 := @join r2394Packed 2394 r2394Den 2656 16 16 218 95 r2394G166 r2394G167
private theorem r2394S2688N20 : Budget r2394Packed 2394 r2394Den 2688 20 6 := @join r2394Packed 2394 r2394Den 2688 16 4 6 0 r2394G168 r2394G169
private theorem r2394S2304N64 : Budget r2394Packed 2394 r2394Den 2304 64 6 := @join r2394Packed 2394 r2394Den 2304 32 32 2 4 r2394S2304N32 r2394S2336N32
private theorem r2394S2368N64 : Budget r2394Packed 2394 r2394Den 2368 64 146 := @join r2394Packed 2394 r2394Den 2368 32 32 73 73 r2394S2368N32 r2394S2400N32
private theorem r2394S2432N64 : Budget r2394Packed 2394 r2394Den 2432 64 99 := @join r2394Packed 2394 r2394Den 2432 32 32 57 42 r2394S2432N32 r2394S2464N32
private theorem r2394S2496N64 : Budget r2394Packed 2394 r2394Den 2496 64 114 := @join r2394Packed 2394 r2394Den 2496 32 32 49 65 r2394S2496N32 r2394S2528N32
private theorem r2394S2560N64 : Budget r2394Packed 2394 r2394Den 2560 64 274 := @join r2394Packed 2394 r2394Den 2560 32 32 95 179 r2394S2560N32 r2394S2592N32
private theorem r2394S2624N64 : Budget r2394Packed 2394 r2394Den 2624 64 695 := @join r2394Packed 2394 r2394Den 2624 32 32 382 313 r2394S2624N32 r2394S2656N32
private theorem r2394S2304N128 : Budget r2394Packed 2394 r2394Den 2304 128 152 := @join r2394Packed 2394 r2394Den 2304 64 64 6 146 r2394S2304N64 r2394S2368N64
private theorem r2394S2432N128 : Budget r2394Packed 2394 r2394Den 2432 128 213 := @join r2394Packed 2394 r2394Den 2432 64 64 99 114 r2394S2432N64 r2394S2496N64
private theorem r2394S2560N128 : Budget r2394Packed 2394 r2394Den 2560 128 969 := @join r2394Packed 2394 r2394Den 2560 64 64 274 695 r2394S2560N64 r2394S2624N64
private theorem r2394S2304N256 : Budget r2394Packed 2394 r2394Den 2304 256 365 := @join r2394Packed 2394 r2394Den 2304 128 128 152 213 r2394S2304N128 r2394S2432N128
private theorem r2394S2560N148 : Budget r2394Packed 2394 r2394Den 2560 148 975 := @join r2394Packed 2394 r2394Den 2560 128 20 969 6 r2394S2560N128 r2394S2688N20
private theorem r2394S2304N404 : Budget r2394Packed 2394 r2394Den 2304 404 1340 := @join r2394Packed 2394 r2394Den 2304 256 148 365 975 r2394S2304N256 r2394S2560N148
theorem r2394Part3 : Budget r2394Packed 2394 r2394Den 2304 404 1340 := r2394S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
