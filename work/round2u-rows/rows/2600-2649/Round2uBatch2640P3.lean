import Round2uBatch2640Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2640G144 : Budget r2640Packed 2640 r2640Den 2304 16 1 := by decide +kernel
private theorem r2640G145 : Budget r2640Packed 2640 r2640Den 2320 16 1 := by decide +kernel
private theorem r2640G146 : Budget r2640Packed 2640 r2640Den 2336 16 1 := by decide +kernel
private theorem r2640G147 : Budget r2640Packed 2640 r2640Den 2352 16 1 := by decide +kernel
private theorem r2640G148 : Budget r2640Packed 2640 r2640Den 2368 16 1 := by decide +kernel
private theorem r2640G149 : Budget r2640Packed 2640 r2640Den 2384 16 17 := by decide +kernel
private theorem r2640G150 : Budget r2640Packed 2640 r2640Den 2400 16 9 := by decide +kernel
private theorem r2640G151 : Budget r2640Packed 2640 r2640Den 2416 16 10 := by decide +kernel
private theorem r2640G152 : Budget r2640Packed 2640 r2640Den 2432 16 9 := by decide +kernel
private theorem r2640G153 : Budget r2640Packed 2640 r2640Den 2448 16 9 := by decide +kernel
private theorem r2640G154 : Budget r2640Packed 2640 r2640Den 2464 16 4 := by decide +kernel
private theorem r2640G155 : Budget r2640Packed 2640 r2640Den 2480 16 7 := by decide +kernel
private theorem r2640G156 : Budget r2640Packed 2640 r2640Den 2496 16 7 := by decide +kernel
private theorem r2640G157 : Budget r2640Packed 2640 r2640Den 2512 16 5 := by decide +kernel
private theorem r2640G158 : Budget r2640Packed 2640 r2640Den 2528 16 12 := by decide +kernel
private theorem r2640G159 : Budget r2640Packed 2640 r2640Den 2544 16 17 := by decide +kernel
private theorem r2640G160 : Budget r2640Packed 2640 r2640Den 2560 16 8 := by decide +kernel
private theorem r2640G161 : Budget r2640Packed 2640 r2640Den 2576 16 27 := by decide +kernel
private theorem r2640G162 : Budget r2640Packed 2640 r2640Den 2592 16 20 := by decide +kernel
private theorem r2640G163 : Budget r2640Packed 2640 r2640Den 2608 16 39 := by decide +kernel
private theorem r2640G164 : Budget r2640Packed 2640 r2640Den 2624 16 33 := by decide +kernel
private theorem r2640G165 : Budget r2640Packed 2640 r2640Den 2640 16 33 := by decide +kernel
private theorem r2640G166 : Budget r2640Packed 2640 r2640Den 2656 16 74 := by decide +kernel
private theorem r2640G167 : Budget r2640Packed 2640 r2640Den 2672 16 45 := by decide +kernel
private theorem r2640G168 : Budget r2640Packed 2640 r2640Den 2688 16 2 := by decide +kernel
private theorem r2640G169 : Budget r2640Packed 2640 r2640Den 2704 4 0 := by decide +kernel
private theorem r2640S2304N32 : Budget r2640Packed 2640 r2640Den 2304 32 2 := @join r2640Packed 2640 r2640Den 2304 16 16 1 1 r2640G144 r2640G145
private theorem r2640S2336N32 : Budget r2640Packed 2640 r2640Den 2336 32 2 := @join r2640Packed 2640 r2640Den 2336 16 16 1 1 r2640G146 r2640G147
private theorem r2640S2368N32 : Budget r2640Packed 2640 r2640Den 2368 32 18 := @join r2640Packed 2640 r2640Den 2368 16 16 1 17 r2640G148 r2640G149
private theorem r2640S2400N32 : Budget r2640Packed 2640 r2640Den 2400 32 19 := @join r2640Packed 2640 r2640Den 2400 16 16 9 10 r2640G150 r2640G151
private theorem r2640S2432N32 : Budget r2640Packed 2640 r2640Den 2432 32 18 := @join r2640Packed 2640 r2640Den 2432 16 16 9 9 r2640G152 r2640G153
private theorem r2640S2464N32 : Budget r2640Packed 2640 r2640Den 2464 32 11 := @join r2640Packed 2640 r2640Den 2464 16 16 4 7 r2640G154 r2640G155
private theorem r2640S2496N32 : Budget r2640Packed 2640 r2640Den 2496 32 12 := @join r2640Packed 2640 r2640Den 2496 16 16 7 5 r2640G156 r2640G157
private theorem r2640S2528N32 : Budget r2640Packed 2640 r2640Den 2528 32 29 := @join r2640Packed 2640 r2640Den 2528 16 16 12 17 r2640G158 r2640G159
private theorem r2640S2560N32 : Budget r2640Packed 2640 r2640Den 2560 32 35 := @join r2640Packed 2640 r2640Den 2560 16 16 8 27 r2640G160 r2640G161
private theorem r2640S2592N32 : Budget r2640Packed 2640 r2640Den 2592 32 59 := @join r2640Packed 2640 r2640Den 2592 16 16 20 39 r2640G162 r2640G163
private theorem r2640S2624N32 : Budget r2640Packed 2640 r2640Den 2624 32 66 := @join r2640Packed 2640 r2640Den 2624 16 16 33 33 r2640G164 r2640G165
private theorem r2640S2656N32 : Budget r2640Packed 2640 r2640Den 2656 32 119 := @join r2640Packed 2640 r2640Den 2656 16 16 74 45 r2640G166 r2640G167
private theorem r2640S2688N20 : Budget r2640Packed 2640 r2640Den 2688 20 2 := @join r2640Packed 2640 r2640Den 2688 16 4 2 0 r2640G168 r2640G169
private theorem r2640S2304N64 : Budget r2640Packed 2640 r2640Den 2304 64 4 := @join r2640Packed 2640 r2640Den 2304 32 32 2 2 r2640S2304N32 r2640S2336N32
private theorem r2640S2368N64 : Budget r2640Packed 2640 r2640Den 2368 64 37 := @join r2640Packed 2640 r2640Den 2368 32 32 18 19 r2640S2368N32 r2640S2400N32
private theorem r2640S2432N64 : Budget r2640Packed 2640 r2640Den 2432 64 29 := @join r2640Packed 2640 r2640Den 2432 32 32 18 11 r2640S2432N32 r2640S2464N32
private theorem r2640S2496N64 : Budget r2640Packed 2640 r2640Den 2496 64 41 := @join r2640Packed 2640 r2640Den 2496 32 32 12 29 r2640S2496N32 r2640S2528N32
private theorem r2640S2560N64 : Budget r2640Packed 2640 r2640Den 2560 64 94 := @join r2640Packed 2640 r2640Den 2560 32 32 35 59 r2640S2560N32 r2640S2592N32
private theorem r2640S2624N64 : Budget r2640Packed 2640 r2640Den 2624 64 185 := @join r2640Packed 2640 r2640Den 2624 32 32 66 119 r2640S2624N32 r2640S2656N32
private theorem r2640S2304N128 : Budget r2640Packed 2640 r2640Den 2304 128 41 := @join r2640Packed 2640 r2640Den 2304 64 64 4 37 r2640S2304N64 r2640S2368N64
private theorem r2640S2432N128 : Budget r2640Packed 2640 r2640Den 2432 128 70 := @join r2640Packed 2640 r2640Den 2432 64 64 29 41 r2640S2432N64 r2640S2496N64
private theorem r2640S2560N128 : Budget r2640Packed 2640 r2640Den 2560 128 279 := @join r2640Packed 2640 r2640Den 2560 64 64 94 185 r2640S2560N64 r2640S2624N64
private theorem r2640S2304N256 : Budget r2640Packed 2640 r2640Den 2304 256 111 := @join r2640Packed 2640 r2640Den 2304 128 128 41 70 r2640S2304N128 r2640S2432N128
private theorem r2640S2560N148 : Budget r2640Packed 2640 r2640Den 2560 148 281 := @join r2640Packed 2640 r2640Den 2560 128 20 279 2 r2640S2560N128 r2640S2688N20
private theorem r2640S2304N404 : Budget r2640Packed 2640 r2640Den 2304 404 392 := @join r2640Packed 2640 r2640Den 2304 256 148 111 281 r2640S2304N256 r2640S2560N148
theorem r2640Part3 : Budget r2640Packed 2640 r2640Den 2304 404 392 := r2640S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
