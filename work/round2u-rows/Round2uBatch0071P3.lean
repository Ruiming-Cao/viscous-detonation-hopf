import Round2uBatch0071Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0071G144 : Budget r0071Packed 71 r0071Den 2304 16 1 := by decide +kernel
private theorem r0071G145 : Budget r0071Packed 71 r0071Den 2320 16 1 := by decide +kernel
private theorem r0071G146 : Budget r0071Packed 71 r0071Den 2336 16 1 := by decide +kernel
private theorem r0071G147 : Budget r0071Packed 71 r0071Den 2352 16 1 := by decide +kernel
private theorem r0071G148 : Budget r0071Packed 71 r0071Den 2368 16 1 := by decide +kernel
private theorem r0071G149 : Budget r0071Packed 71 r0071Den 2384 16 1 := by decide +kernel
private theorem r0071G150 : Budget r0071Packed 71 r0071Den 2400 16 1 := by decide +kernel
private theorem r0071G151 : Budget r0071Packed 71 r0071Den 2416 16 1 := by decide +kernel
private theorem r0071G152 : Budget r0071Packed 71 r0071Den 2432 16 1 := by decide +kernel
private theorem r0071G153 : Budget r0071Packed 71 r0071Den 2448 16 1 := by decide +kernel
private theorem r0071G154 : Budget r0071Packed 71 r0071Den 2464 16 1 := by decide +kernel
private theorem r0071G155 : Budget r0071Packed 71 r0071Den 2480 16 1 := by decide +kernel
private theorem r0071G156 : Budget r0071Packed 71 r0071Den 2496 16 1 := by decide +kernel
private theorem r0071G157 : Budget r0071Packed 71 r0071Den 2512 16 1 := by decide +kernel
private theorem r0071G158 : Budget r0071Packed 71 r0071Den 2528 16 1 := by decide +kernel
private theorem r0071G159 : Budget r0071Packed 71 r0071Den 2544 16 1 := by decide +kernel
private theorem r0071G160 : Budget r0071Packed 71 r0071Den 2560 16 1 := by decide +kernel
private theorem r0071G161 : Budget r0071Packed 71 r0071Den 2576 16 1 := by decide +kernel
private theorem r0071G162 : Budget r0071Packed 71 r0071Den 2592 16 1 := by decide +kernel
private theorem r0071G163 : Budget r0071Packed 71 r0071Den 2608 16 1 := by decide +kernel
private theorem r0071G164 : Budget r0071Packed 71 r0071Den 2624 16 1 := by decide +kernel
private theorem r0071G165 : Budget r0071Packed 71 r0071Den 2640 16 1 := by decide +kernel
private theorem r0071G166 : Budget r0071Packed 71 r0071Den 2656 16 1 := by decide +kernel
private theorem r0071G167 : Budget r0071Packed 71 r0071Den 2672 16 1 := by decide +kernel
private theorem r0071G168 : Budget r0071Packed 71 r0071Den 2688 16 1 := by decide +kernel
private theorem r0071G169 : Budget r0071Packed 71 r0071Den 2704 4 0 := by decide +kernel
private theorem r0071S2304N32 : Budget r0071Packed 71 r0071Den 2304 32 2 := @join r0071Packed 71 r0071Den 2304 16 16 1 1 r0071G144 r0071G145
private theorem r0071S2336N32 : Budget r0071Packed 71 r0071Den 2336 32 2 := @join r0071Packed 71 r0071Den 2336 16 16 1 1 r0071G146 r0071G147
private theorem r0071S2368N32 : Budget r0071Packed 71 r0071Den 2368 32 2 := @join r0071Packed 71 r0071Den 2368 16 16 1 1 r0071G148 r0071G149
private theorem r0071S2400N32 : Budget r0071Packed 71 r0071Den 2400 32 2 := @join r0071Packed 71 r0071Den 2400 16 16 1 1 r0071G150 r0071G151
private theorem r0071S2432N32 : Budget r0071Packed 71 r0071Den 2432 32 2 := @join r0071Packed 71 r0071Den 2432 16 16 1 1 r0071G152 r0071G153
private theorem r0071S2464N32 : Budget r0071Packed 71 r0071Den 2464 32 2 := @join r0071Packed 71 r0071Den 2464 16 16 1 1 r0071G154 r0071G155
private theorem r0071S2496N32 : Budget r0071Packed 71 r0071Den 2496 32 2 := @join r0071Packed 71 r0071Den 2496 16 16 1 1 r0071G156 r0071G157
private theorem r0071S2528N32 : Budget r0071Packed 71 r0071Den 2528 32 2 := @join r0071Packed 71 r0071Den 2528 16 16 1 1 r0071G158 r0071G159
private theorem r0071S2560N32 : Budget r0071Packed 71 r0071Den 2560 32 2 := @join r0071Packed 71 r0071Den 2560 16 16 1 1 r0071G160 r0071G161
private theorem r0071S2592N32 : Budget r0071Packed 71 r0071Den 2592 32 2 := @join r0071Packed 71 r0071Den 2592 16 16 1 1 r0071G162 r0071G163
private theorem r0071S2624N32 : Budget r0071Packed 71 r0071Den 2624 32 2 := @join r0071Packed 71 r0071Den 2624 16 16 1 1 r0071G164 r0071G165
private theorem r0071S2656N32 : Budget r0071Packed 71 r0071Den 2656 32 2 := @join r0071Packed 71 r0071Den 2656 16 16 1 1 r0071G166 r0071G167
private theorem r0071S2688N20 : Budget r0071Packed 71 r0071Den 2688 20 1 := @join r0071Packed 71 r0071Den 2688 16 4 1 0 r0071G168 r0071G169
private theorem r0071S2304N64 : Budget r0071Packed 71 r0071Den 2304 64 4 := @join r0071Packed 71 r0071Den 2304 32 32 2 2 r0071S2304N32 r0071S2336N32
private theorem r0071S2368N64 : Budget r0071Packed 71 r0071Den 2368 64 4 := @join r0071Packed 71 r0071Den 2368 32 32 2 2 r0071S2368N32 r0071S2400N32
private theorem r0071S2432N64 : Budget r0071Packed 71 r0071Den 2432 64 4 := @join r0071Packed 71 r0071Den 2432 32 32 2 2 r0071S2432N32 r0071S2464N32
private theorem r0071S2496N64 : Budget r0071Packed 71 r0071Den 2496 64 4 := @join r0071Packed 71 r0071Den 2496 32 32 2 2 r0071S2496N32 r0071S2528N32
private theorem r0071S2560N64 : Budget r0071Packed 71 r0071Den 2560 64 4 := @join r0071Packed 71 r0071Den 2560 32 32 2 2 r0071S2560N32 r0071S2592N32
private theorem r0071S2624N64 : Budget r0071Packed 71 r0071Den 2624 64 4 := @join r0071Packed 71 r0071Den 2624 32 32 2 2 r0071S2624N32 r0071S2656N32
private theorem r0071S2304N128 : Budget r0071Packed 71 r0071Den 2304 128 8 := @join r0071Packed 71 r0071Den 2304 64 64 4 4 r0071S2304N64 r0071S2368N64
private theorem r0071S2432N128 : Budget r0071Packed 71 r0071Den 2432 128 8 := @join r0071Packed 71 r0071Den 2432 64 64 4 4 r0071S2432N64 r0071S2496N64
private theorem r0071S2560N128 : Budget r0071Packed 71 r0071Den 2560 128 8 := @join r0071Packed 71 r0071Den 2560 64 64 4 4 r0071S2560N64 r0071S2624N64
private theorem r0071S2304N256 : Budget r0071Packed 71 r0071Den 2304 256 16 := @join r0071Packed 71 r0071Den 2304 128 128 8 8 r0071S2304N128 r0071S2432N128
private theorem r0071S2560N148 : Budget r0071Packed 71 r0071Den 2560 148 9 := @join r0071Packed 71 r0071Den 2560 128 20 8 1 r0071S2560N128 r0071S2688N20
private theorem r0071S2304N404 : Budget r0071Packed 71 r0071Den 2304 404 25 := @join r0071Packed 71 r0071Den 2304 256 148 16 9 r0071S2304N256 r0071S2560N148
theorem r0071Part3 : Budget r0071Packed 71 r0071Den 2304 404 25 := r0071S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
