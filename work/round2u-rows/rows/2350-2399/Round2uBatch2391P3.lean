import Round2uBatch2391Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2391G144 : Budget r2391Packed 2391 r2391Den 2304 16 1 := by decide +kernel
private theorem r2391G145 : Budget r2391Packed 2391 r2391Den 2320 16 1 := by decide +kernel
private theorem r2391G146 : Budget r2391Packed 2391 r2391Den 2336 16 1 := by decide +kernel
private theorem r2391G147 : Budget r2391Packed 2391 r2391Den 2352 16 6 := by decide +kernel
private theorem r2391G148 : Budget r2391Packed 2391 r2391Den 2368 16 26 := by decide +kernel
private theorem r2391G149 : Budget r2391Packed 2391 r2391Den 2384 16 35 := by decide +kernel
private theorem r2391G150 : Budget r2391Packed 2391 r2391Den 2400 16 15 := by decide +kernel
private theorem r2391G151 : Budget r2391Packed 2391 r2391Den 2416 16 9 := by decide +kernel
private theorem r2391G152 : Budget r2391Packed 2391 r2391Den 2432 16 9 := by decide +kernel
private theorem r2391G153 : Budget r2391Packed 2391 r2391Den 2448 16 8 := by decide +kernel
private theorem r2391G154 : Budget r2391Packed 2391 r2391Den 2464 16 8 := by decide +kernel
private theorem r2391G155 : Budget r2391Packed 2391 r2391Den 2480 16 7 := by decide +kernel
private theorem r2391G156 : Budget r2391Packed 2391 r2391Den 2496 16 9 := by decide +kernel
private theorem r2391G157 : Budget r2391Packed 2391 r2391Den 2512 16 7 := by decide +kernel
private theorem r2391G158 : Budget r2391Packed 2391 r2391Den 2528 16 13 := by decide +kernel
private theorem r2391G159 : Budget r2391Packed 2391 r2391Den 2544 16 11 := by decide +kernel
private theorem r2391G160 : Budget r2391Packed 2391 r2391Den 2560 16 28 := by decide +kernel
private theorem r2391G161 : Budget r2391Packed 2391 r2391Den 2576 16 20 := by decide +kernel
private theorem r2391G162 : Budget r2391Packed 2391 r2391Den 2592 16 27 := by decide +kernel
private theorem r2391G163 : Budget r2391Packed 2391 r2391Den 2608 16 58 := by decide +kernel
private theorem r2391G164 : Budget r2391Packed 2391 r2391Den 2624 16 42 := by decide +kernel
private theorem r2391G165 : Budget r2391Packed 2391 r2391Den 2640 16 47 := by decide +kernel
private theorem r2391G166 : Budget r2391Packed 2391 r2391Den 2656 16 94 := by decide +kernel
private theorem r2391G167 : Budget r2391Packed 2391 r2391Den 2672 16 74 := by decide +kernel
private theorem r2391G168 : Budget r2391Packed 2391 r2391Den 2688 16 2 := by decide +kernel
private theorem r2391G169 : Budget r2391Packed 2391 r2391Den 2704 4 0 := by decide +kernel
private theorem r2391S2304N32 : Budget r2391Packed 2391 r2391Den 2304 32 2 := @join r2391Packed 2391 r2391Den 2304 16 16 1 1 r2391G144 r2391G145
private theorem r2391S2336N32 : Budget r2391Packed 2391 r2391Den 2336 32 7 := @join r2391Packed 2391 r2391Den 2336 16 16 1 6 r2391G146 r2391G147
private theorem r2391S2368N32 : Budget r2391Packed 2391 r2391Den 2368 32 61 := @join r2391Packed 2391 r2391Den 2368 16 16 26 35 r2391G148 r2391G149
private theorem r2391S2400N32 : Budget r2391Packed 2391 r2391Den 2400 32 24 := @join r2391Packed 2391 r2391Den 2400 16 16 15 9 r2391G150 r2391G151
private theorem r2391S2432N32 : Budget r2391Packed 2391 r2391Den 2432 32 17 := @join r2391Packed 2391 r2391Den 2432 16 16 9 8 r2391G152 r2391G153
private theorem r2391S2464N32 : Budget r2391Packed 2391 r2391Den 2464 32 15 := @join r2391Packed 2391 r2391Den 2464 16 16 8 7 r2391G154 r2391G155
private theorem r2391S2496N32 : Budget r2391Packed 2391 r2391Den 2496 32 16 := @join r2391Packed 2391 r2391Den 2496 16 16 9 7 r2391G156 r2391G157
private theorem r2391S2528N32 : Budget r2391Packed 2391 r2391Den 2528 32 24 := @join r2391Packed 2391 r2391Den 2528 16 16 13 11 r2391G158 r2391G159
private theorem r2391S2560N32 : Budget r2391Packed 2391 r2391Den 2560 32 48 := @join r2391Packed 2391 r2391Den 2560 16 16 28 20 r2391G160 r2391G161
private theorem r2391S2592N32 : Budget r2391Packed 2391 r2391Den 2592 32 85 := @join r2391Packed 2391 r2391Den 2592 16 16 27 58 r2391G162 r2391G163
private theorem r2391S2624N32 : Budget r2391Packed 2391 r2391Den 2624 32 89 := @join r2391Packed 2391 r2391Den 2624 16 16 42 47 r2391G164 r2391G165
private theorem r2391S2656N32 : Budget r2391Packed 2391 r2391Den 2656 32 168 := @join r2391Packed 2391 r2391Den 2656 16 16 94 74 r2391G166 r2391G167
private theorem r2391S2688N20 : Budget r2391Packed 2391 r2391Den 2688 20 2 := @join r2391Packed 2391 r2391Den 2688 16 4 2 0 r2391G168 r2391G169
private theorem r2391S2304N64 : Budget r2391Packed 2391 r2391Den 2304 64 9 := @join r2391Packed 2391 r2391Den 2304 32 32 2 7 r2391S2304N32 r2391S2336N32
private theorem r2391S2368N64 : Budget r2391Packed 2391 r2391Den 2368 64 85 := @join r2391Packed 2391 r2391Den 2368 32 32 61 24 r2391S2368N32 r2391S2400N32
private theorem r2391S2432N64 : Budget r2391Packed 2391 r2391Den 2432 64 32 := @join r2391Packed 2391 r2391Den 2432 32 32 17 15 r2391S2432N32 r2391S2464N32
private theorem r2391S2496N64 : Budget r2391Packed 2391 r2391Den 2496 64 40 := @join r2391Packed 2391 r2391Den 2496 32 32 16 24 r2391S2496N32 r2391S2528N32
private theorem r2391S2560N64 : Budget r2391Packed 2391 r2391Den 2560 64 133 := @join r2391Packed 2391 r2391Den 2560 32 32 48 85 r2391S2560N32 r2391S2592N32
private theorem r2391S2624N64 : Budget r2391Packed 2391 r2391Den 2624 64 257 := @join r2391Packed 2391 r2391Den 2624 32 32 89 168 r2391S2624N32 r2391S2656N32
private theorem r2391S2304N128 : Budget r2391Packed 2391 r2391Den 2304 128 94 := @join r2391Packed 2391 r2391Den 2304 64 64 9 85 r2391S2304N64 r2391S2368N64
private theorem r2391S2432N128 : Budget r2391Packed 2391 r2391Den 2432 128 72 := @join r2391Packed 2391 r2391Den 2432 64 64 32 40 r2391S2432N64 r2391S2496N64
private theorem r2391S2560N128 : Budget r2391Packed 2391 r2391Den 2560 128 390 := @join r2391Packed 2391 r2391Den 2560 64 64 133 257 r2391S2560N64 r2391S2624N64
private theorem r2391S2304N256 : Budget r2391Packed 2391 r2391Den 2304 256 166 := @join r2391Packed 2391 r2391Den 2304 128 128 94 72 r2391S2304N128 r2391S2432N128
private theorem r2391S2560N148 : Budget r2391Packed 2391 r2391Den 2560 148 392 := @join r2391Packed 2391 r2391Den 2560 128 20 390 2 r2391S2560N128 r2391S2688N20
private theorem r2391S2304N404 : Budget r2391Packed 2391 r2391Den 2304 404 558 := @join r2391Packed 2391 r2391Den 2304 256 148 166 392 r2391S2304N256 r2391S2560N148
theorem r2391Part3 : Budget r2391Packed 2391 r2391Den 2304 404 558 := r2391S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
