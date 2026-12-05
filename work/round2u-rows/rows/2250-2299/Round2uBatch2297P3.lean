import Round2uBatch2297Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2297G144 : Budget r2297Packed 2297 r2297Den 2304 16 20 := by decide +kernel
private theorem r2297G145 : Budget r2297Packed 2297 r2297Den 2320 16 18 := by decide +kernel
private theorem r2297G146 : Budget r2297Packed 2297 r2297Den 2336 16 13 := by decide +kernel
private theorem r2297G147 : Budget r2297Packed 2297 r2297Den 2352 16 6 := by decide +kernel
private theorem r2297G148 : Budget r2297Packed 2297 r2297Den 2368 16 4 := by decide +kernel
private theorem r2297G149 : Budget r2297Packed 2297 r2297Den 2384 16 3 := by decide +kernel
private theorem r2297G150 : Budget r2297Packed 2297 r2297Den 2400 16 3 := by decide +kernel
private theorem r2297G151 : Budget r2297Packed 2297 r2297Den 2416 16 2 := by decide +kernel
private theorem r2297G152 : Budget r2297Packed 2297 r2297Den 2432 16 3 := by decide +kernel
private theorem r2297G153 : Budget r2297Packed 2297 r2297Den 2448 16 2 := by decide +kernel
private theorem r2297G154 : Budget r2297Packed 2297 r2297Den 2464 16 2 := by decide +kernel
private theorem r2297G155 : Budget r2297Packed 2297 r2297Den 2480 16 2 := by decide +kernel
private theorem r2297G156 : Budget r2297Packed 2297 r2297Den 2496 16 2 := by decide +kernel
private theorem r2297G157 : Budget r2297Packed 2297 r2297Den 2512 16 2 := by decide +kernel
private theorem r2297G158 : Budget r2297Packed 2297 r2297Den 2528 16 2 := by decide +kernel
private theorem r2297G159 : Budget r2297Packed 2297 r2297Den 2544 16 3 := by decide +kernel
private theorem r2297G160 : Budget r2297Packed 2297 r2297Den 2560 16 4 := by decide +kernel
private theorem r2297G161 : Budget r2297Packed 2297 r2297Den 2576 16 7 := by decide +kernel
private theorem r2297G162 : Budget r2297Packed 2297 r2297Den 2592 16 4 := by decide +kernel
private theorem r2297G163 : Budget r2297Packed 2297 r2297Den 2608 16 7 := by decide +kernel
private theorem r2297G164 : Budget r2297Packed 2297 r2297Den 2624 16 8 := by decide +kernel
private theorem r2297G165 : Budget r2297Packed 2297 r2297Den 2640 16 10 := by decide +kernel
private theorem r2297G166 : Budget r2297Packed 2297 r2297Den 2656 16 10 := by decide +kernel
private theorem r2297G167 : Budget r2297Packed 2297 r2297Den 2672 16 15 := by decide +kernel
private theorem r2297G168 : Budget r2297Packed 2297 r2297Den 2688 16 1 := by decide +kernel
private theorem r2297G169 : Budget r2297Packed 2297 r2297Den 2704 4 0 := by decide +kernel
private theorem r2297S2304N32 : Budget r2297Packed 2297 r2297Den 2304 32 38 := @join r2297Packed 2297 r2297Den 2304 16 16 20 18 r2297G144 r2297G145
private theorem r2297S2336N32 : Budget r2297Packed 2297 r2297Den 2336 32 19 := @join r2297Packed 2297 r2297Den 2336 16 16 13 6 r2297G146 r2297G147
private theorem r2297S2368N32 : Budget r2297Packed 2297 r2297Den 2368 32 7 := @join r2297Packed 2297 r2297Den 2368 16 16 4 3 r2297G148 r2297G149
private theorem r2297S2400N32 : Budget r2297Packed 2297 r2297Den 2400 32 5 := @join r2297Packed 2297 r2297Den 2400 16 16 3 2 r2297G150 r2297G151
private theorem r2297S2432N32 : Budget r2297Packed 2297 r2297Den 2432 32 5 := @join r2297Packed 2297 r2297Den 2432 16 16 3 2 r2297G152 r2297G153
private theorem r2297S2464N32 : Budget r2297Packed 2297 r2297Den 2464 32 4 := @join r2297Packed 2297 r2297Den 2464 16 16 2 2 r2297G154 r2297G155
private theorem r2297S2496N32 : Budget r2297Packed 2297 r2297Den 2496 32 4 := @join r2297Packed 2297 r2297Den 2496 16 16 2 2 r2297G156 r2297G157
private theorem r2297S2528N32 : Budget r2297Packed 2297 r2297Den 2528 32 5 := @join r2297Packed 2297 r2297Den 2528 16 16 2 3 r2297G158 r2297G159
private theorem r2297S2560N32 : Budget r2297Packed 2297 r2297Den 2560 32 11 := @join r2297Packed 2297 r2297Den 2560 16 16 4 7 r2297G160 r2297G161
private theorem r2297S2592N32 : Budget r2297Packed 2297 r2297Den 2592 32 11 := @join r2297Packed 2297 r2297Den 2592 16 16 4 7 r2297G162 r2297G163
private theorem r2297S2624N32 : Budget r2297Packed 2297 r2297Den 2624 32 18 := @join r2297Packed 2297 r2297Den 2624 16 16 8 10 r2297G164 r2297G165
private theorem r2297S2656N32 : Budget r2297Packed 2297 r2297Den 2656 32 25 := @join r2297Packed 2297 r2297Den 2656 16 16 10 15 r2297G166 r2297G167
private theorem r2297S2688N20 : Budget r2297Packed 2297 r2297Den 2688 20 1 := @join r2297Packed 2297 r2297Den 2688 16 4 1 0 r2297G168 r2297G169
private theorem r2297S2304N64 : Budget r2297Packed 2297 r2297Den 2304 64 57 := @join r2297Packed 2297 r2297Den 2304 32 32 38 19 r2297S2304N32 r2297S2336N32
private theorem r2297S2368N64 : Budget r2297Packed 2297 r2297Den 2368 64 12 := @join r2297Packed 2297 r2297Den 2368 32 32 7 5 r2297S2368N32 r2297S2400N32
private theorem r2297S2432N64 : Budget r2297Packed 2297 r2297Den 2432 64 9 := @join r2297Packed 2297 r2297Den 2432 32 32 5 4 r2297S2432N32 r2297S2464N32
private theorem r2297S2496N64 : Budget r2297Packed 2297 r2297Den 2496 64 9 := @join r2297Packed 2297 r2297Den 2496 32 32 4 5 r2297S2496N32 r2297S2528N32
private theorem r2297S2560N64 : Budget r2297Packed 2297 r2297Den 2560 64 22 := @join r2297Packed 2297 r2297Den 2560 32 32 11 11 r2297S2560N32 r2297S2592N32
private theorem r2297S2624N64 : Budget r2297Packed 2297 r2297Den 2624 64 43 := @join r2297Packed 2297 r2297Den 2624 32 32 18 25 r2297S2624N32 r2297S2656N32
private theorem r2297S2304N128 : Budget r2297Packed 2297 r2297Den 2304 128 69 := @join r2297Packed 2297 r2297Den 2304 64 64 57 12 r2297S2304N64 r2297S2368N64
private theorem r2297S2432N128 : Budget r2297Packed 2297 r2297Den 2432 128 18 := @join r2297Packed 2297 r2297Den 2432 64 64 9 9 r2297S2432N64 r2297S2496N64
private theorem r2297S2560N128 : Budget r2297Packed 2297 r2297Den 2560 128 65 := @join r2297Packed 2297 r2297Den 2560 64 64 22 43 r2297S2560N64 r2297S2624N64
private theorem r2297S2304N256 : Budget r2297Packed 2297 r2297Den 2304 256 87 := @join r2297Packed 2297 r2297Den 2304 128 128 69 18 r2297S2304N128 r2297S2432N128
private theorem r2297S2560N148 : Budget r2297Packed 2297 r2297Den 2560 148 66 := @join r2297Packed 2297 r2297Den 2560 128 20 65 1 r2297S2560N128 r2297S2688N20
private theorem r2297S2304N404 : Budget r2297Packed 2297 r2297Den 2304 404 153 := @join r2297Packed 2297 r2297Den 2304 256 148 87 66 r2297S2304N256 r2297S2560N148
theorem r2297Part3 : Budget r2297Packed 2297 r2297Den 2304 404 153 := r2297S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
