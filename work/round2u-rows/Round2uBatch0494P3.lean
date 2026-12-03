import Round2uBatch0494Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0494G144 : Budget r0494Packed 494 r0494Den 2304 16 1 := by decide +kernel
private theorem r0494G145 : Budget r0494Packed 494 r0494Den 2320 16 1 := by decide +kernel
private theorem r0494G146 : Budget r0494Packed 494 r0494Den 2336 16 1 := by decide +kernel
private theorem r0494G147 : Budget r0494Packed 494 r0494Den 2352 16 1 := by decide +kernel
private theorem r0494G148 : Budget r0494Packed 494 r0494Den 2368 16 1 := by decide +kernel
private theorem r0494G149 : Budget r0494Packed 494 r0494Den 2384 16 1 := by decide +kernel
private theorem r0494G150 : Budget r0494Packed 494 r0494Den 2400 16 1 := by decide +kernel
private theorem r0494G151 : Budget r0494Packed 494 r0494Den 2416 16 1 := by decide +kernel
private theorem r0494G152 : Budget r0494Packed 494 r0494Den 2432 16 1 := by decide +kernel
private theorem r0494G153 : Budget r0494Packed 494 r0494Den 2448 16 1 := by decide +kernel
private theorem r0494G154 : Budget r0494Packed 494 r0494Den 2464 16 1 := by decide +kernel
private theorem r0494G155 : Budget r0494Packed 494 r0494Den 2480 16 1 := by decide +kernel
private theorem r0494G156 : Budget r0494Packed 494 r0494Den 2496 16 1 := by decide +kernel
private theorem r0494G157 : Budget r0494Packed 494 r0494Den 2512 16 1 := by decide +kernel
private theorem r0494G158 : Budget r0494Packed 494 r0494Den 2528 16 1 := by decide +kernel
private theorem r0494G159 : Budget r0494Packed 494 r0494Den 2544 16 1 := by decide +kernel
private theorem r0494G160 : Budget r0494Packed 494 r0494Den 2560 16 1 := by decide +kernel
private theorem r0494G161 : Budget r0494Packed 494 r0494Den 2576 16 1 := by decide +kernel
private theorem r0494G162 : Budget r0494Packed 494 r0494Den 2592 16 1 := by decide +kernel
private theorem r0494G163 : Budget r0494Packed 494 r0494Den 2608 16 1 := by decide +kernel
private theorem r0494G164 : Budget r0494Packed 494 r0494Den 2624 16 1 := by decide +kernel
private theorem r0494G165 : Budget r0494Packed 494 r0494Den 2640 16 1 := by decide +kernel
private theorem r0494G166 : Budget r0494Packed 494 r0494Den 2656 16 1 := by decide +kernel
private theorem r0494G167 : Budget r0494Packed 494 r0494Den 2672 16 1 := by decide +kernel
private theorem r0494G168 : Budget r0494Packed 494 r0494Den 2688 16 1 := by decide +kernel
private theorem r0494G169 : Budget r0494Packed 494 r0494Den 2704 4 0 := by decide +kernel
private theorem r0494S2304N32 : Budget r0494Packed 494 r0494Den 2304 32 2 := @join r0494Packed 494 r0494Den 2304 16 16 1 1 r0494G144 r0494G145
private theorem r0494S2336N32 : Budget r0494Packed 494 r0494Den 2336 32 2 := @join r0494Packed 494 r0494Den 2336 16 16 1 1 r0494G146 r0494G147
private theorem r0494S2368N32 : Budget r0494Packed 494 r0494Den 2368 32 2 := @join r0494Packed 494 r0494Den 2368 16 16 1 1 r0494G148 r0494G149
private theorem r0494S2400N32 : Budget r0494Packed 494 r0494Den 2400 32 2 := @join r0494Packed 494 r0494Den 2400 16 16 1 1 r0494G150 r0494G151
private theorem r0494S2432N32 : Budget r0494Packed 494 r0494Den 2432 32 2 := @join r0494Packed 494 r0494Den 2432 16 16 1 1 r0494G152 r0494G153
private theorem r0494S2464N32 : Budget r0494Packed 494 r0494Den 2464 32 2 := @join r0494Packed 494 r0494Den 2464 16 16 1 1 r0494G154 r0494G155
private theorem r0494S2496N32 : Budget r0494Packed 494 r0494Den 2496 32 2 := @join r0494Packed 494 r0494Den 2496 16 16 1 1 r0494G156 r0494G157
private theorem r0494S2528N32 : Budget r0494Packed 494 r0494Den 2528 32 2 := @join r0494Packed 494 r0494Den 2528 16 16 1 1 r0494G158 r0494G159
private theorem r0494S2560N32 : Budget r0494Packed 494 r0494Den 2560 32 2 := @join r0494Packed 494 r0494Den 2560 16 16 1 1 r0494G160 r0494G161
private theorem r0494S2592N32 : Budget r0494Packed 494 r0494Den 2592 32 2 := @join r0494Packed 494 r0494Den 2592 16 16 1 1 r0494G162 r0494G163
private theorem r0494S2624N32 : Budget r0494Packed 494 r0494Den 2624 32 2 := @join r0494Packed 494 r0494Den 2624 16 16 1 1 r0494G164 r0494G165
private theorem r0494S2656N32 : Budget r0494Packed 494 r0494Den 2656 32 2 := @join r0494Packed 494 r0494Den 2656 16 16 1 1 r0494G166 r0494G167
private theorem r0494S2688N20 : Budget r0494Packed 494 r0494Den 2688 20 1 := @join r0494Packed 494 r0494Den 2688 16 4 1 0 r0494G168 r0494G169
private theorem r0494S2304N64 : Budget r0494Packed 494 r0494Den 2304 64 4 := @join r0494Packed 494 r0494Den 2304 32 32 2 2 r0494S2304N32 r0494S2336N32
private theorem r0494S2368N64 : Budget r0494Packed 494 r0494Den 2368 64 4 := @join r0494Packed 494 r0494Den 2368 32 32 2 2 r0494S2368N32 r0494S2400N32
private theorem r0494S2432N64 : Budget r0494Packed 494 r0494Den 2432 64 4 := @join r0494Packed 494 r0494Den 2432 32 32 2 2 r0494S2432N32 r0494S2464N32
private theorem r0494S2496N64 : Budget r0494Packed 494 r0494Den 2496 64 4 := @join r0494Packed 494 r0494Den 2496 32 32 2 2 r0494S2496N32 r0494S2528N32
private theorem r0494S2560N64 : Budget r0494Packed 494 r0494Den 2560 64 4 := @join r0494Packed 494 r0494Den 2560 32 32 2 2 r0494S2560N32 r0494S2592N32
private theorem r0494S2624N64 : Budget r0494Packed 494 r0494Den 2624 64 4 := @join r0494Packed 494 r0494Den 2624 32 32 2 2 r0494S2624N32 r0494S2656N32
private theorem r0494S2304N128 : Budget r0494Packed 494 r0494Den 2304 128 8 := @join r0494Packed 494 r0494Den 2304 64 64 4 4 r0494S2304N64 r0494S2368N64
private theorem r0494S2432N128 : Budget r0494Packed 494 r0494Den 2432 128 8 := @join r0494Packed 494 r0494Den 2432 64 64 4 4 r0494S2432N64 r0494S2496N64
private theorem r0494S2560N128 : Budget r0494Packed 494 r0494Den 2560 128 8 := @join r0494Packed 494 r0494Den 2560 64 64 4 4 r0494S2560N64 r0494S2624N64
private theorem r0494S2304N256 : Budget r0494Packed 494 r0494Den 2304 256 16 := @join r0494Packed 494 r0494Den 2304 128 128 8 8 r0494S2304N128 r0494S2432N128
private theorem r0494S2560N148 : Budget r0494Packed 494 r0494Den 2560 148 9 := @join r0494Packed 494 r0494Den 2560 128 20 8 1 r0494S2560N128 r0494S2688N20
private theorem r0494S2304N404 : Budget r0494Packed 494 r0494Den 2304 404 25 := @join r0494Packed 494 r0494Den 2304 256 148 16 9 r0494S2304N256 r0494S2560N148
theorem r0494Part3 : Budget r0494Packed 494 r0494Den 2304 404 25 := r0494S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
