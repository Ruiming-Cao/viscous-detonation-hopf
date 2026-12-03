import Round2uBatch0016Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0016G144 : Budget r0016Packed 16 r0016Den 2304 16 1 := by decide +kernel
private theorem r0016G145 : Budget r0016Packed 16 r0016Den 2320 16 1 := by decide +kernel
private theorem r0016G146 : Budget r0016Packed 16 r0016Den 2336 16 1 := by decide +kernel
private theorem r0016G147 : Budget r0016Packed 16 r0016Den 2352 16 1 := by decide +kernel
private theorem r0016G148 : Budget r0016Packed 16 r0016Den 2368 16 1 := by decide +kernel
private theorem r0016G149 : Budget r0016Packed 16 r0016Den 2384 16 1 := by decide +kernel
private theorem r0016G150 : Budget r0016Packed 16 r0016Den 2400 16 1 := by decide +kernel
private theorem r0016G151 : Budget r0016Packed 16 r0016Den 2416 16 1 := by decide +kernel
private theorem r0016G152 : Budget r0016Packed 16 r0016Den 2432 16 1 := by decide +kernel
private theorem r0016G153 : Budget r0016Packed 16 r0016Den 2448 16 1 := by decide +kernel
private theorem r0016G154 : Budget r0016Packed 16 r0016Den 2464 16 1 := by decide +kernel
private theorem r0016G155 : Budget r0016Packed 16 r0016Den 2480 16 1 := by decide +kernel
private theorem r0016G156 : Budget r0016Packed 16 r0016Den 2496 16 1 := by decide +kernel
private theorem r0016G157 : Budget r0016Packed 16 r0016Den 2512 16 1 := by decide +kernel
private theorem r0016G158 : Budget r0016Packed 16 r0016Den 2528 16 1 := by decide +kernel
private theorem r0016G159 : Budget r0016Packed 16 r0016Den 2544 16 1 := by decide +kernel
private theorem r0016G160 : Budget r0016Packed 16 r0016Den 2560 16 1 := by decide +kernel
private theorem r0016G161 : Budget r0016Packed 16 r0016Den 2576 16 1 := by decide +kernel
private theorem r0016G162 : Budget r0016Packed 16 r0016Den 2592 16 1 := by decide +kernel
private theorem r0016G163 : Budget r0016Packed 16 r0016Den 2608 16 1 := by decide +kernel
private theorem r0016G164 : Budget r0016Packed 16 r0016Den 2624 16 1 := by decide +kernel
private theorem r0016G165 : Budget r0016Packed 16 r0016Den 2640 16 1 := by decide +kernel
private theorem r0016G166 : Budget r0016Packed 16 r0016Den 2656 16 1 := by decide +kernel
private theorem r0016G167 : Budget r0016Packed 16 r0016Den 2672 16 1 := by decide +kernel
private theorem r0016G168 : Budget r0016Packed 16 r0016Den 2688 16 1 := by decide +kernel
private theorem r0016G169 : Budget r0016Packed 16 r0016Den 2704 4 0 := by decide +kernel
private theorem r0016S2304N32 : Budget r0016Packed 16 r0016Den 2304 32 2 := @join r0016Packed 16 r0016Den 2304 16 16 1 1 r0016G144 r0016G145
private theorem r0016S2336N32 : Budget r0016Packed 16 r0016Den 2336 32 2 := @join r0016Packed 16 r0016Den 2336 16 16 1 1 r0016G146 r0016G147
private theorem r0016S2368N32 : Budget r0016Packed 16 r0016Den 2368 32 2 := @join r0016Packed 16 r0016Den 2368 16 16 1 1 r0016G148 r0016G149
private theorem r0016S2400N32 : Budget r0016Packed 16 r0016Den 2400 32 2 := @join r0016Packed 16 r0016Den 2400 16 16 1 1 r0016G150 r0016G151
private theorem r0016S2432N32 : Budget r0016Packed 16 r0016Den 2432 32 2 := @join r0016Packed 16 r0016Den 2432 16 16 1 1 r0016G152 r0016G153
private theorem r0016S2464N32 : Budget r0016Packed 16 r0016Den 2464 32 2 := @join r0016Packed 16 r0016Den 2464 16 16 1 1 r0016G154 r0016G155
private theorem r0016S2496N32 : Budget r0016Packed 16 r0016Den 2496 32 2 := @join r0016Packed 16 r0016Den 2496 16 16 1 1 r0016G156 r0016G157
private theorem r0016S2528N32 : Budget r0016Packed 16 r0016Den 2528 32 2 := @join r0016Packed 16 r0016Den 2528 16 16 1 1 r0016G158 r0016G159
private theorem r0016S2560N32 : Budget r0016Packed 16 r0016Den 2560 32 2 := @join r0016Packed 16 r0016Den 2560 16 16 1 1 r0016G160 r0016G161
private theorem r0016S2592N32 : Budget r0016Packed 16 r0016Den 2592 32 2 := @join r0016Packed 16 r0016Den 2592 16 16 1 1 r0016G162 r0016G163
private theorem r0016S2624N32 : Budget r0016Packed 16 r0016Den 2624 32 2 := @join r0016Packed 16 r0016Den 2624 16 16 1 1 r0016G164 r0016G165
private theorem r0016S2656N32 : Budget r0016Packed 16 r0016Den 2656 32 2 := @join r0016Packed 16 r0016Den 2656 16 16 1 1 r0016G166 r0016G167
private theorem r0016S2688N20 : Budget r0016Packed 16 r0016Den 2688 20 1 := @join r0016Packed 16 r0016Den 2688 16 4 1 0 r0016G168 r0016G169
private theorem r0016S2304N64 : Budget r0016Packed 16 r0016Den 2304 64 4 := @join r0016Packed 16 r0016Den 2304 32 32 2 2 r0016S2304N32 r0016S2336N32
private theorem r0016S2368N64 : Budget r0016Packed 16 r0016Den 2368 64 4 := @join r0016Packed 16 r0016Den 2368 32 32 2 2 r0016S2368N32 r0016S2400N32
private theorem r0016S2432N64 : Budget r0016Packed 16 r0016Den 2432 64 4 := @join r0016Packed 16 r0016Den 2432 32 32 2 2 r0016S2432N32 r0016S2464N32
private theorem r0016S2496N64 : Budget r0016Packed 16 r0016Den 2496 64 4 := @join r0016Packed 16 r0016Den 2496 32 32 2 2 r0016S2496N32 r0016S2528N32
private theorem r0016S2560N64 : Budget r0016Packed 16 r0016Den 2560 64 4 := @join r0016Packed 16 r0016Den 2560 32 32 2 2 r0016S2560N32 r0016S2592N32
private theorem r0016S2624N64 : Budget r0016Packed 16 r0016Den 2624 64 4 := @join r0016Packed 16 r0016Den 2624 32 32 2 2 r0016S2624N32 r0016S2656N32
private theorem r0016S2304N128 : Budget r0016Packed 16 r0016Den 2304 128 8 := @join r0016Packed 16 r0016Den 2304 64 64 4 4 r0016S2304N64 r0016S2368N64
private theorem r0016S2432N128 : Budget r0016Packed 16 r0016Den 2432 128 8 := @join r0016Packed 16 r0016Den 2432 64 64 4 4 r0016S2432N64 r0016S2496N64
private theorem r0016S2560N128 : Budget r0016Packed 16 r0016Den 2560 128 8 := @join r0016Packed 16 r0016Den 2560 64 64 4 4 r0016S2560N64 r0016S2624N64
private theorem r0016S2304N256 : Budget r0016Packed 16 r0016Den 2304 256 16 := @join r0016Packed 16 r0016Den 2304 128 128 8 8 r0016S2304N128 r0016S2432N128
private theorem r0016S2560N148 : Budget r0016Packed 16 r0016Den 2560 148 9 := @join r0016Packed 16 r0016Den 2560 128 20 8 1 r0016S2560N128 r0016S2688N20
private theorem r0016S2304N404 : Budget r0016Packed 16 r0016Den 2304 404 25 := @join r0016Packed 16 r0016Den 2304 256 148 16 9 r0016S2304N256 r0016S2560N148
theorem r0016Part3 : Budget r0016Packed 16 r0016Den 2304 404 25 := r0016S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
