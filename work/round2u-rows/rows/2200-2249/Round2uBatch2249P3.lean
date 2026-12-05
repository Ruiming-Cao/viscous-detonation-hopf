import Round2uBatch2249Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2249G144 : Budget r2249Packed 2249 r2249Den 2304 16 6 := by decide +kernel
private theorem r2249G145 : Budget r2249Packed 2249 r2249Den 2320 16 3 := by decide +kernel
private theorem r2249G146 : Budget r2249Packed 2249 r2249Den 2336 16 2 := by decide +kernel
private theorem r2249G147 : Budget r2249Packed 2249 r2249Den 2352 16 3 := by decide +kernel
private theorem r2249G148 : Budget r2249Packed 2249 r2249Den 2368 16 2 := by decide +kernel
private theorem r2249G149 : Budget r2249Packed 2249 r2249Den 2384 16 1 := by decide +kernel
private theorem r2249G150 : Budget r2249Packed 2249 r2249Den 2400 16 1 := by decide +kernel
private theorem r2249G151 : Budget r2249Packed 2249 r2249Den 2416 16 1 := by decide +kernel
private theorem r2249G152 : Budget r2249Packed 2249 r2249Den 2432 16 1 := by decide +kernel
private theorem r2249G153 : Budget r2249Packed 2249 r2249Den 2448 16 1 := by decide +kernel
private theorem r2249G154 : Budget r2249Packed 2249 r2249Den 2464 16 1 := by decide +kernel
private theorem r2249G155 : Budget r2249Packed 2249 r2249Den 2480 16 1 := by decide +kernel
private theorem r2249G156 : Budget r2249Packed 2249 r2249Den 2496 16 1 := by decide +kernel
private theorem r2249G157 : Budget r2249Packed 2249 r2249Den 2512 16 1 := by decide +kernel
private theorem r2249G158 : Budget r2249Packed 2249 r2249Den 2528 16 1 := by decide +kernel
private theorem r2249G159 : Budget r2249Packed 2249 r2249Den 2544 16 1 := by decide +kernel
private theorem r2249G160 : Budget r2249Packed 2249 r2249Den 2560 16 1 := by decide +kernel
private theorem r2249G161 : Budget r2249Packed 2249 r2249Den 2576 16 2 := by decide +kernel
private theorem r2249G162 : Budget r2249Packed 2249 r2249Den 2592 16 2 := by decide +kernel
private theorem r2249G163 : Budget r2249Packed 2249 r2249Den 2608 16 3 := by decide +kernel
private theorem r2249G164 : Budget r2249Packed 2249 r2249Den 2624 16 4 := by decide +kernel
private theorem r2249G165 : Budget r2249Packed 2249 r2249Den 2640 16 4 := by decide +kernel
private theorem r2249G166 : Budget r2249Packed 2249 r2249Den 2656 16 4 := by decide +kernel
private theorem r2249G167 : Budget r2249Packed 2249 r2249Den 2672 16 2 := by decide +kernel
private theorem r2249G168 : Budget r2249Packed 2249 r2249Den 2688 16 1 := by decide +kernel
private theorem r2249G169 : Budget r2249Packed 2249 r2249Den 2704 4 0 := by decide +kernel
private theorem r2249S2304N32 : Budget r2249Packed 2249 r2249Den 2304 32 9 := @join r2249Packed 2249 r2249Den 2304 16 16 6 3 r2249G144 r2249G145
private theorem r2249S2336N32 : Budget r2249Packed 2249 r2249Den 2336 32 5 := @join r2249Packed 2249 r2249Den 2336 16 16 2 3 r2249G146 r2249G147
private theorem r2249S2368N32 : Budget r2249Packed 2249 r2249Den 2368 32 3 := @join r2249Packed 2249 r2249Den 2368 16 16 2 1 r2249G148 r2249G149
private theorem r2249S2400N32 : Budget r2249Packed 2249 r2249Den 2400 32 2 := @join r2249Packed 2249 r2249Den 2400 16 16 1 1 r2249G150 r2249G151
private theorem r2249S2432N32 : Budget r2249Packed 2249 r2249Den 2432 32 2 := @join r2249Packed 2249 r2249Den 2432 16 16 1 1 r2249G152 r2249G153
private theorem r2249S2464N32 : Budget r2249Packed 2249 r2249Den 2464 32 2 := @join r2249Packed 2249 r2249Den 2464 16 16 1 1 r2249G154 r2249G155
private theorem r2249S2496N32 : Budget r2249Packed 2249 r2249Den 2496 32 2 := @join r2249Packed 2249 r2249Den 2496 16 16 1 1 r2249G156 r2249G157
private theorem r2249S2528N32 : Budget r2249Packed 2249 r2249Den 2528 32 2 := @join r2249Packed 2249 r2249Den 2528 16 16 1 1 r2249G158 r2249G159
private theorem r2249S2560N32 : Budget r2249Packed 2249 r2249Den 2560 32 3 := @join r2249Packed 2249 r2249Den 2560 16 16 1 2 r2249G160 r2249G161
private theorem r2249S2592N32 : Budget r2249Packed 2249 r2249Den 2592 32 5 := @join r2249Packed 2249 r2249Den 2592 16 16 2 3 r2249G162 r2249G163
private theorem r2249S2624N32 : Budget r2249Packed 2249 r2249Den 2624 32 8 := @join r2249Packed 2249 r2249Den 2624 16 16 4 4 r2249G164 r2249G165
private theorem r2249S2656N32 : Budget r2249Packed 2249 r2249Den 2656 32 6 := @join r2249Packed 2249 r2249Den 2656 16 16 4 2 r2249G166 r2249G167
private theorem r2249S2688N20 : Budget r2249Packed 2249 r2249Den 2688 20 1 := @join r2249Packed 2249 r2249Den 2688 16 4 1 0 r2249G168 r2249G169
private theorem r2249S2304N64 : Budget r2249Packed 2249 r2249Den 2304 64 14 := @join r2249Packed 2249 r2249Den 2304 32 32 9 5 r2249S2304N32 r2249S2336N32
private theorem r2249S2368N64 : Budget r2249Packed 2249 r2249Den 2368 64 5 := @join r2249Packed 2249 r2249Den 2368 32 32 3 2 r2249S2368N32 r2249S2400N32
private theorem r2249S2432N64 : Budget r2249Packed 2249 r2249Den 2432 64 4 := @join r2249Packed 2249 r2249Den 2432 32 32 2 2 r2249S2432N32 r2249S2464N32
private theorem r2249S2496N64 : Budget r2249Packed 2249 r2249Den 2496 64 4 := @join r2249Packed 2249 r2249Den 2496 32 32 2 2 r2249S2496N32 r2249S2528N32
private theorem r2249S2560N64 : Budget r2249Packed 2249 r2249Den 2560 64 8 := @join r2249Packed 2249 r2249Den 2560 32 32 3 5 r2249S2560N32 r2249S2592N32
private theorem r2249S2624N64 : Budget r2249Packed 2249 r2249Den 2624 64 14 := @join r2249Packed 2249 r2249Den 2624 32 32 8 6 r2249S2624N32 r2249S2656N32
private theorem r2249S2304N128 : Budget r2249Packed 2249 r2249Den 2304 128 19 := @join r2249Packed 2249 r2249Den 2304 64 64 14 5 r2249S2304N64 r2249S2368N64
private theorem r2249S2432N128 : Budget r2249Packed 2249 r2249Den 2432 128 8 := @join r2249Packed 2249 r2249Den 2432 64 64 4 4 r2249S2432N64 r2249S2496N64
private theorem r2249S2560N128 : Budget r2249Packed 2249 r2249Den 2560 128 22 := @join r2249Packed 2249 r2249Den 2560 64 64 8 14 r2249S2560N64 r2249S2624N64
private theorem r2249S2304N256 : Budget r2249Packed 2249 r2249Den 2304 256 27 := @join r2249Packed 2249 r2249Den 2304 128 128 19 8 r2249S2304N128 r2249S2432N128
private theorem r2249S2560N148 : Budget r2249Packed 2249 r2249Den 2560 148 23 := @join r2249Packed 2249 r2249Den 2560 128 20 22 1 r2249S2560N128 r2249S2688N20
private theorem r2249S2304N404 : Budget r2249Packed 2249 r2249Den 2304 404 50 := @join r2249Packed 2249 r2249Den 2304 256 148 27 23 r2249S2304N256 r2249S2560N148
theorem r2249Part3 : Budget r2249Packed 2249 r2249Den 2304 404 50 := r2249S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
