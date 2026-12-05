import Round2uBatch2490Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2490G144 : Budget r2490Packed 2490 r2490Den 2304 16 1 := by decide +kernel
private theorem r2490G145 : Budget r2490Packed 2490 r2490Den 2320 16 1 := by decide +kernel
private theorem r2490G146 : Budget r2490Packed 2490 r2490Den 2336 16 1 := by decide +kernel
private theorem r2490G147 : Budget r2490Packed 2490 r2490Den 2352 16 1 := by decide +kernel
private theorem r2490G148 : Budget r2490Packed 2490 r2490Den 2368 16 5 := by decide +kernel
private theorem r2490G149 : Budget r2490Packed 2490 r2490Den 2384 16 251 := by decide +kernel
private theorem r2490G150 : Budget r2490Packed 2490 r2490Den 2400 16 125 := by decide +kernel
private theorem r2490G151 : Budget r2490Packed 2490 r2490Den 2416 16 167 := by decide +kernel
private theorem r2490G152 : Budget r2490Packed 2490 r2490Den 2432 16 172 := by decide +kernel
private theorem r2490G153 : Budget r2490Packed 2490 r2490Den 2448 16 99 := by decide +kernel
private theorem r2490G154 : Budget r2490Packed 2490 r2490Den 2464 16 93 := by decide +kernel
private theorem r2490G155 : Budget r2490Packed 2490 r2490Den 2480 16 42 := by decide +kernel
private theorem r2490G156 : Budget r2490Packed 2490 r2490Den 2496 16 113 := by decide +kernel
private theorem r2490G157 : Budget r2490Packed 2490 r2490Den 2512 16 99 := by decide +kernel
private theorem r2490G158 : Budget r2490Packed 2490 r2490Den 2528 16 81 := by decide +kernel
private theorem r2490G159 : Budget r2490Packed 2490 r2490Den 2544 16 243 := by decide +kernel
private theorem r2490G160 : Budget r2490Packed 2490 r2490Den 2560 16 172 := by decide +kernel
private theorem r2490G161 : Budget r2490Packed 2490 r2490Den 2576 16 376 := by decide +kernel
private theorem r2490G162 : Budget r2490Packed 2490 r2490Den 2592 16 187 := by decide +kernel
private theorem r2490G163 : Budget r2490Packed 2490 r2490Den 2608 16 259 := by decide +kernel
private theorem r2490G164 : Budget r2490Packed 2490 r2490Den 2624 16 293 := by decide +kernel
private theorem r2490G165 : Budget r2490Packed 2490 r2490Den 2640 16 1237 := by decide +kernel
private theorem r2490G166 : Budget r2490Packed 2490 r2490Den 2656 16 578 := by decide +kernel
private theorem r2490G167 : Budget r2490Packed 2490 r2490Den 2672 16 968 := by decide +kernel
private theorem r2490G168 : Budget r2490Packed 2490 r2490Den 2688 16 19 := by decide +kernel
private theorem r2490G169 : Budget r2490Packed 2490 r2490Den 2704 4 0 := by decide +kernel
private theorem r2490S2304N32 : Budget r2490Packed 2490 r2490Den 2304 32 2 := @join r2490Packed 2490 r2490Den 2304 16 16 1 1 r2490G144 r2490G145
private theorem r2490S2336N32 : Budget r2490Packed 2490 r2490Den 2336 32 2 := @join r2490Packed 2490 r2490Den 2336 16 16 1 1 r2490G146 r2490G147
private theorem r2490S2368N32 : Budget r2490Packed 2490 r2490Den 2368 32 256 := @join r2490Packed 2490 r2490Den 2368 16 16 5 251 r2490G148 r2490G149
private theorem r2490S2400N32 : Budget r2490Packed 2490 r2490Den 2400 32 292 := @join r2490Packed 2490 r2490Den 2400 16 16 125 167 r2490G150 r2490G151
private theorem r2490S2432N32 : Budget r2490Packed 2490 r2490Den 2432 32 271 := @join r2490Packed 2490 r2490Den 2432 16 16 172 99 r2490G152 r2490G153
private theorem r2490S2464N32 : Budget r2490Packed 2490 r2490Den 2464 32 135 := @join r2490Packed 2490 r2490Den 2464 16 16 93 42 r2490G154 r2490G155
private theorem r2490S2496N32 : Budget r2490Packed 2490 r2490Den 2496 32 212 := @join r2490Packed 2490 r2490Den 2496 16 16 113 99 r2490G156 r2490G157
private theorem r2490S2528N32 : Budget r2490Packed 2490 r2490Den 2528 32 324 := @join r2490Packed 2490 r2490Den 2528 16 16 81 243 r2490G158 r2490G159
private theorem r2490S2560N32 : Budget r2490Packed 2490 r2490Den 2560 32 548 := @join r2490Packed 2490 r2490Den 2560 16 16 172 376 r2490G160 r2490G161
private theorem r2490S2592N32 : Budget r2490Packed 2490 r2490Den 2592 32 446 := @join r2490Packed 2490 r2490Den 2592 16 16 187 259 r2490G162 r2490G163
private theorem r2490S2624N32 : Budget r2490Packed 2490 r2490Den 2624 32 1530 := @join r2490Packed 2490 r2490Den 2624 16 16 293 1237 r2490G164 r2490G165
private theorem r2490S2656N32 : Budget r2490Packed 2490 r2490Den 2656 32 1546 := @join r2490Packed 2490 r2490Den 2656 16 16 578 968 r2490G166 r2490G167
private theorem r2490S2688N20 : Budget r2490Packed 2490 r2490Den 2688 20 19 := @join r2490Packed 2490 r2490Den 2688 16 4 19 0 r2490G168 r2490G169
private theorem r2490S2304N64 : Budget r2490Packed 2490 r2490Den 2304 64 4 := @join r2490Packed 2490 r2490Den 2304 32 32 2 2 r2490S2304N32 r2490S2336N32
private theorem r2490S2368N64 : Budget r2490Packed 2490 r2490Den 2368 64 548 := @join r2490Packed 2490 r2490Den 2368 32 32 256 292 r2490S2368N32 r2490S2400N32
private theorem r2490S2432N64 : Budget r2490Packed 2490 r2490Den 2432 64 406 := @join r2490Packed 2490 r2490Den 2432 32 32 271 135 r2490S2432N32 r2490S2464N32
private theorem r2490S2496N64 : Budget r2490Packed 2490 r2490Den 2496 64 536 := @join r2490Packed 2490 r2490Den 2496 32 32 212 324 r2490S2496N32 r2490S2528N32
private theorem r2490S2560N64 : Budget r2490Packed 2490 r2490Den 2560 64 994 := @join r2490Packed 2490 r2490Den 2560 32 32 548 446 r2490S2560N32 r2490S2592N32
private theorem r2490S2624N64 : Budget r2490Packed 2490 r2490Den 2624 64 3076 := @join r2490Packed 2490 r2490Den 2624 32 32 1530 1546 r2490S2624N32 r2490S2656N32
private theorem r2490S2304N128 : Budget r2490Packed 2490 r2490Den 2304 128 552 := @join r2490Packed 2490 r2490Den 2304 64 64 4 548 r2490S2304N64 r2490S2368N64
private theorem r2490S2432N128 : Budget r2490Packed 2490 r2490Den 2432 128 942 := @join r2490Packed 2490 r2490Den 2432 64 64 406 536 r2490S2432N64 r2490S2496N64
private theorem r2490S2560N128 : Budget r2490Packed 2490 r2490Den 2560 128 4070 := @join r2490Packed 2490 r2490Den 2560 64 64 994 3076 r2490S2560N64 r2490S2624N64
private theorem r2490S2304N256 : Budget r2490Packed 2490 r2490Den 2304 256 1494 := @join r2490Packed 2490 r2490Den 2304 128 128 552 942 r2490S2304N128 r2490S2432N128
private theorem r2490S2560N148 : Budget r2490Packed 2490 r2490Den 2560 148 4089 := @join r2490Packed 2490 r2490Den 2560 128 20 4070 19 r2490S2560N128 r2490S2688N20
private theorem r2490S2304N404 : Budget r2490Packed 2490 r2490Den 2304 404 5583 := @join r2490Packed 2490 r2490Den 2304 256 148 1494 4089 r2490S2304N256 r2490S2560N148
theorem r2490Part3 : Budget r2490Packed 2490 r2490Den 2304 404 5583 := r2490S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
