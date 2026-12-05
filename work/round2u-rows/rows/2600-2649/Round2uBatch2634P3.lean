import Round2uBatch2634Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2634G144 : Budget r2634Packed 2634 r2634Den 2304 16 1 := by decide +kernel
private theorem r2634G145 : Budget r2634Packed 2634 r2634Den 2320 16 1 := by decide +kernel
private theorem r2634G146 : Budget r2634Packed 2634 r2634Den 2336 16 1 := by decide +kernel
private theorem r2634G147 : Budget r2634Packed 2634 r2634Den 2352 16 1 := by decide +kernel
private theorem r2634G148 : Budget r2634Packed 2634 r2634Den 2368 16 2 := by decide +kernel
private theorem r2634G149 : Budget r2634Packed 2634 r2634Den 2384 16 189 := by decide +kernel
private theorem r2634G150 : Budget r2634Packed 2634 r2634Den 2400 16 83 := by decide +kernel
private theorem r2634G151 : Budget r2634Packed 2634 r2634Den 2416 16 72 := by decide +kernel
private theorem r2634G152 : Budget r2634Packed 2634 r2634Den 2432 16 65 := by decide +kernel
private theorem r2634G153 : Budget r2634Packed 2634 r2634Den 2448 16 51 := by decide +kernel
private theorem r2634G154 : Budget r2634Packed 2634 r2634Den 2464 16 32 := by decide +kernel
private theorem r2634G155 : Budget r2634Packed 2634 r2634Den 2480 16 32 := by decide +kernel
private theorem r2634G156 : Budget r2634Packed 2634 r2634Den 2496 16 61 := by decide +kernel
private theorem r2634G157 : Budget r2634Packed 2634 r2634Den 2512 16 79 := by decide +kernel
private theorem r2634G158 : Budget r2634Packed 2634 r2634Den 2528 16 34 := by decide +kernel
private theorem r2634G159 : Budget r2634Packed 2634 r2634Den 2544 16 104 := by decide +kernel
private theorem r2634G160 : Budget r2634Packed 2634 r2634Den 2560 16 122 := by decide +kernel
private theorem r2634G161 : Budget r2634Packed 2634 r2634Den 2576 16 218 := by decide +kernel
private theorem r2634G162 : Budget r2634Packed 2634 r2634Den 2592 16 223 := by decide +kernel
private theorem r2634G163 : Budget r2634Packed 2634 r2634Den 2608 16 251 := by decide +kernel
private theorem r2634G164 : Budget r2634Packed 2634 r2634Den 2624 16 242 := by decide +kernel
private theorem r2634G165 : Budget r2634Packed 2634 r2634Den 2640 16 357 := by decide +kernel
private theorem r2634G166 : Budget r2634Packed 2634 r2634Den 2656 16 548 := by decide +kernel
private theorem r2634G167 : Budget r2634Packed 2634 r2634Den 2672 16 355 := by decide +kernel
private theorem r2634G168 : Budget r2634Packed 2634 r2634Den 2688 16 8 := by decide +kernel
private theorem r2634G169 : Budget r2634Packed 2634 r2634Den 2704 4 0 := by decide +kernel
private theorem r2634S2304N32 : Budget r2634Packed 2634 r2634Den 2304 32 2 := @join r2634Packed 2634 r2634Den 2304 16 16 1 1 r2634G144 r2634G145
private theorem r2634S2336N32 : Budget r2634Packed 2634 r2634Den 2336 32 2 := @join r2634Packed 2634 r2634Den 2336 16 16 1 1 r2634G146 r2634G147
private theorem r2634S2368N32 : Budget r2634Packed 2634 r2634Den 2368 32 191 := @join r2634Packed 2634 r2634Den 2368 16 16 2 189 r2634G148 r2634G149
private theorem r2634S2400N32 : Budget r2634Packed 2634 r2634Den 2400 32 155 := @join r2634Packed 2634 r2634Den 2400 16 16 83 72 r2634G150 r2634G151
private theorem r2634S2432N32 : Budget r2634Packed 2634 r2634Den 2432 32 116 := @join r2634Packed 2634 r2634Den 2432 16 16 65 51 r2634G152 r2634G153
private theorem r2634S2464N32 : Budget r2634Packed 2634 r2634Den 2464 32 64 := @join r2634Packed 2634 r2634Den 2464 16 16 32 32 r2634G154 r2634G155
private theorem r2634S2496N32 : Budget r2634Packed 2634 r2634Den 2496 32 140 := @join r2634Packed 2634 r2634Den 2496 16 16 61 79 r2634G156 r2634G157
private theorem r2634S2528N32 : Budget r2634Packed 2634 r2634Den 2528 32 138 := @join r2634Packed 2634 r2634Den 2528 16 16 34 104 r2634G158 r2634G159
private theorem r2634S2560N32 : Budget r2634Packed 2634 r2634Den 2560 32 340 := @join r2634Packed 2634 r2634Den 2560 16 16 122 218 r2634G160 r2634G161
private theorem r2634S2592N32 : Budget r2634Packed 2634 r2634Den 2592 32 474 := @join r2634Packed 2634 r2634Den 2592 16 16 223 251 r2634G162 r2634G163
private theorem r2634S2624N32 : Budget r2634Packed 2634 r2634Den 2624 32 599 := @join r2634Packed 2634 r2634Den 2624 16 16 242 357 r2634G164 r2634G165
private theorem r2634S2656N32 : Budget r2634Packed 2634 r2634Den 2656 32 903 := @join r2634Packed 2634 r2634Den 2656 16 16 548 355 r2634G166 r2634G167
private theorem r2634S2688N20 : Budget r2634Packed 2634 r2634Den 2688 20 8 := @join r2634Packed 2634 r2634Den 2688 16 4 8 0 r2634G168 r2634G169
private theorem r2634S2304N64 : Budget r2634Packed 2634 r2634Den 2304 64 4 := @join r2634Packed 2634 r2634Den 2304 32 32 2 2 r2634S2304N32 r2634S2336N32
private theorem r2634S2368N64 : Budget r2634Packed 2634 r2634Den 2368 64 346 := @join r2634Packed 2634 r2634Den 2368 32 32 191 155 r2634S2368N32 r2634S2400N32
private theorem r2634S2432N64 : Budget r2634Packed 2634 r2634Den 2432 64 180 := @join r2634Packed 2634 r2634Den 2432 32 32 116 64 r2634S2432N32 r2634S2464N32
private theorem r2634S2496N64 : Budget r2634Packed 2634 r2634Den 2496 64 278 := @join r2634Packed 2634 r2634Den 2496 32 32 140 138 r2634S2496N32 r2634S2528N32
private theorem r2634S2560N64 : Budget r2634Packed 2634 r2634Den 2560 64 814 := @join r2634Packed 2634 r2634Den 2560 32 32 340 474 r2634S2560N32 r2634S2592N32
private theorem r2634S2624N64 : Budget r2634Packed 2634 r2634Den 2624 64 1502 := @join r2634Packed 2634 r2634Den 2624 32 32 599 903 r2634S2624N32 r2634S2656N32
private theorem r2634S2304N128 : Budget r2634Packed 2634 r2634Den 2304 128 350 := @join r2634Packed 2634 r2634Den 2304 64 64 4 346 r2634S2304N64 r2634S2368N64
private theorem r2634S2432N128 : Budget r2634Packed 2634 r2634Den 2432 128 458 := @join r2634Packed 2634 r2634Den 2432 64 64 180 278 r2634S2432N64 r2634S2496N64
private theorem r2634S2560N128 : Budget r2634Packed 2634 r2634Den 2560 128 2316 := @join r2634Packed 2634 r2634Den 2560 64 64 814 1502 r2634S2560N64 r2634S2624N64
private theorem r2634S2304N256 : Budget r2634Packed 2634 r2634Den 2304 256 808 := @join r2634Packed 2634 r2634Den 2304 128 128 350 458 r2634S2304N128 r2634S2432N128
private theorem r2634S2560N148 : Budget r2634Packed 2634 r2634Den 2560 148 2324 := @join r2634Packed 2634 r2634Den 2560 128 20 2316 8 r2634S2560N128 r2634S2688N20
private theorem r2634S2304N404 : Budget r2634Packed 2634 r2634Den 2304 404 3132 := @join r2634Packed 2634 r2634Den 2304 256 148 808 2324 r2634S2304N256 r2634S2560N148
theorem r2634Part3 : Budget r2634Packed 2634 r2634Den 2304 404 3132 := r2634S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
