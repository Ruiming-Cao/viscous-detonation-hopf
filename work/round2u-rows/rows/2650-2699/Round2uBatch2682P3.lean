import Round2uBatch2682Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2682G144 : Budget r2682Packed 2682 r2682Den 2304 16 1 := by decide +kernel
private theorem r2682G145 : Budget r2682Packed 2682 r2682Den 2320 16 1 := by decide +kernel
private theorem r2682G146 : Budget r2682Packed 2682 r2682Den 2336 16 1 := by decide +kernel
private theorem r2682G147 : Budget r2682Packed 2682 r2682Den 2352 16 1 := by decide +kernel
private theorem r2682G148 : Budget r2682Packed 2682 r2682Den 2368 16 3 := by decide +kernel
private theorem r2682G149 : Budget r2682Packed 2682 r2682Den 2384 16 99 := by decide +kernel
private theorem r2682G150 : Budget r2682Packed 2682 r2682Den 2400 16 105 := by decide +kernel
private theorem r2682G151 : Budget r2682Packed 2682 r2682Den 2416 16 63 := by decide +kernel
private theorem r2682G152 : Budget r2682Packed 2682 r2682Den 2432 16 43 := by decide +kernel
private theorem r2682G153 : Budget r2682Packed 2682 r2682Den 2448 16 35 := by decide +kernel
private theorem r2682G154 : Budget r2682Packed 2682 r2682Den 2464 16 32 := by decide +kernel
private theorem r2682G155 : Budget r2682Packed 2682 r2682Den 2480 16 36 := by decide +kernel
private theorem r2682G156 : Budget r2682Packed 2682 r2682Den 2496 16 58 := by decide +kernel
private theorem r2682G157 : Budget r2682Packed 2682 r2682Den 2512 16 38 := by decide +kernel
private theorem r2682G158 : Budget r2682Packed 2682 r2682Den 2528 16 83 := by decide +kernel
private theorem r2682G159 : Budget r2682Packed 2682 r2682Den 2544 16 77 := by decide +kernel
private theorem r2682G160 : Budget r2682Packed 2682 r2682Den 2560 16 72 := by decide +kernel
private theorem r2682G161 : Budget r2682Packed 2682 r2682Den 2576 16 158 := by decide +kernel
private theorem r2682G162 : Budget r2682Packed 2682 r2682Den 2592 16 95 := by decide +kernel
private theorem r2682G163 : Budget r2682Packed 2682 r2682Den 2608 16 210 := by decide +kernel
private theorem r2682G164 : Budget r2682Packed 2682 r2682Den 2624 16 126 := by decide +kernel
private theorem r2682G165 : Budget r2682Packed 2682 r2682Den 2640 16 222 := by decide +kernel
private theorem r2682G166 : Budget r2682Packed 2682 r2682Den 2656 16 576 := by decide +kernel
private theorem r2682G167 : Budget r2682Packed 2682 r2682Den 2672 16 267 := by decide +kernel
private theorem r2682G168 : Budget r2682Packed 2682 r2682Den 2688 16 8 := by decide +kernel
private theorem r2682G169 : Budget r2682Packed 2682 r2682Den 2704 4 0 := by decide +kernel
private theorem r2682S2304N32 : Budget r2682Packed 2682 r2682Den 2304 32 2 := @join r2682Packed 2682 r2682Den 2304 16 16 1 1 r2682G144 r2682G145
private theorem r2682S2336N32 : Budget r2682Packed 2682 r2682Den 2336 32 2 := @join r2682Packed 2682 r2682Den 2336 16 16 1 1 r2682G146 r2682G147
private theorem r2682S2368N32 : Budget r2682Packed 2682 r2682Den 2368 32 102 := @join r2682Packed 2682 r2682Den 2368 16 16 3 99 r2682G148 r2682G149
private theorem r2682S2400N32 : Budget r2682Packed 2682 r2682Den 2400 32 168 := @join r2682Packed 2682 r2682Den 2400 16 16 105 63 r2682G150 r2682G151
private theorem r2682S2432N32 : Budget r2682Packed 2682 r2682Den 2432 32 78 := @join r2682Packed 2682 r2682Den 2432 16 16 43 35 r2682G152 r2682G153
private theorem r2682S2464N32 : Budget r2682Packed 2682 r2682Den 2464 32 68 := @join r2682Packed 2682 r2682Den 2464 16 16 32 36 r2682G154 r2682G155
private theorem r2682S2496N32 : Budget r2682Packed 2682 r2682Den 2496 32 96 := @join r2682Packed 2682 r2682Den 2496 16 16 58 38 r2682G156 r2682G157
private theorem r2682S2528N32 : Budget r2682Packed 2682 r2682Den 2528 32 160 := @join r2682Packed 2682 r2682Den 2528 16 16 83 77 r2682G158 r2682G159
private theorem r2682S2560N32 : Budget r2682Packed 2682 r2682Den 2560 32 230 := @join r2682Packed 2682 r2682Den 2560 16 16 72 158 r2682G160 r2682G161
private theorem r2682S2592N32 : Budget r2682Packed 2682 r2682Den 2592 32 305 := @join r2682Packed 2682 r2682Den 2592 16 16 95 210 r2682G162 r2682G163
private theorem r2682S2624N32 : Budget r2682Packed 2682 r2682Den 2624 32 348 := @join r2682Packed 2682 r2682Den 2624 16 16 126 222 r2682G164 r2682G165
private theorem r2682S2656N32 : Budget r2682Packed 2682 r2682Den 2656 32 843 := @join r2682Packed 2682 r2682Den 2656 16 16 576 267 r2682G166 r2682G167
private theorem r2682S2688N20 : Budget r2682Packed 2682 r2682Den 2688 20 8 := @join r2682Packed 2682 r2682Den 2688 16 4 8 0 r2682G168 r2682G169
private theorem r2682S2304N64 : Budget r2682Packed 2682 r2682Den 2304 64 4 := @join r2682Packed 2682 r2682Den 2304 32 32 2 2 r2682S2304N32 r2682S2336N32
private theorem r2682S2368N64 : Budget r2682Packed 2682 r2682Den 2368 64 270 := @join r2682Packed 2682 r2682Den 2368 32 32 102 168 r2682S2368N32 r2682S2400N32
private theorem r2682S2432N64 : Budget r2682Packed 2682 r2682Den 2432 64 146 := @join r2682Packed 2682 r2682Den 2432 32 32 78 68 r2682S2432N32 r2682S2464N32
private theorem r2682S2496N64 : Budget r2682Packed 2682 r2682Den 2496 64 256 := @join r2682Packed 2682 r2682Den 2496 32 32 96 160 r2682S2496N32 r2682S2528N32
private theorem r2682S2560N64 : Budget r2682Packed 2682 r2682Den 2560 64 535 := @join r2682Packed 2682 r2682Den 2560 32 32 230 305 r2682S2560N32 r2682S2592N32
private theorem r2682S2624N64 : Budget r2682Packed 2682 r2682Den 2624 64 1191 := @join r2682Packed 2682 r2682Den 2624 32 32 348 843 r2682S2624N32 r2682S2656N32
private theorem r2682S2304N128 : Budget r2682Packed 2682 r2682Den 2304 128 274 := @join r2682Packed 2682 r2682Den 2304 64 64 4 270 r2682S2304N64 r2682S2368N64
private theorem r2682S2432N128 : Budget r2682Packed 2682 r2682Den 2432 128 402 := @join r2682Packed 2682 r2682Den 2432 64 64 146 256 r2682S2432N64 r2682S2496N64
private theorem r2682S2560N128 : Budget r2682Packed 2682 r2682Den 2560 128 1726 := @join r2682Packed 2682 r2682Den 2560 64 64 535 1191 r2682S2560N64 r2682S2624N64
private theorem r2682S2304N256 : Budget r2682Packed 2682 r2682Den 2304 256 676 := @join r2682Packed 2682 r2682Den 2304 128 128 274 402 r2682S2304N128 r2682S2432N128
private theorem r2682S2560N148 : Budget r2682Packed 2682 r2682Den 2560 148 1734 := @join r2682Packed 2682 r2682Den 2560 128 20 1726 8 r2682S2560N128 r2682S2688N20
private theorem r2682S2304N404 : Budget r2682Packed 2682 r2682Den 2304 404 2410 := @join r2682Packed 2682 r2682Den 2304 256 148 676 1734 r2682S2304N256 r2682S2560N148
theorem r2682Part3 : Budget r2682Packed 2682 r2682Den 2304 404 2410 := r2682S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
