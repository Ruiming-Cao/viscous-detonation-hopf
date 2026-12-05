import Round2uBatch2426Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2426G144 : Budget r2426Packed 2426 r2426Den 2304 16 1 := by decide +kernel
private theorem r2426G145 : Budget r2426Packed 2426 r2426Den 2320 16 1 := by decide +kernel
private theorem r2426G146 : Budget r2426Packed 2426 r2426Den 2336 16 1 := by decide +kernel
private theorem r2426G147 : Budget r2426Packed 2426 r2426Den 2352 16 1 := by decide +kernel
private theorem r2426G148 : Budget r2426Packed 2426 r2426Den 2368 16 3 := by decide +kernel
private theorem r2426G149 : Budget r2426Packed 2426 r2426Den 2384 16 163 := by decide +kernel
private theorem r2426G150 : Budget r2426Packed 2426 r2426Den 2400 16 95 := by decide +kernel
private theorem r2426G151 : Budget r2426Packed 2426 r2426Den 2416 16 76 := by decide +kernel
private theorem r2426G152 : Budget r2426Packed 2426 r2426Den 2432 16 61 := by decide +kernel
private theorem r2426G153 : Budget r2426Packed 2426 r2426Den 2448 16 49 := by decide +kernel
private theorem r2426G154 : Budget r2426Packed 2426 r2426Den 2464 16 52 := by decide +kernel
private theorem r2426G155 : Budget r2426Packed 2426 r2426Den 2480 16 32 := by decide +kernel
private theorem r2426G156 : Budget r2426Packed 2426 r2426Den 2496 16 36 := by decide +kernel
private theorem r2426G157 : Budget r2426Packed 2426 r2426Den 2512 16 66 := by decide +kernel
private theorem r2426G158 : Budget r2426Packed 2426 r2426Den 2528 16 35 := by decide +kernel
private theorem r2426G159 : Budget r2426Packed 2426 r2426Den 2544 16 117 := by decide +kernel
private theorem r2426G160 : Budget r2426Packed 2426 r2426Den 2560 16 105 := by decide +kernel
private theorem r2426G161 : Budget r2426Packed 2426 r2426Den 2576 16 162 := by decide +kernel
private theorem r2426G162 : Budget r2426Packed 2426 r2426Den 2592 16 118 := by decide +kernel
private theorem r2426G163 : Budget r2426Packed 2426 r2426Den 2608 16 154 := by decide +kernel
private theorem r2426G164 : Budget r2426Packed 2426 r2426Den 2624 16 353 := by decide +kernel
private theorem r2426G165 : Budget r2426Packed 2426 r2426Den 2640 16 430 := by decide +kernel
private theorem r2426G166 : Budget r2426Packed 2426 r2426Den 2656 16 402 := by decide +kernel
private theorem r2426G167 : Budget r2426Packed 2426 r2426Den 2672 16 313 := by decide +kernel
private theorem r2426G168 : Budget r2426Packed 2426 r2426Den 2688 16 11 := by decide +kernel
private theorem r2426G169 : Budget r2426Packed 2426 r2426Den 2704 4 0 := by decide +kernel
private theorem r2426S2304N32 : Budget r2426Packed 2426 r2426Den 2304 32 2 := @join r2426Packed 2426 r2426Den 2304 16 16 1 1 r2426G144 r2426G145
private theorem r2426S2336N32 : Budget r2426Packed 2426 r2426Den 2336 32 2 := @join r2426Packed 2426 r2426Den 2336 16 16 1 1 r2426G146 r2426G147
private theorem r2426S2368N32 : Budget r2426Packed 2426 r2426Den 2368 32 166 := @join r2426Packed 2426 r2426Den 2368 16 16 3 163 r2426G148 r2426G149
private theorem r2426S2400N32 : Budget r2426Packed 2426 r2426Den 2400 32 171 := @join r2426Packed 2426 r2426Den 2400 16 16 95 76 r2426G150 r2426G151
private theorem r2426S2432N32 : Budget r2426Packed 2426 r2426Den 2432 32 110 := @join r2426Packed 2426 r2426Den 2432 16 16 61 49 r2426G152 r2426G153
private theorem r2426S2464N32 : Budget r2426Packed 2426 r2426Den 2464 32 84 := @join r2426Packed 2426 r2426Den 2464 16 16 52 32 r2426G154 r2426G155
private theorem r2426S2496N32 : Budget r2426Packed 2426 r2426Den 2496 32 102 := @join r2426Packed 2426 r2426Den 2496 16 16 36 66 r2426G156 r2426G157
private theorem r2426S2528N32 : Budget r2426Packed 2426 r2426Den 2528 32 152 := @join r2426Packed 2426 r2426Den 2528 16 16 35 117 r2426G158 r2426G159
private theorem r2426S2560N32 : Budget r2426Packed 2426 r2426Den 2560 32 267 := @join r2426Packed 2426 r2426Den 2560 16 16 105 162 r2426G160 r2426G161
private theorem r2426S2592N32 : Budget r2426Packed 2426 r2426Den 2592 32 272 := @join r2426Packed 2426 r2426Den 2592 16 16 118 154 r2426G162 r2426G163
private theorem r2426S2624N32 : Budget r2426Packed 2426 r2426Den 2624 32 783 := @join r2426Packed 2426 r2426Den 2624 16 16 353 430 r2426G164 r2426G165
private theorem r2426S2656N32 : Budget r2426Packed 2426 r2426Den 2656 32 715 := @join r2426Packed 2426 r2426Den 2656 16 16 402 313 r2426G166 r2426G167
private theorem r2426S2688N20 : Budget r2426Packed 2426 r2426Den 2688 20 11 := @join r2426Packed 2426 r2426Den 2688 16 4 11 0 r2426G168 r2426G169
private theorem r2426S2304N64 : Budget r2426Packed 2426 r2426Den 2304 64 4 := @join r2426Packed 2426 r2426Den 2304 32 32 2 2 r2426S2304N32 r2426S2336N32
private theorem r2426S2368N64 : Budget r2426Packed 2426 r2426Den 2368 64 337 := @join r2426Packed 2426 r2426Den 2368 32 32 166 171 r2426S2368N32 r2426S2400N32
private theorem r2426S2432N64 : Budget r2426Packed 2426 r2426Den 2432 64 194 := @join r2426Packed 2426 r2426Den 2432 32 32 110 84 r2426S2432N32 r2426S2464N32
private theorem r2426S2496N64 : Budget r2426Packed 2426 r2426Den 2496 64 254 := @join r2426Packed 2426 r2426Den 2496 32 32 102 152 r2426S2496N32 r2426S2528N32
private theorem r2426S2560N64 : Budget r2426Packed 2426 r2426Den 2560 64 539 := @join r2426Packed 2426 r2426Den 2560 32 32 267 272 r2426S2560N32 r2426S2592N32
private theorem r2426S2624N64 : Budget r2426Packed 2426 r2426Den 2624 64 1498 := @join r2426Packed 2426 r2426Den 2624 32 32 783 715 r2426S2624N32 r2426S2656N32
private theorem r2426S2304N128 : Budget r2426Packed 2426 r2426Den 2304 128 341 := @join r2426Packed 2426 r2426Den 2304 64 64 4 337 r2426S2304N64 r2426S2368N64
private theorem r2426S2432N128 : Budget r2426Packed 2426 r2426Den 2432 128 448 := @join r2426Packed 2426 r2426Den 2432 64 64 194 254 r2426S2432N64 r2426S2496N64
private theorem r2426S2560N128 : Budget r2426Packed 2426 r2426Den 2560 128 2037 := @join r2426Packed 2426 r2426Den 2560 64 64 539 1498 r2426S2560N64 r2426S2624N64
private theorem r2426S2304N256 : Budget r2426Packed 2426 r2426Den 2304 256 789 := @join r2426Packed 2426 r2426Den 2304 128 128 341 448 r2426S2304N128 r2426S2432N128
private theorem r2426S2560N148 : Budget r2426Packed 2426 r2426Den 2560 148 2048 := @join r2426Packed 2426 r2426Den 2560 128 20 2037 11 r2426S2560N128 r2426S2688N20
private theorem r2426S2304N404 : Budget r2426Packed 2426 r2426Den 2304 404 2837 := @join r2426Packed 2426 r2426Den 2304 256 148 789 2048 r2426S2304N256 r2426S2560N148
theorem r2426Part3 : Budget r2426Packed 2426 r2426Den 2304 404 2837 := r2426S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
