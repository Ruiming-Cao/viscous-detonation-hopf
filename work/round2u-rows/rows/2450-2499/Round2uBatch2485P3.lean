import Round2uBatch2485Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2485G144 : Budget r2485Packed 2485 r2485Den 2304 16 1 := by decide +kernel
private theorem r2485G145 : Budget r2485Packed 2485 r2485Den 2320 16 1 := by decide +kernel
private theorem r2485G146 : Budget r2485Packed 2485 r2485Den 2336 16 1 := by decide +kernel
private theorem r2485G147 : Budget r2485Packed 2485 r2485Den 2352 16 1 := by decide +kernel
private theorem r2485G148 : Budget r2485Packed 2485 r2485Den 2368 16 3 := by decide +kernel
private theorem r2485G149 : Budget r2485Packed 2485 r2485Den 2384 16 135 := by decide +kernel
private theorem r2485G150 : Budget r2485Packed 2485 r2485Den 2400 16 79 := by decide +kernel
private theorem r2485G151 : Budget r2485Packed 2485 r2485Den 2416 16 88 := by decide +kernel
private theorem r2485G152 : Budget r2485Packed 2485 r2485Den 2432 16 84 := by decide +kernel
private theorem r2485G153 : Budget r2485Packed 2485 r2485Den 2448 16 38 := by decide +kernel
private theorem r2485G154 : Budget r2485Packed 2485 r2485Den 2464 16 63 := by decide +kernel
private theorem r2485G155 : Budget r2485Packed 2485 r2485Den 2480 16 87 := by decide +kernel
private theorem r2485G156 : Budget r2485Packed 2485 r2485Den 2496 16 56 := by decide +kernel
private theorem r2485G157 : Budget r2485Packed 2485 r2485Den 2512 16 84 := by decide +kernel
private theorem r2485G158 : Budget r2485Packed 2485 r2485Den 2528 16 74 := by decide +kernel
private theorem r2485G159 : Budget r2485Packed 2485 r2485Den 2544 16 134 := by decide +kernel
private theorem r2485G160 : Budget r2485Packed 2485 r2485Den 2560 16 176 := by decide +kernel
private theorem r2485G161 : Budget r2485Packed 2485 r2485Den 2576 16 201 := by decide +kernel
private theorem r2485G162 : Budget r2485Packed 2485 r2485Den 2592 16 206 := by decide +kernel
private theorem r2485G163 : Budget r2485Packed 2485 r2485Den 2608 16 139 := by decide +kernel
private theorem r2485G164 : Budget r2485Packed 2485 r2485Den 2624 16 405 := by decide +kernel
private theorem r2485G165 : Budget r2485Packed 2485 r2485Den 2640 16 470 := by decide +kernel
private theorem r2485G166 : Budget r2485Packed 2485 r2485Den 2656 16 410 := by decide +kernel
private theorem r2485G167 : Budget r2485Packed 2485 r2485Den 2672 16 567 := by decide +kernel
private theorem r2485G168 : Budget r2485Packed 2485 r2485Den 2688 16 19 := by decide +kernel
private theorem r2485G169 : Budget r2485Packed 2485 r2485Den 2704 4 0 := by decide +kernel
private theorem r2485S2304N32 : Budget r2485Packed 2485 r2485Den 2304 32 2 := @join r2485Packed 2485 r2485Den 2304 16 16 1 1 r2485G144 r2485G145
private theorem r2485S2336N32 : Budget r2485Packed 2485 r2485Den 2336 32 2 := @join r2485Packed 2485 r2485Den 2336 16 16 1 1 r2485G146 r2485G147
private theorem r2485S2368N32 : Budget r2485Packed 2485 r2485Den 2368 32 138 := @join r2485Packed 2485 r2485Den 2368 16 16 3 135 r2485G148 r2485G149
private theorem r2485S2400N32 : Budget r2485Packed 2485 r2485Den 2400 32 167 := @join r2485Packed 2485 r2485Den 2400 16 16 79 88 r2485G150 r2485G151
private theorem r2485S2432N32 : Budget r2485Packed 2485 r2485Den 2432 32 122 := @join r2485Packed 2485 r2485Den 2432 16 16 84 38 r2485G152 r2485G153
private theorem r2485S2464N32 : Budget r2485Packed 2485 r2485Den 2464 32 150 := @join r2485Packed 2485 r2485Den 2464 16 16 63 87 r2485G154 r2485G155
private theorem r2485S2496N32 : Budget r2485Packed 2485 r2485Den 2496 32 140 := @join r2485Packed 2485 r2485Den 2496 16 16 56 84 r2485G156 r2485G157
private theorem r2485S2528N32 : Budget r2485Packed 2485 r2485Den 2528 32 208 := @join r2485Packed 2485 r2485Den 2528 16 16 74 134 r2485G158 r2485G159
private theorem r2485S2560N32 : Budget r2485Packed 2485 r2485Den 2560 32 377 := @join r2485Packed 2485 r2485Den 2560 16 16 176 201 r2485G160 r2485G161
private theorem r2485S2592N32 : Budget r2485Packed 2485 r2485Den 2592 32 345 := @join r2485Packed 2485 r2485Den 2592 16 16 206 139 r2485G162 r2485G163
private theorem r2485S2624N32 : Budget r2485Packed 2485 r2485Den 2624 32 875 := @join r2485Packed 2485 r2485Den 2624 16 16 405 470 r2485G164 r2485G165
private theorem r2485S2656N32 : Budget r2485Packed 2485 r2485Den 2656 32 977 := @join r2485Packed 2485 r2485Den 2656 16 16 410 567 r2485G166 r2485G167
private theorem r2485S2688N20 : Budget r2485Packed 2485 r2485Den 2688 20 19 := @join r2485Packed 2485 r2485Den 2688 16 4 19 0 r2485G168 r2485G169
private theorem r2485S2304N64 : Budget r2485Packed 2485 r2485Den 2304 64 4 := @join r2485Packed 2485 r2485Den 2304 32 32 2 2 r2485S2304N32 r2485S2336N32
private theorem r2485S2368N64 : Budget r2485Packed 2485 r2485Den 2368 64 305 := @join r2485Packed 2485 r2485Den 2368 32 32 138 167 r2485S2368N32 r2485S2400N32
private theorem r2485S2432N64 : Budget r2485Packed 2485 r2485Den 2432 64 272 := @join r2485Packed 2485 r2485Den 2432 32 32 122 150 r2485S2432N32 r2485S2464N32
private theorem r2485S2496N64 : Budget r2485Packed 2485 r2485Den 2496 64 348 := @join r2485Packed 2485 r2485Den 2496 32 32 140 208 r2485S2496N32 r2485S2528N32
private theorem r2485S2560N64 : Budget r2485Packed 2485 r2485Den 2560 64 722 := @join r2485Packed 2485 r2485Den 2560 32 32 377 345 r2485S2560N32 r2485S2592N32
private theorem r2485S2624N64 : Budget r2485Packed 2485 r2485Den 2624 64 1852 := @join r2485Packed 2485 r2485Den 2624 32 32 875 977 r2485S2624N32 r2485S2656N32
private theorem r2485S2304N128 : Budget r2485Packed 2485 r2485Den 2304 128 309 := @join r2485Packed 2485 r2485Den 2304 64 64 4 305 r2485S2304N64 r2485S2368N64
private theorem r2485S2432N128 : Budget r2485Packed 2485 r2485Den 2432 128 620 := @join r2485Packed 2485 r2485Den 2432 64 64 272 348 r2485S2432N64 r2485S2496N64
private theorem r2485S2560N128 : Budget r2485Packed 2485 r2485Den 2560 128 2574 := @join r2485Packed 2485 r2485Den 2560 64 64 722 1852 r2485S2560N64 r2485S2624N64
private theorem r2485S2304N256 : Budget r2485Packed 2485 r2485Den 2304 256 929 := @join r2485Packed 2485 r2485Den 2304 128 128 309 620 r2485S2304N128 r2485S2432N128
private theorem r2485S2560N148 : Budget r2485Packed 2485 r2485Den 2560 148 2593 := @join r2485Packed 2485 r2485Den 2560 128 20 2574 19 r2485S2560N128 r2485S2688N20
private theorem r2485S2304N404 : Budget r2485Packed 2485 r2485Den 2304 404 3522 := @join r2485Packed 2485 r2485Den 2304 256 148 929 2593 r2485S2304N256 r2485S2560N148
theorem r2485Part3 : Budget r2485Packed 2485 r2485Den 2304 404 3522 := r2485S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
