import Round2uBatch2453Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2453G144 : Budget r2453Packed 2453 r2453Den 2304 16 1 := by decide +kernel
private theorem r2453G145 : Budget r2453Packed 2453 r2453Den 2320 16 1 := by decide +kernel
private theorem r2453G146 : Budget r2453Packed 2453 r2453Den 2336 16 1 := by decide +kernel
private theorem r2453G147 : Budget r2453Packed 2453 r2453Den 2352 16 1 := by decide +kernel
private theorem r2453G148 : Budget r2453Packed 2453 r2453Den 2368 16 3 := by decide +kernel
private theorem r2453G149 : Budget r2453Packed 2453 r2453Den 2384 16 104 := by decide +kernel
private theorem r2453G150 : Budget r2453Packed 2453 r2453Den 2400 16 55 := by decide +kernel
private theorem r2453G151 : Budget r2453Packed 2453 r2453Den 2416 16 76 := by decide +kernel
private theorem r2453G152 : Budget r2453Packed 2453 r2453Den 2432 16 69 := by decide +kernel
private theorem r2453G153 : Budget r2453Packed 2453 r2453Den 2448 16 61 := by decide +kernel
private theorem r2453G154 : Budget r2453Packed 2453 r2453Den 2464 16 26 := by decide +kernel
private theorem r2453G155 : Budget r2453Packed 2453 r2453Den 2480 16 24 := by decide +kernel
private theorem r2453G156 : Budget r2453Packed 2453 r2453Den 2496 16 40 := by decide +kernel
private theorem r2453G157 : Budget r2453Packed 2453 r2453Den 2512 16 42 := by decide +kernel
private theorem r2453G158 : Budget r2453Packed 2453 r2453Den 2528 16 62 := by decide +kernel
private theorem r2453G159 : Budget r2453Packed 2453 r2453Den 2544 16 67 := by decide +kernel
private theorem r2453G160 : Budget r2453Packed 2453 r2453Den 2560 16 98 := by decide +kernel
private theorem r2453G161 : Budget r2453Packed 2453 r2453Den 2576 16 182 := by decide +kernel
private theorem r2453G162 : Budget r2453Packed 2453 r2453Den 2592 16 287 := by decide +kernel
private theorem r2453G163 : Budget r2453Packed 2453 r2453Den 2608 16 119 := by decide +kernel
private theorem r2453G164 : Budget r2453Packed 2453 r2453Den 2624 16 416 := by decide +kernel
private theorem r2453G165 : Budget r2453Packed 2453 r2453Den 2640 16 395 := by decide +kernel
private theorem r2453G166 : Budget r2453Packed 2453 r2453Den 2656 16 300 := by decide +kernel
private theorem r2453G167 : Budget r2453Packed 2453 r2453Den 2672 16 299 := by decide +kernel
private theorem r2453G168 : Budget r2453Packed 2453 r2453Den 2688 16 10 := by decide +kernel
private theorem r2453G169 : Budget r2453Packed 2453 r2453Den 2704 4 0 := by decide +kernel
private theorem r2453S2304N32 : Budget r2453Packed 2453 r2453Den 2304 32 2 := @join r2453Packed 2453 r2453Den 2304 16 16 1 1 r2453G144 r2453G145
private theorem r2453S2336N32 : Budget r2453Packed 2453 r2453Den 2336 32 2 := @join r2453Packed 2453 r2453Den 2336 16 16 1 1 r2453G146 r2453G147
private theorem r2453S2368N32 : Budget r2453Packed 2453 r2453Den 2368 32 107 := @join r2453Packed 2453 r2453Den 2368 16 16 3 104 r2453G148 r2453G149
private theorem r2453S2400N32 : Budget r2453Packed 2453 r2453Den 2400 32 131 := @join r2453Packed 2453 r2453Den 2400 16 16 55 76 r2453G150 r2453G151
private theorem r2453S2432N32 : Budget r2453Packed 2453 r2453Den 2432 32 130 := @join r2453Packed 2453 r2453Den 2432 16 16 69 61 r2453G152 r2453G153
private theorem r2453S2464N32 : Budget r2453Packed 2453 r2453Den 2464 32 50 := @join r2453Packed 2453 r2453Den 2464 16 16 26 24 r2453G154 r2453G155
private theorem r2453S2496N32 : Budget r2453Packed 2453 r2453Den 2496 32 82 := @join r2453Packed 2453 r2453Den 2496 16 16 40 42 r2453G156 r2453G157
private theorem r2453S2528N32 : Budget r2453Packed 2453 r2453Den 2528 32 129 := @join r2453Packed 2453 r2453Den 2528 16 16 62 67 r2453G158 r2453G159
private theorem r2453S2560N32 : Budget r2453Packed 2453 r2453Den 2560 32 280 := @join r2453Packed 2453 r2453Den 2560 16 16 98 182 r2453G160 r2453G161
private theorem r2453S2592N32 : Budget r2453Packed 2453 r2453Den 2592 32 406 := @join r2453Packed 2453 r2453Den 2592 16 16 287 119 r2453G162 r2453G163
private theorem r2453S2624N32 : Budget r2453Packed 2453 r2453Den 2624 32 811 := @join r2453Packed 2453 r2453Den 2624 16 16 416 395 r2453G164 r2453G165
private theorem r2453S2656N32 : Budget r2453Packed 2453 r2453Den 2656 32 599 := @join r2453Packed 2453 r2453Den 2656 16 16 300 299 r2453G166 r2453G167
private theorem r2453S2688N20 : Budget r2453Packed 2453 r2453Den 2688 20 10 := @join r2453Packed 2453 r2453Den 2688 16 4 10 0 r2453G168 r2453G169
private theorem r2453S2304N64 : Budget r2453Packed 2453 r2453Den 2304 64 4 := @join r2453Packed 2453 r2453Den 2304 32 32 2 2 r2453S2304N32 r2453S2336N32
private theorem r2453S2368N64 : Budget r2453Packed 2453 r2453Den 2368 64 238 := @join r2453Packed 2453 r2453Den 2368 32 32 107 131 r2453S2368N32 r2453S2400N32
private theorem r2453S2432N64 : Budget r2453Packed 2453 r2453Den 2432 64 180 := @join r2453Packed 2453 r2453Den 2432 32 32 130 50 r2453S2432N32 r2453S2464N32
private theorem r2453S2496N64 : Budget r2453Packed 2453 r2453Den 2496 64 211 := @join r2453Packed 2453 r2453Den 2496 32 32 82 129 r2453S2496N32 r2453S2528N32
private theorem r2453S2560N64 : Budget r2453Packed 2453 r2453Den 2560 64 686 := @join r2453Packed 2453 r2453Den 2560 32 32 280 406 r2453S2560N32 r2453S2592N32
private theorem r2453S2624N64 : Budget r2453Packed 2453 r2453Den 2624 64 1410 := @join r2453Packed 2453 r2453Den 2624 32 32 811 599 r2453S2624N32 r2453S2656N32
private theorem r2453S2304N128 : Budget r2453Packed 2453 r2453Den 2304 128 242 := @join r2453Packed 2453 r2453Den 2304 64 64 4 238 r2453S2304N64 r2453S2368N64
private theorem r2453S2432N128 : Budget r2453Packed 2453 r2453Den 2432 128 391 := @join r2453Packed 2453 r2453Den 2432 64 64 180 211 r2453S2432N64 r2453S2496N64
private theorem r2453S2560N128 : Budget r2453Packed 2453 r2453Den 2560 128 2096 := @join r2453Packed 2453 r2453Den 2560 64 64 686 1410 r2453S2560N64 r2453S2624N64
private theorem r2453S2304N256 : Budget r2453Packed 2453 r2453Den 2304 256 633 := @join r2453Packed 2453 r2453Den 2304 128 128 242 391 r2453S2304N128 r2453S2432N128
private theorem r2453S2560N148 : Budget r2453Packed 2453 r2453Den 2560 148 2106 := @join r2453Packed 2453 r2453Den 2560 128 20 2096 10 r2453S2560N128 r2453S2688N20
private theorem r2453S2304N404 : Budget r2453Packed 2453 r2453Den 2304 404 2739 := @join r2453Packed 2453 r2453Den 2304 256 148 633 2106 r2453S2304N256 r2453S2560N148
theorem r2453Part3 : Budget r2453Packed 2453 r2453Den 2304 404 2739 := r2453S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
