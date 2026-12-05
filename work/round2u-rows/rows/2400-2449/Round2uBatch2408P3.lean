import Round2uBatch2408Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2408G144 : Budget r2408Packed 2408 r2408Den 2304 16 1 := by decide +kernel
private theorem r2408G145 : Budget r2408Packed 2408 r2408Den 2320 16 1 := by decide +kernel
private theorem r2408G146 : Budget r2408Packed 2408 r2408Den 2336 16 1 := by decide +kernel
private theorem r2408G147 : Budget r2408Packed 2408 r2408Den 2352 16 1 := by decide +kernel
private theorem r2408G148 : Budget r2408Packed 2408 r2408Den 2368 16 1 := by decide +kernel
private theorem r2408G149 : Budget r2408Packed 2408 r2408Den 2384 16 18 := by decide +kernel
private theorem r2408G150 : Budget r2408Packed 2408 r2408Den 2400 16 12 := by decide +kernel
private theorem r2408G151 : Budget r2408Packed 2408 r2408Den 2416 16 13 := by decide +kernel
private theorem r2408G152 : Budget r2408Packed 2408 r2408Den 2432 16 8 := by decide +kernel
private theorem r2408G153 : Budget r2408Packed 2408 r2408Den 2448 16 7 := by decide +kernel
private theorem r2408G154 : Budget r2408Packed 2408 r2408Den 2464 16 10 := by decide +kernel
private theorem r2408G155 : Budget r2408Packed 2408 r2408Den 2480 16 7 := by decide +kernel
private theorem r2408G156 : Budget r2408Packed 2408 r2408Den 2496 16 8 := by decide +kernel
private theorem r2408G157 : Budget r2408Packed 2408 r2408Den 2512 16 9 := by decide +kernel
private theorem r2408G158 : Budget r2408Packed 2408 r2408Den 2528 16 7 := by decide +kernel
private theorem r2408G159 : Budget r2408Packed 2408 r2408Den 2544 16 25 := by decide +kernel
private theorem r2408G160 : Budget r2408Packed 2408 r2408Den 2560 16 30 := by decide +kernel
private theorem r2408G161 : Budget r2408Packed 2408 r2408Den 2576 16 12 := by decide +kernel
private theorem r2408G162 : Budget r2408Packed 2408 r2408Den 2592 16 19 := by decide +kernel
private theorem r2408G163 : Budget r2408Packed 2408 r2408Den 2608 16 44 := by decide +kernel
private theorem r2408G164 : Budget r2408Packed 2408 r2408Den 2624 16 88 := by decide +kernel
private theorem r2408G165 : Budget r2408Packed 2408 r2408Den 2640 16 43 := by decide +kernel
private theorem r2408G166 : Budget r2408Packed 2408 r2408Den 2656 16 107 := by decide +kernel
private theorem r2408G167 : Budget r2408Packed 2408 r2408Den 2672 16 104 := by decide +kernel
private theorem r2408G168 : Budget r2408Packed 2408 r2408Den 2688 16 2 := by decide +kernel
private theorem r2408G169 : Budget r2408Packed 2408 r2408Den 2704 4 0 := by decide +kernel
private theorem r2408S2304N32 : Budget r2408Packed 2408 r2408Den 2304 32 2 := @join r2408Packed 2408 r2408Den 2304 16 16 1 1 r2408G144 r2408G145
private theorem r2408S2336N32 : Budget r2408Packed 2408 r2408Den 2336 32 2 := @join r2408Packed 2408 r2408Den 2336 16 16 1 1 r2408G146 r2408G147
private theorem r2408S2368N32 : Budget r2408Packed 2408 r2408Den 2368 32 19 := @join r2408Packed 2408 r2408Den 2368 16 16 1 18 r2408G148 r2408G149
private theorem r2408S2400N32 : Budget r2408Packed 2408 r2408Den 2400 32 25 := @join r2408Packed 2408 r2408Den 2400 16 16 12 13 r2408G150 r2408G151
private theorem r2408S2432N32 : Budget r2408Packed 2408 r2408Den 2432 32 15 := @join r2408Packed 2408 r2408Den 2432 16 16 8 7 r2408G152 r2408G153
private theorem r2408S2464N32 : Budget r2408Packed 2408 r2408Den 2464 32 17 := @join r2408Packed 2408 r2408Den 2464 16 16 10 7 r2408G154 r2408G155
private theorem r2408S2496N32 : Budget r2408Packed 2408 r2408Den 2496 32 17 := @join r2408Packed 2408 r2408Den 2496 16 16 8 9 r2408G156 r2408G157
private theorem r2408S2528N32 : Budget r2408Packed 2408 r2408Den 2528 32 32 := @join r2408Packed 2408 r2408Den 2528 16 16 7 25 r2408G158 r2408G159
private theorem r2408S2560N32 : Budget r2408Packed 2408 r2408Den 2560 32 42 := @join r2408Packed 2408 r2408Den 2560 16 16 30 12 r2408G160 r2408G161
private theorem r2408S2592N32 : Budget r2408Packed 2408 r2408Den 2592 32 63 := @join r2408Packed 2408 r2408Den 2592 16 16 19 44 r2408G162 r2408G163
private theorem r2408S2624N32 : Budget r2408Packed 2408 r2408Den 2624 32 131 := @join r2408Packed 2408 r2408Den 2624 16 16 88 43 r2408G164 r2408G165
private theorem r2408S2656N32 : Budget r2408Packed 2408 r2408Den 2656 32 211 := @join r2408Packed 2408 r2408Den 2656 16 16 107 104 r2408G166 r2408G167
private theorem r2408S2688N20 : Budget r2408Packed 2408 r2408Den 2688 20 2 := @join r2408Packed 2408 r2408Den 2688 16 4 2 0 r2408G168 r2408G169
private theorem r2408S2304N64 : Budget r2408Packed 2408 r2408Den 2304 64 4 := @join r2408Packed 2408 r2408Den 2304 32 32 2 2 r2408S2304N32 r2408S2336N32
private theorem r2408S2368N64 : Budget r2408Packed 2408 r2408Den 2368 64 44 := @join r2408Packed 2408 r2408Den 2368 32 32 19 25 r2408S2368N32 r2408S2400N32
private theorem r2408S2432N64 : Budget r2408Packed 2408 r2408Den 2432 64 32 := @join r2408Packed 2408 r2408Den 2432 32 32 15 17 r2408S2432N32 r2408S2464N32
private theorem r2408S2496N64 : Budget r2408Packed 2408 r2408Den 2496 64 49 := @join r2408Packed 2408 r2408Den 2496 32 32 17 32 r2408S2496N32 r2408S2528N32
private theorem r2408S2560N64 : Budget r2408Packed 2408 r2408Den 2560 64 105 := @join r2408Packed 2408 r2408Den 2560 32 32 42 63 r2408S2560N32 r2408S2592N32
private theorem r2408S2624N64 : Budget r2408Packed 2408 r2408Den 2624 64 342 := @join r2408Packed 2408 r2408Den 2624 32 32 131 211 r2408S2624N32 r2408S2656N32
private theorem r2408S2304N128 : Budget r2408Packed 2408 r2408Den 2304 128 48 := @join r2408Packed 2408 r2408Den 2304 64 64 4 44 r2408S2304N64 r2408S2368N64
private theorem r2408S2432N128 : Budget r2408Packed 2408 r2408Den 2432 128 81 := @join r2408Packed 2408 r2408Den 2432 64 64 32 49 r2408S2432N64 r2408S2496N64
private theorem r2408S2560N128 : Budget r2408Packed 2408 r2408Den 2560 128 447 := @join r2408Packed 2408 r2408Den 2560 64 64 105 342 r2408S2560N64 r2408S2624N64
private theorem r2408S2304N256 : Budget r2408Packed 2408 r2408Den 2304 256 129 := @join r2408Packed 2408 r2408Den 2304 128 128 48 81 r2408S2304N128 r2408S2432N128
private theorem r2408S2560N148 : Budget r2408Packed 2408 r2408Den 2560 148 449 := @join r2408Packed 2408 r2408Den 2560 128 20 447 2 r2408S2560N128 r2408S2688N20
private theorem r2408S2304N404 : Budget r2408Packed 2408 r2408Den 2304 404 578 := @join r2408Packed 2408 r2408Den 2304 256 148 129 449 r2408S2304N256 r2408S2560N148
theorem r2408Part3 : Budget r2408Packed 2408 r2408Den 2304 404 578 := r2408S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
