import Round2uBatch2389Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2389G144 : Budget r2389Packed 2389 r2389Den 2304 16 1 := by decide +kernel
private theorem r2389G145 : Budget r2389Packed 2389 r2389Den 2320 16 1 := by decide +kernel
private theorem r2389G146 : Budget r2389Packed 2389 r2389Den 2336 16 1 := by decide +kernel
private theorem r2389G147 : Budget r2389Packed 2389 r2389Den 2352 16 1 := by decide +kernel
private theorem r2389G148 : Budget r2389Packed 2389 r2389Den 2368 16 6 := by decide +kernel
private theorem r2389G149 : Budget r2389Packed 2389 r2389Den 2384 16 53 := by decide +kernel
private theorem r2389G150 : Budget r2389Packed 2389 r2389Den 2400 16 15 := by decide +kernel
private theorem r2389G151 : Budget r2389Packed 2389 r2389Den 2416 16 16 := by decide +kernel
private theorem r2389G152 : Budget r2389Packed 2389 r2389Den 2432 16 21 := by decide +kernel
private theorem r2389G153 : Budget r2389Packed 2389 r2389Den 2448 16 10 := by decide +kernel
private theorem r2389G154 : Budget r2389Packed 2389 r2389Den 2464 16 11 := by decide +kernel
private theorem r2389G155 : Budget r2389Packed 2389 r2389Den 2480 16 18 := by decide +kernel
private theorem r2389G156 : Budget r2389Packed 2389 r2389Den 2496 16 16 := by decide +kernel
private theorem r2389G157 : Budget r2389Packed 2389 r2389Den 2512 16 15 := by decide +kernel
private theorem r2389G158 : Budget r2389Packed 2389 r2389Den 2528 16 16 := by decide +kernel
private theorem r2389G159 : Budget r2389Packed 2389 r2389Den 2544 16 34 := by decide +kernel
private theorem r2389G160 : Budget r2389Packed 2389 r2389Den 2560 16 38 := by decide +kernel
private theorem r2389G161 : Budget r2389Packed 2389 r2389Den 2576 16 51 := by decide +kernel
private theorem r2389G162 : Budget r2389Packed 2389 r2389Den 2592 16 40 := by decide +kernel
private theorem r2389G163 : Budget r2389Packed 2389 r2389Den 2608 16 81 := by decide +kernel
private theorem r2389G164 : Budget r2389Packed 2389 r2389Den 2624 16 70 := by decide +kernel
private theorem r2389G165 : Budget r2389Packed 2389 r2389Den 2640 16 136 := by decide +kernel
private theorem r2389G166 : Budget r2389Packed 2389 r2389Den 2656 16 106 := by decide +kernel
private theorem r2389G167 : Budget r2389Packed 2389 r2389Den 2672 16 111 := by decide +kernel
private theorem r2389G168 : Budget r2389Packed 2389 r2389Den 2688 16 5 := by decide +kernel
private theorem r2389G169 : Budget r2389Packed 2389 r2389Den 2704 4 0 := by decide +kernel
private theorem r2389S2304N32 : Budget r2389Packed 2389 r2389Den 2304 32 2 := @join r2389Packed 2389 r2389Den 2304 16 16 1 1 r2389G144 r2389G145
private theorem r2389S2336N32 : Budget r2389Packed 2389 r2389Den 2336 32 2 := @join r2389Packed 2389 r2389Den 2336 16 16 1 1 r2389G146 r2389G147
private theorem r2389S2368N32 : Budget r2389Packed 2389 r2389Den 2368 32 59 := @join r2389Packed 2389 r2389Den 2368 16 16 6 53 r2389G148 r2389G149
private theorem r2389S2400N32 : Budget r2389Packed 2389 r2389Den 2400 32 31 := @join r2389Packed 2389 r2389Den 2400 16 16 15 16 r2389G150 r2389G151
private theorem r2389S2432N32 : Budget r2389Packed 2389 r2389Den 2432 32 31 := @join r2389Packed 2389 r2389Den 2432 16 16 21 10 r2389G152 r2389G153
private theorem r2389S2464N32 : Budget r2389Packed 2389 r2389Den 2464 32 29 := @join r2389Packed 2389 r2389Den 2464 16 16 11 18 r2389G154 r2389G155
private theorem r2389S2496N32 : Budget r2389Packed 2389 r2389Den 2496 32 31 := @join r2389Packed 2389 r2389Den 2496 16 16 16 15 r2389G156 r2389G157
private theorem r2389S2528N32 : Budget r2389Packed 2389 r2389Den 2528 32 50 := @join r2389Packed 2389 r2389Den 2528 16 16 16 34 r2389G158 r2389G159
private theorem r2389S2560N32 : Budget r2389Packed 2389 r2389Den 2560 32 89 := @join r2389Packed 2389 r2389Den 2560 16 16 38 51 r2389G160 r2389G161
private theorem r2389S2592N32 : Budget r2389Packed 2389 r2389Den 2592 32 121 := @join r2389Packed 2389 r2389Den 2592 16 16 40 81 r2389G162 r2389G163
private theorem r2389S2624N32 : Budget r2389Packed 2389 r2389Den 2624 32 206 := @join r2389Packed 2389 r2389Den 2624 16 16 70 136 r2389G164 r2389G165
private theorem r2389S2656N32 : Budget r2389Packed 2389 r2389Den 2656 32 217 := @join r2389Packed 2389 r2389Den 2656 16 16 106 111 r2389G166 r2389G167
private theorem r2389S2688N20 : Budget r2389Packed 2389 r2389Den 2688 20 5 := @join r2389Packed 2389 r2389Den 2688 16 4 5 0 r2389G168 r2389G169
private theorem r2389S2304N64 : Budget r2389Packed 2389 r2389Den 2304 64 4 := @join r2389Packed 2389 r2389Den 2304 32 32 2 2 r2389S2304N32 r2389S2336N32
private theorem r2389S2368N64 : Budget r2389Packed 2389 r2389Den 2368 64 90 := @join r2389Packed 2389 r2389Den 2368 32 32 59 31 r2389S2368N32 r2389S2400N32
private theorem r2389S2432N64 : Budget r2389Packed 2389 r2389Den 2432 64 60 := @join r2389Packed 2389 r2389Den 2432 32 32 31 29 r2389S2432N32 r2389S2464N32
private theorem r2389S2496N64 : Budget r2389Packed 2389 r2389Den 2496 64 81 := @join r2389Packed 2389 r2389Den 2496 32 32 31 50 r2389S2496N32 r2389S2528N32
private theorem r2389S2560N64 : Budget r2389Packed 2389 r2389Den 2560 64 210 := @join r2389Packed 2389 r2389Den 2560 32 32 89 121 r2389S2560N32 r2389S2592N32
private theorem r2389S2624N64 : Budget r2389Packed 2389 r2389Den 2624 64 423 := @join r2389Packed 2389 r2389Den 2624 32 32 206 217 r2389S2624N32 r2389S2656N32
private theorem r2389S2304N128 : Budget r2389Packed 2389 r2389Den 2304 128 94 := @join r2389Packed 2389 r2389Den 2304 64 64 4 90 r2389S2304N64 r2389S2368N64
private theorem r2389S2432N128 : Budget r2389Packed 2389 r2389Den 2432 128 141 := @join r2389Packed 2389 r2389Den 2432 64 64 60 81 r2389S2432N64 r2389S2496N64
private theorem r2389S2560N128 : Budget r2389Packed 2389 r2389Den 2560 128 633 := @join r2389Packed 2389 r2389Den 2560 64 64 210 423 r2389S2560N64 r2389S2624N64
private theorem r2389S2304N256 : Budget r2389Packed 2389 r2389Den 2304 256 235 := @join r2389Packed 2389 r2389Den 2304 128 128 94 141 r2389S2304N128 r2389S2432N128
private theorem r2389S2560N148 : Budget r2389Packed 2389 r2389Den 2560 148 638 := @join r2389Packed 2389 r2389Den 2560 128 20 633 5 r2389S2560N128 r2389S2688N20
private theorem r2389S2304N404 : Budget r2389Packed 2389 r2389Den 2304 404 873 := @join r2389Packed 2389 r2389Den 2304 256 148 235 638 r2389S2304N256 r2389S2560N148
theorem r2389Part3 : Budget r2389Packed 2389 r2389Den 2304 404 873 := r2389S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
