import Round2uBatch2606Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2606G144 : Budget r2606Packed 2606 r2606Den 2304 16 1 := by decide +kernel
private theorem r2606G145 : Budget r2606Packed 2606 r2606Den 2320 16 1 := by decide +kernel
private theorem r2606G146 : Budget r2606Packed 2606 r2606Den 2336 16 1 := by decide +kernel
private theorem r2606G147 : Budget r2606Packed 2606 r2606Den 2352 16 1 := by decide +kernel
private theorem r2606G148 : Budget r2606Packed 2606 r2606Den 2368 16 4 := by decide +kernel
private theorem r2606G149 : Budget r2606Packed 2606 r2606Den 2384 16 96 := by decide +kernel
private theorem r2606G150 : Budget r2606Packed 2606 r2606Den 2400 16 118 := by decide +kernel
private theorem r2606G151 : Budget r2606Packed 2606 r2606Den 2416 16 83 := by decide +kernel
private theorem r2606G152 : Budget r2606Packed 2606 r2606Den 2432 16 102 := by decide +kernel
private theorem r2606G153 : Budget r2606Packed 2606 r2606Den 2448 16 101 := by decide +kernel
private theorem r2606G154 : Budget r2606Packed 2606 r2606Den 2464 16 58 := by decide +kernel
private theorem r2606G155 : Budget r2606Packed 2606 r2606Den 2480 16 58 := by decide +kernel
private theorem r2606G156 : Budget r2606Packed 2606 r2606Den 2496 16 85 := by decide +kernel
private theorem r2606G157 : Budget r2606Packed 2606 r2606Den 2512 16 80 := by decide +kernel
private theorem r2606G158 : Budget r2606Packed 2606 r2606Den 2528 16 142 := by decide +kernel
private theorem r2606G159 : Budget r2606Packed 2606 r2606Den 2544 16 117 := by decide +kernel
private theorem r2606G160 : Budget r2606Packed 2606 r2606Den 2560 16 170 := by decide +kernel
private theorem r2606G161 : Budget r2606Packed 2606 r2606Den 2576 16 86 := by decide +kernel
private theorem r2606G162 : Budget r2606Packed 2606 r2606Den 2592 16 238 := by decide +kernel
private theorem r2606G163 : Budget r2606Packed 2606 r2606Den 2608 16 522 := by decide +kernel
private theorem r2606G164 : Budget r2606Packed 2606 r2606Den 2624 16 487 := by decide +kernel
private theorem r2606G165 : Budget r2606Packed 2606 r2606Den 2640 16 390 := by decide +kernel
private theorem r2606G166 : Budget r2606Packed 2606 r2606Den 2656 16 550 := by decide +kernel
private theorem r2606G167 : Budget r2606Packed 2606 r2606Den 2672 16 645 := by decide +kernel
private theorem r2606G168 : Budget r2606Packed 2606 r2606Den 2688 16 18 := by decide +kernel
private theorem r2606G169 : Budget r2606Packed 2606 r2606Den 2704 4 0 := by decide +kernel
private theorem r2606S2304N32 : Budget r2606Packed 2606 r2606Den 2304 32 2 := @join r2606Packed 2606 r2606Den 2304 16 16 1 1 r2606G144 r2606G145
private theorem r2606S2336N32 : Budget r2606Packed 2606 r2606Den 2336 32 2 := @join r2606Packed 2606 r2606Den 2336 16 16 1 1 r2606G146 r2606G147
private theorem r2606S2368N32 : Budget r2606Packed 2606 r2606Den 2368 32 100 := @join r2606Packed 2606 r2606Den 2368 16 16 4 96 r2606G148 r2606G149
private theorem r2606S2400N32 : Budget r2606Packed 2606 r2606Den 2400 32 201 := @join r2606Packed 2606 r2606Den 2400 16 16 118 83 r2606G150 r2606G151
private theorem r2606S2432N32 : Budget r2606Packed 2606 r2606Den 2432 32 203 := @join r2606Packed 2606 r2606Den 2432 16 16 102 101 r2606G152 r2606G153
private theorem r2606S2464N32 : Budget r2606Packed 2606 r2606Den 2464 32 116 := @join r2606Packed 2606 r2606Den 2464 16 16 58 58 r2606G154 r2606G155
private theorem r2606S2496N32 : Budget r2606Packed 2606 r2606Den 2496 32 165 := @join r2606Packed 2606 r2606Den 2496 16 16 85 80 r2606G156 r2606G157
private theorem r2606S2528N32 : Budget r2606Packed 2606 r2606Den 2528 32 259 := @join r2606Packed 2606 r2606Den 2528 16 16 142 117 r2606G158 r2606G159
private theorem r2606S2560N32 : Budget r2606Packed 2606 r2606Den 2560 32 256 := @join r2606Packed 2606 r2606Den 2560 16 16 170 86 r2606G160 r2606G161
private theorem r2606S2592N32 : Budget r2606Packed 2606 r2606Den 2592 32 760 := @join r2606Packed 2606 r2606Den 2592 16 16 238 522 r2606G162 r2606G163
private theorem r2606S2624N32 : Budget r2606Packed 2606 r2606Den 2624 32 877 := @join r2606Packed 2606 r2606Den 2624 16 16 487 390 r2606G164 r2606G165
private theorem r2606S2656N32 : Budget r2606Packed 2606 r2606Den 2656 32 1195 := @join r2606Packed 2606 r2606Den 2656 16 16 550 645 r2606G166 r2606G167
private theorem r2606S2688N20 : Budget r2606Packed 2606 r2606Den 2688 20 18 := @join r2606Packed 2606 r2606Den 2688 16 4 18 0 r2606G168 r2606G169
private theorem r2606S2304N64 : Budget r2606Packed 2606 r2606Den 2304 64 4 := @join r2606Packed 2606 r2606Den 2304 32 32 2 2 r2606S2304N32 r2606S2336N32
private theorem r2606S2368N64 : Budget r2606Packed 2606 r2606Den 2368 64 301 := @join r2606Packed 2606 r2606Den 2368 32 32 100 201 r2606S2368N32 r2606S2400N32
private theorem r2606S2432N64 : Budget r2606Packed 2606 r2606Den 2432 64 319 := @join r2606Packed 2606 r2606Den 2432 32 32 203 116 r2606S2432N32 r2606S2464N32
private theorem r2606S2496N64 : Budget r2606Packed 2606 r2606Den 2496 64 424 := @join r2606Packed 2606 r2606Den 2496 32 32 165 259 r2606S2496N32 r2606S2528N32
private theorem r2606S2560N64 : Budget r2606Packed 2606 r2606Den 2560 64 1016 := @join r2606Packed 2606 r2606Den 2560 32 32 256 760 r2606S2560N32 r2606S2592N32
private theorem r2606S2624N64 : Budget r2606Packed 2606 r2606Den 2624 64 2072 := @join r2606Packed 2606 r2606Den 2624 32 32 877 1195 r2606S2624N32 r2606S2656N32
private theorem r2606S2304N128 : Budget r2606Packed 2606 r2606Den 2304 128 305 := @join r2606Packed 2606 r2606Den 2304 64 64 4 301 r2606S2304N64 r2606S2368N64
private theorem r2606S2432N128 : Budget r2606Packed 2606 r2606Den 2432 128 743 := @join r2606Packed 2606 r2606Den 2432 64 64 319 424 r2606S2432N64 r2606S2496N64
private theorem r2606S2560N128 : Budget r2606Packed 2606 r2606Den 2560 128 3088 := @join r2606Packed 2606 r2606Den 2560 64 64 1016 2072 r2606S2560N64 r2606S2624N64
private theorem r2606S2304N256 : Budget r2606Packed 2606 r2606Den 2304 256 1048 := @join r2606Packed 2606 r2606Den 2304 128 128 305 743 r2606S2304N128 r2606S2432N128
private theorem r2606S2560N148 : Budget r2606Packed 2606 r2606Den 2560 148 3106 := @join r2606Packed 2606 r2606Den 2560 128 20 3088 18 r2606S2560N128 r2606S2688N20
private theorem r2606S2304N404 : Budget r2606Packed 2606 r2606Den 2304 404 4154 := @join r2606Packed 2606 r2606Den 2304 256 148 1048 3106 r2606S2304N256 r2606S2560N148
theorem r2606Part3 : Budget r2606Packed 2606 r2606Den 2304 404 4154 := r2606S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
