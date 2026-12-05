import Round2uBatch2646Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2646G144 : Budget r2646Packed 2646 r2646Den 2304 16 1 := by decide +kernel
private theorem r2646G145 : Budget r2646Packed 2646 r2646Den 2320 16 1 := by decide +kernel
private theorem r2646G146 : Budget r2646Packed 2646 r2646Den 2336 16 1 := by decide +kernel
private theorem r2646G147 : Budget r2646Packed 2646 r2646Den 2352 16 1 := by decide +kernel
private theorem r2646G148 : Budget r2646Packed 2646 r2646Den 2368 16 4 := by decide +kernel
private theorem r2646G149 : Budget r2646Packed 2646 r2646Den 2384 16 140 := by decide +kernel
private theorem r2646G150 : Budget r2646Packed 2646 r2646Den 2400 16 60 := by decide +kernel
private theorem r2646G151 : Budget r2646Packed 2646 r2646Den 2416 16 75 := by decide +kernel
private theorem r2646G152 : Budget r2646Packed 2646 r2646Den 2432 16 74 := by decide +kernel
private theorem r2646G153 : Budget r2646Packed 2646 r2646Den 2448 16 76 := by decide +kernel
private theorem r2646G154 : Budget r2646Packed 2646 r2646Den 2464 16 43 := by decide +kernel
private theorem r2646G155 : Budget r2646Packed 2646 r2646Den 2480 16 49 := by decide +kernel
private theorem r2646G156 : Budget r2646Packed 2646 r2646Den 2496 16 62 := by decide +kernel
private theorem r2646G157 : Budget r2646Packed 2646 r2646Den 2512 16 80 := by decide +kernel
private theorem r2646G158 : Budget r2646Packed 2646 r2646Den 2528 16 67 := by decide +kernel
private theorem r2646G159 : Budget r2646Packed 2646 r2646Den 2544 16 121 := by decide +kernel
private theorem r2646G160 : Budget r2646Packed 2646 r2646Den 2560 16 140 := by decide +kernel
private theorem r2646G161 : Budget r2646Packed 2646 r2646Den 2576 16 179 := by decide +kernel
private theorem r2646G162 : Budget r2646Packed 2646 r2646Den 2592 16 161 := by decide +kernel
private theorem r2646G163 : Budget r2646Packed 2646 r2646Den 2608 16 236 := by decide +kernel
private theorem r2646G164 : Budget r2646Packed 2646 r2646Den 2624 16 305 := by decide +kernel
private theorem r2646G165 : Budget r2646Packed 2646 r2646Den 2640 16 393 := by decide +kernel
private theorem r2646G166 : Budget r2646Packed 2646 r2646Den 2656 16 347 := by decide +kernel
private theorem r2646G167 : Budget r2646Packed 2646 r2646Den 2672 16 356 := by decide +kernel
private theorem r2646G168 : Budget r2646Packed 2646 r2646Den 2688 16 11 := by decide +kernel
private theorem r2646G169 : Budget r2646Packed 2646 r2646Den 2704 4 0 := by decide +kernel
private theorem r2646S2304N32 : Budget r2646Packed 2646 r2646Den 2304 32 2 := @join r2646Packed 2646 r2646Den 2304 16 16 1 1 r2646G144 r2646G145
private theorem r2646S2336N32 : Budget r2646Packed 2646 r2646Den 2336 32 2 := @join r2646Packed 2646 r2646Den 2336 16 16 1 1 r2646G146 r2646G147
private theorem r2646S2368N32 : Budget r2646Packed 2646 r2646Den 2368 32 144 := @join r2646Packed 2646 r2646Den 2368 16 16 4 140 r2646G148 r2646G149
private theorem r2646S2400N32 : Budget r2646Packed 2646 r2646Den 2400 32 135 := @join r2646Packed 2646 r2646Den 2400 16 16 60 75 r2646G150 r2646G151
private theorem r2646S2432N32 : Budget r2646Packed 2646 r2646Den 2432 32 150 := @join r2646Packed 2646 r2646Den 2432 16 16 74 76 r2646G152 r2646G153
private theorem r2646S2464N32 : Budget r2646Packed 2646 r2646Den 2464 32 92 := @join r2646Packed 2646 r2646Den 2464 16 16 43 49 r2646G154 r2646G155
private theorem r2646S2496N32 : Budget r2646Packed 2646 r2646Den 2496 32 142 := @join r2646Packed 2646 r2646Den 2496 16 16 62 80 r2646G156 r2646G157
private theorem r2646S2528N32 : Budget r2646Packed 2646 r2646Den 2528 32 188 := @join r2646Packed 2646 r2646Den 2528 16 16 67 121 r2646G158 r2646G159
private theorem r2646S2560N32 : Budget r2646Packed 2646 r2646Den 2560 32 319 := @join r2646Packed 2646 r2646Den 2560 16 16 140 179 r2646G160 r2646G161
private theorem r2646S2592N32 : Budget r2646Packed 2646 r2646Den 2592 32 397 := @join r2646Packed 2646 r2646Den 2592 16 16 161 236 r2646G162 r2646G163
private theorem r2646S2624N32 : Budget r2646Packed 2646 r2646Den 2624 32 698 := @join r2646Packed 2646 r2646Den 2624 16 16 305 393 r2646G164 r2646G165
private theorem r2646S2656N32 : Budget r2646Packed 2646 r2646Den 2656 32 703 := @join r2646Packed 2646 r2646Den 2656 16 16 347 356 r2646G166 r2646G167
private theorem r2646S2688N20 : Budget r2646Packed 2646 r2646Den 2688 20 11 := @join r2646Packed 2646 r2646Den 2688 16 4 11 0 r2646G168 r2646G169
private theorem r2646S2304N64 : Budget r2646Packed 2646 r2646Den 2304 64 4 := @join r2646Packed 2646 r2646Den 2304 32 32 2 2 r2646S2304N32 r2646S2336N32
private theorem r2646S2368N64 : Budget r2646Packed 2646 r2646Den 2368 64 279 := @join r2646Packed 2646 r2646Den 2368 32 32 144 135 r2646S2368N32 r2646S2400N32
private theorem r2646S2432N64 : Budget r2646Packed 2646 r2646Den 2432 64 242 := @join r2646Packed 2646 r2646Den 2432 32 32 150 92 r2646S2432N32 r2646S2464N32
private theorem r2646S2496N64 : Budget r2646Packed 2646 r2646Den 2496 64 330 := @join r2646Packed 2646 r2646Den 2496 32 32 142 188 r2646S2496N32 r2646S2528N32
private theorem r2646S2560N64 : Budget r2646Packed 2646 r2646Den 2560 64 716 := @join r2646Packed 2646 r2646Den 2560 32 32 319 397 r2646S2560N32 r2646S2592N32
private theorem r2646S2624N64 : Budget r2646Packed 2646 r2646Den 2624 64 1401 := @join r2646Packed 2646 r2646Den 2624 32 32 698 703 r2646S2624N32 r2646S2656N32
private theorem r2646S2304N128 : Budget r2646Packed 2646 r2646Den 2304 128 283 := @join r2646Packed 2646 r2646Den 2304 64 64 4 279 r2646S2304N64 r2646S2368N64
private theorem r2646S2432N128 : Budget r2646Packed 2646 r2646Den 2432 128 572 := @join r2646Packed 2646 r2646Den 2432 64 64 242 330 r2646S2432N64 r2646S2496N64
private theorem r2646S2560N128 : Budget r2646Packed 2646 r2646Den 2560 128 2117 := @join r2646Packed 2646 r2646Den 2560 64 64 716 1401 r2646S2560N64 r2646S2624N64
private theorem r2646S2304N256 : Budget r2646Packed 2646 r2646Den 2304 256 855 := @join r2646Packed 2646 r2646Den 2304 128 128 283 572 r2646S2304N128 r2646S2432N128
private theorem r2646S2560N148 : Budget r2646Packed 2646 r2646Den 2560 148 2128 := @join r2646Packed 2646 r2646Den 2560 128 20 2117 11 r2646S2560N128 r2646S2688N20
private theorem r2646S2304N404 : Budget r2646Packed 2646 r2646Den 2304 404 2983 := @join r2646Packed 2646 r2646Den 2304 256 148 855 2128 r2646S2304N256 r2646S2560N148
theorem r2646Part3 : Budget r2646Packed 2646 r2646Den 2304 404 2983 := r2646S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
