import Round2uBatch2236Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2236G144 : Budget r2236Packed 2236 r2236Den 2304 16 2 := by decide +kernel
private theorem r2236G145 : Budget r2236Packed 2236 r2236Den 2320 16 2 := by decide +kernel
private theorem r2236G146 : Budget r2236Packed 2236 r2236Den 2336 16 2 := by decide +kernel
private theorem r2236G147 : Budget r2236Packed 2236 r2236Den 2352 16 1 := by decide +kernel
private theorem r2236G148 : Budget r2236Packed 2236 r2236Den 2368 16 1 := by decide +kernel
private theorem r2236G149 : Budget r2236Packed 2236 r2236Den 2384 16 1 := by decide +kernel
private theorem r2236G150 : Budget r2236Packed 2236 r2236Den 2400 16 1 := by decide +kernel
private theorem r2236G151 : Budget r2236Packed 2236 r2236Den 2416 16 1 := by decide +kernel
private theorem r2236G152 : Budget r2236Packed 2236 r2236Den 2432 16 1 := by decide +kernel
private theorem r2236G153 : Budget r2236Packed 2236 r2236Den 2448 16 1 := by decide +kernel
private theorem r2236G154 : Budget r2236Packed 2236 r2236Den 2464 16 1 := by decide +kernel
private theorem r2236G155 : Budget r2236Packed 2236 r2236Den 2480 16 1 := by decide +kernel
private theorem r2236G156 : Budget r2236Packed 2236 r2236Den 2496 16 1 := by decide +kernel
private theorem r2236G157 : Budget r2236Packed 2236 r2236Den 2512 16 1 := by decide +kernel
private theorem r2236G158 : Budget r2236Packed 2236 r2236Den 2528 16 1 := by decide +kernel
private theorem r2236G159 : Budget r2236Packed 2236 r2236Den 2544 16 1 := by decide +kernel
private theorem r2236G160 : Budget r2236Packed 2236 r2236Den 2560 16 1 := by decide +kernel
private theorem r2236G161 : Budget r2236Packed 2236 r2236Den 2576 16 1 := by decide +kernel
private theorem r2236G162 : Budget r2236Packed 2236 r2236Den 2592 16 1 := by decide +kernel
private theorem r2236G163 : Budget r2236Packed 2236 r2236Den 2608 16 2 := by decide +kernel
private theorem r2236G164 : Budget r2236Packed 2236 r2236Den 2624 16 1 := by decide +kernel
private theorem r2236G165 : Budget r2236Packed 2236 r2236Den 2640 16 1 := by decide +kernel
private theorem r2236G166 : Budget r2236Packed 2236 r2236Den 2656 16 1 := by decide +kernel
private theorem r2236G167 : Budget r2236Packed 2236 r2236Den 2672 16 2 := by decide +kernel
private theorem r2236G168 : Budget r2236Packed 2236 r2236Den 2688 16 1 := by decide +kernel
private theorem r2236G169 : Budget r2236Packed 2236 r2236Den 2704 4 0 := by decide +kernel
private theorem r2236S2304N32 : Budget r2236Packed 2236 r2236Den 2304 32 4 := @join r2236Packed 2236 r2236Den 2304 16 16 2 2 r2236G144 r2236G145
private theorem r2236S2336N32 : Budget r2236Packed 2236 r2236Den 2336 32 3 := @join r2236Packed 2236 r2236Den 2336 16 16 2 1 r2236G146 r2236G147
private theorem r2236S2368N32 : Budget r2236Packed 2236 r2236Den 2368 32 2 := @join r2236Packed 2236 r2236Den 2368 16 16 1 1 r2236G148 r2236G149
private theorem r2236S2400N32 : Budget r2236Packed 2236 r2236Den 2400 32 2 := @join r2236Packed 2236 r2236Den 2400 16 16 1 1 r2236G150 r2236G151
private theorem r2236S2432N32 : Budget r2236Packed 2236 r2236Den 2432 32 2 := @join r2236Packed 2236 r2236Den 2432 16 16 1 1 r2236G152 r2236G153
private theorem r2236S2464N32 : Budget r2236Packed 2236 r2236Den 2464 32 2 := @join r2236Packed 2236 r2236Den 2464 16 16 1 1 r2236G154 r2236G155
private theorem r2236S2496N32 : Budget r2236Packed 2236 r2236Den 2496 32 2 := @join r2236Packed 2236 r2236Den 2496 16 16 1 1 r2236G156 r2236G157
private theorem r2236S2528N32 : Budget r2236Packed 2236 r2236Den 2528 32 2 := @join r2236Packed 2236 r2236Den 2528 16 16 1 1 r2236G158 r2236G159
private theorem r2236S2560N32 : Budget r2236Packed 2236 r2236Den 2560 32 2 := @join r2236Packed 2236 r2236Den 2560 16 16 1 1 r2236G160 r2236G161
private theorem r2236S2592N32 : Budget r2236Packed 2236 r2236Den 2592 32 3 := @join r2236Packed 2236 r2236Den 2592 16 16 1 2 r2236G162 r2236G163
private theorem r2236S2624N32 : Budget r2236Packed 2236 r2236Den 2624 32 2 := @join r2236Packed 2236 r2236Den 2624 16 16 1 1 r2236G164 r2236G165
private theorem r2236S2656N32 : Budget r2236Packed 2236 r2236Den 2656 32 3 := @join r2236Packed 2236 r2236Den 2656 16 16 1 2 r2236G166 r2236G167
private theorem r2236S2688N20 : Budget r2236Packed 2236 r2236Den 2688 20 1 := @join r2236Packed 2236 r2236Den 2688 16 4 1 0 r2236G168 r2236G169
private theorem r2236S2304N64 : Budget r2236Packed 2236 r2236Den 2304 64 7 := @join r2236Packed 2236 r2236Den 2304 32 32 4 3 r2236S2304N32 r2236S2336N32
private theorem r2236S2368N64 : Budget r2236Packed 2236 r2236Den 2368 64 4 := @join r2236Packed 2236 r2236Den 2368 32 32 2 2 r2236S2368N32 r2236S2400N32
private theorem r2236S2432N64 : Budget r2236Packed 2236 r2236Den 2432 64 4 := @join r2236Packed 2236 r2236Den 2432 32 32 2 2 r2236S2432N32 r2236S2464N32
private theorem r2236S2496N64 : Budget r2236Packed 2236 r2236Den 2496 64 4 := @join r2236Packed 2236 r2236Den 2496 32 32 2 2 r2236S2496N32 r2236S2528N32
private theorem r2236S2560N64 : Budget r2236Packed 2236 r2236Den 2560 64 5 := @join r2236Packed 2236 r2236Den 2560 32 32 2 3 r2236S2560N32 r2236S2592N32
private theorem r2236S2624N64 : Budget r2236Packed 2236 r2236Den 2624 64 5 := @join r2236Packed 2236 r2236Den 2624 32 32 2 3 r2236S2624N32 r2236S2656N32
private theorem r2236S2304N128 : Budget r2236Packed 2236 r2236Den 2304 128 11 := @join r2236Packed 2236 r2236Den 2304 64 64 7 4 r2236S2304N64 r2236S2368N64
private theorem r2236S2432N128 : Budget r2236Packed 2236 r2236Den 2432 128 8 := @join r2236Packed 2236 r2236Den 2432 64 64 4 4 r2236S2432N64 r2236S2496N64
private theorem r2236S2560N128 : Budget r2236Packed 2236 r2236Den 2560 128 10 := @join r2236Packed 2236 r2236Den 2560 64 64 5 5 r2236S2560N64 r2236S2624N64
private theorem r2236S2304N256 : Budget r2236Packed 2236 r2236Den 2304 256 19 := @join r2236Packed 2236 r2236Den 2304 128 128 11 8 r2236S2304N128 r2236S2432N128
private theorem r2236S2560N148 : Budget r2236Packed 2236 r2236Den 2560 148 11 := @join r2236Packed 2236 r2236Den 2560 128 20 10 1 r2236S2560N128 r2236S2688N20
private theorem r2236S2304N404 : Budget r2236Packed 2236 r2236Den 2304 404 30 := @join r2236Packed 2236 r2236Den 2304 256 148 19 11 r2236S2304N256 r2236S2560N148
theorem r2236Part3 : Budget r2236Packed 2236 r2236Den 2304 404 30 := r2236S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
