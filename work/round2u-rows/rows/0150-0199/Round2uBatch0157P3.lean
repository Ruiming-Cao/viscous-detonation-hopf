import Round2uBatch0157Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0157G144 : Budget r0157Packed 157 r0157Den 2304 16 1 := by decide +kernel
private theorem r0157G145 : Budget r0157Packed 157 r0157Den 2320 16 1 := by decide +kernel
private theorem r0157G146 : Budget r0157Packed 157 r0157Den 2336 16 1 := by decide +kernel
private theorem r0157G147 : Budget r0157Packed 157 r0157Den 2352 16 1 := by decide +kernel
private theorem r0157G148 : Budget r0157Packed 157 r0157Den 2368 16 1 := by decide +kernel
private theorem r0157G149 : Budget r0157Packed 157 r0157Den 2384 16 1 := by decide +kernel
private theorem r0157G150 : Budget r0157Packed 157 r0157Den 2400 16 1 := by decide +kernel
private theorem r0157G151 : Budget r0157Packed 157 r0157Den 2416 16 1 := by decide +kernel
private theorem r0157G152 : Budget r0157Packed 157 r0157Den 2432 16 1 := by decide +kernel
private theorem r0157G153 : Budget r0157Packed 157 r0157Den 2448 16 1 := by decide +kernel
private theorem r0157G154 : Budget r0157Packed 157 r0157Den 2464 16 1 := by decide +kernel
private theorem r0157G155 : Budget r0157Packed 157 r0157Den 2480 16 1 := by decide +kernel
private theorem r0157G156 : Budget r0157Packed 157 r0157Den 2496 16 1 := by decide +kernel
private theorem r0157G157 : Budget r0157Packed 157 r0157Den 2512 16 1 := by decide +kernel
private theorem r0157G158 : Budget r0157Packed 157 r0157Den 2528 16 1 := by decide +kernel
private theorem r0157G159 : Budget r0157Packed 157 r0157Den 2544 16 1 := by decide +kernel
private theorem r0157G160 : Budget r0157Packed 157 r0157Den 2560 16 1 := by decide +kernel
private theorem r0157G161 : Budget r0157Packed 157 r0157Den 2576 16 1 := by decide +kernel
private theorem r0157G162 : Budget r0157Packed 157 r0157Den 2592 16 1 := by decide +kernel
private theorem r0157G163 : Budget r0157Packed 157 r0157Den 2608 16 1 := by decide +kernel
private theorem r0157G164 : Budget r0157Packed 157 r0157Den 2624 16 1 := by decide +kernel
private theorem r0157G165 : Budget r0157Packed 157 r0157Den 2640 16 1 := by decide +kernel
private theorem r0157G166 : Budget r0157Packed 157 r0157Den 2656 16 1 := by decide +kernel
private theorem r0157G167 : Budget r0157Packed 157 r0157Den 2672 16 1 := by decide +kernel
private theorem r0157G168 : Budget r0157Packed 157 r0157Den 2688 16 1 := by decide +kernel
private theorem r0157G169 : Budget r0157Packed 157 r0157Den 2704 4 0 := by decide +kernel
private theorem r0157S2304N32 : Budget r0157Packed 157 r0157Den 2304 32 2 := @join r0157Packed 157 r0157Den 2304 16 16 1 1 r0157G144 r0157G145
private theorem r0157S2336N32 : Budget r0157Packed 157 r0157Den 2336 32 2 := @join r0157Packed 157 r0157Den 2336 16 16 1 1 r0157G146 r0157G147
private theorem r0157S2368N32 : Budget r0157Packed 157 r0157Den 2368 32 2 := @join r0157Packed 157 r0157Den 2368 16 16 1 1 r0157G148 r0157G149
private theorem r0157S2400N32 : Budget r0157Packed 157 r0157Den 2400 32 2 := @join r0157Packed 157 r0157Den 2400 16 16 1 1 r0157G150 r0157G151
private theorem r0157S2432N32 : Budget r0157Packed 157 r0157Den 2432 32 2 := @join r0157Packed 157 r0157Den 2432 16 16 1 1 r0157G152 r0157G153
private theorem r0157S2464N32 : Budget r0157Packed 157 r0157Den 2464 32 2 := @join r0157Packed 157 r0157Den 2464 16 16 1 1 r0157G154 r0157G155
private theorem r0157S2496N32 : Budget r0157Packed 157 r0157Den 2496 32 2 := @join r0157Packed 157 r0157Den 2496 16 16 1 1 r0157G156 r0157G157
private theorem r0157S2528N32 : Budget r0157Packed 157 r0157Den 2528 32 2 := @join r0157Packed 157 r0157Den 2528 16 16 1 1 r0157G158 r0157G159
private theorem r0157S2560N32 : Budget r0157Packed 157 r0157Den 2560 32 2 := @join r0157Packed 157 r0157Den 2560 16 16 1 1 r0157G160 r0157G161
private theorem r0157S2592N32 : Budget r0157Packed 157 r0157Den 2592 32 2 := @join r0157Packed 157 r0157Den 2592 16 16 1 1 r0157G162 r0157G163
private theorem r0157S2624N32 : Budget r0157Packed 157 r0157Den 2624 32 2 := @join r0157Packed 157 r0157Den 2624 16 16 1 1 r0157G164 r0157G165
private theorem r0157S2656N32 : Budget r0157Packed 157 r0157Den 2656 32 2 := @join r0157Packed 157 r0157Den 2656 16 16 1 1 r0157G166 r0157G167
private theorem r0157S2688N20 : Budget r0157Packed 157 r0157Den 2688 20 1 := @join r0157Packed 157 r0157Den 2688 16 4 1 0 r0157G168 r0157G169
private theorem r0157S2304N64 : Budget r0157Packed 157 r0157Den 2304 64 4 := @join r0157Packed 157 r0157Den 2304 32 32 2 2 r0157S2304N32 r0157S2336N32
private theorem r0157S2368N64 : Budget r0157Packed 157 r0157Den 2368 64 4 := @join r0157Packed 157 r0157Den 2368 32 32 2 2 r0157S2368N32 r0157S2400N32
private theorem r0157S2432N64 : Budget r0157Packed 157 r0157Den 2432 64 4 := @join r0157Packed 157 r0157Den 2432 32 32 2 2 r0157S2432N32 r0157S2464N32
private theorem r0157S2496N64 : Budget r0157Packed 157 r0157Den 2496 64 4 := @join r0157Packed 157 r0157Den 2496 32 32 2 2 r0157S2496N32 r0157S2528N32
private theorem r0157S2560N64 : Budget r0157Packed 157 r0157Den 2560 64 4 := @join r0157Packed 157 r0157Den 2560 32 32 2 2 r0157S2560N32 r0157S2592N32
private theorem r0157S2624N64 : Budget r0157Packed 157 r0157Den 2624 64 4 := @join r0157Packed 157 r0157Den 2624 32 32 2 2 r0157S2624N32 r0157S2656N32
private theorem r0157S2304N128 : Budget r0157Packed 157 r0157Den 2304 128 8 := @join r0157Packed 157 r0157Den 2304 64 64 4 4 r0157S2304N64 r0157S2368N64
private theorem r0157S2432N128 : Budget r0157Packed 157 r0157Den 2432 128 8 := @join r0157Packed 157 r0157Den 2432 64 64 4 4 r0157S2432N64 r0157S2496N64
private theorem r0157S2560N128 : Budget r0157Packed 157 r0157Den 2560 128 8 := @join r0157Packed 157 r0157Den 2560 64 64 4 4 r0157S2560N64 r0157S2624N64
private theorem r0157S2304N256 : Budget r0157Packed 157 r0157Den 2304 256 16 := @join r0157Packed 157 r0157Den 2304 128 128 8 8 r0157S2304N128 r0157S2432N128
private theorem r0157S2560N148 : Budget r0157Packed 157 r0157Den 2560 148 9 := @join r0157Packed 157 r0157Den 2560 128 20 8 1 r0157S2560N128 r0157S2688N20
private theorem r0157S2304N404 : Budget r0157Packed 157 r0157Den 2304 404 25 := @join r0157Packed 157 r0157Den 2304 256 148 16 9 r0157S2304N256 r0157S2560N148
theorem r0157Part3 : Budget r0157Packed 157 r0157Den 2304 404 25 := r0157S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
