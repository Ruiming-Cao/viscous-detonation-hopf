import Round2uBatch2462Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2462G144 : Budget r2462Packed 2462 r2462Den 2304 16 1 := by decide +kernel
private theorem r2462G145 : Budget r2462Packed 2462 r2462Den 2320 16 1 := by decide +kernel
private theorem r2462G146 : Budget r2462Packed 2462 r2462Den 2336 16 1 := by decide +kernel
private theorem r2462G147 : Budget r2462Packed 2462 r2462Den 2352 16 1 := by decide +kernel
private theorem r2462G148 : Budget r2462Packed 2462 r2462Den 2368 16 3 := by decide +kernel
private theorem r2462G149 : Budget r2462Packed 2462 r2462Den 2384 16 213 := by decide +kernel
private theorem r2462G150 : Budget r2462Packed 2462 r2462Den 2400 16 136 := by decide +kernel
private theorem r2462G151 : Budget r2462Packed 2462 r2462Den 2416 16 141 := by decide +kernel
private theorem r2462G152 : Budget r2462Packed 2462 r2462Den 2432 16 141 := by decide +kernel
private theorem r2462G153 : Budget r2462Packed 2462 r2462Den 2448 16 139 := by decide +kernel
private theorem r2462G154 : Budget r2462Packed 2462 r2462Den 2464 16 73 := by decide +kernel
private theorem r2462G155 : Budget r2462Packed 2462 r2462Den 2480 16 94 := by decide +kernel
private theorem r2462G156 : Budget r2462Packed 2462 r2462Den 2496 16 119 := by decide +kernel
private theorem r2462G157 : Budget r2462Packed 2462 r2462Den 2512 16 141 := by decide +kernel
private theorem r2462G158 : Budget r2462Packed 2462 r2462Den 2528 16 143 := by decide +kernel
private theorem r2462G159 : Budget r2462Packed 2462 r2462Den 2544 16 159 := by decide +kernel
private theorem r2462G160 : Budget r2462Packed 2462 r2462Den 2560 16 192 := by decide +kernel
private theorem r2462G161 : Budget r2462Packed 2462 r2462Den 2576 16 130 := by decide +kernel
private theorem r2462G162 : Budget r2462Packed 2462 r2462Den 2592 16 409 := by decide +kernel
private theorem r2462G163 : Budget r2462Packed 2462 r2462Den 2608 16 446 := by decide +kernel
private theorem r2462G164 : Budget r2462Packed 2462 r2462Den 2624 16 594 := by decide +kernel
private theorem r2462G165 : Budget r2462Packed 2462 r2462Den 2640 16 275 := by decide +kernel
private theorem r2462G166 : Budget r2462Packed 2462 r2462Den 2656 16 601 := by decide +kernel
private theorem r2462G167 : Budget r2462Packed 2462 r2462Den 2672 16 627 := by decide +kernel
private theorem r2462G168 : Budget r2462Packed 2462 r2462Den 2688 16 16 := by decide +kernel
private theorem r2462G169 : Budget r2462Packed 2462 r2462Den 2704 4 0 := by decide +kernel
private theorem r2462S2304N32 : Budget r2462Packed 2462 r2462Den 2304 32 2 := @join r2462Packed 2462 r2462Den 2304 16 16 1 1 r2462G144 r2462G145
private theorem r2462S2336N32 : Budget r2462Packed 2462 r2462Den 2336 32 2 := @join r2462Packed 2462 r2462Den 2336 16 16 1 1 r2462G146 r2462G147
private theorem r2462S2368N32 : Budget r2462Packed 2462 r2462Den 2368 32 216 := @join r2462Packed 2462 r2462Den 2368 16 16 3 213 r2462G148 r2462G149
private theorem r2462S2400N32 : Budget r2462Packed 2462 r2462Den 2400 32 277 := @join r2462Packed 2462 r2462Den 2400 16 16 136 141 r2462G150 r2462G151
private theorem r2462S2432N32 : Budget r2462Packed 2462 r2462Den 2432 32 280 := @join r2462Packed 2462 r2462Den 2432 16 16 141 139 r2462G152 r2462G153
private theorem r2462S2464N32 : Budget r2462Packed 2462 r2462Den 2464 32 167 := @join r2462Packed 2462 r2462Den 2464 16 16 73 94 r2462G154 r2462G155
private theorem r2462S2496N32 : Budget r2462Packed 2462 r2462Den 2496 32 260 := @join r2462Packed 2462 r2462Den 2496 16 16 119 141 r2462G156 r2462G157
private theorem r2462S2528N32 : Budget r2462Packed 2462 r2462Den 2528 32 302 := @join r2462Packed 2462 r2462Den 2528 16 16 143 159 r2462G158 r2462G159
private theorem r2462S2560N32 : Budget r2462Packed 2462 r2462Den 2560 32 322 := @join r2462Packed 2462 r2462Den 2560 16 16 192 130 r2462G160 r2462G161
private theorem r2462S2592N32 : Budget r2462Packed 2462 r2462Den 2592 32 855 := @join r2462Packed 2462 r2462Den 2592 16 16 409 446 r2462G162 r2462G163
private theorem r2462S2624N32 : Budget r2462Packed 2462 r2462Den 2624 32 869 := @join r2462Packed 2462 r2462Den 2624 16 16 594 275 r2462G164 r2462G165
private theorem r2462S2656N32 : Budget r2462Packed 2462 r2462Den 2656 32 1228 := @join r2462Packed 2462 r2462Den 2656 16 16 601 627 r2462G166 r2462G167
private theorem r2462S2688N20 : Budget r2462Packed 2462 r2462Den 2688 20 16 := @join r2462Packed 2462 r2462Den 2688 16 4 16 0 r2462G168 r2462G169
private theorem r2462S2304N64 : Budget r2462Packed 2462 r2462Den 2304 64 4 := @join r2462Packed 2462 r2462Den 2304 32 32 2 2 r2462S2304N32 r2462S2336N32
private theorem r2462S2368N64 : Budget r2462Packed 2462 r2462Den 2368 64 493 := @join r2462Packed 2462 r2462Den 2368 32 32 216 277 r2462S2368N32 r2462S2400N32
private theorem r2462S2432N64 : Budget r2462Packed 2462 r2462Den 2432 64 447 := @join r2462Packed 2462 r2462Den 2432 32 32 280 167 r2462S2432N32 r2462S2464N32
private theorem r2462S2496N64 : Budget r2462Packed 2462 r2462Den 2496 64 562 := @join r2462Packed 2462 r2462Den 2496 32 32 260 302 r2462S2496N32 r2462S2528N32
private theorem r2462S2560N64 : Budget r2462Packed 2462 r2462Den 2560 64 1177 := @join r2462Packed 2462 r2462Den 2560 32 32 322 855 r2462S2560N32 r2462S2592N32
private theorem r2462S2624N64 : Budget r2462Packed 2462 r2462Den 2624 64 2097 := @join r2462Packed 2462 r2462Den 2624 32 32 869 1228 r2462S2624N32 r2462S2656N32
private theorem r2462S2304N128 : Budget r2462Packed 2462 r2462Den 2304 128 497 := @join r2462Packed 2462 r2462Den 2304 64 64 4 493 r2462S2304N64 r2462S2368N64
private theorem r2462S2432N128 : Budget r2462Packed 2462 r2462Den 2432 128 1009 := @join r2462Packed 2462 r2462Den 2432 64 64 447 562 r2462S2432N64 r2462S2496N64
private theorem r2462S2560N128 : Budget r2462Packed 2462 r2462Den 2560 128 3274 := @join r2462Packed 2462 r2462Den 2560 64 64 1177 2097 r2462S2560N64 r2462S2624N64
private theorem r2462S2304N256 : Budget r2462Packed 2462 r2462Den 2304 256 1506 := @join r2462Packed 2462 r2462Den 2304 128 128 497 1009 r2462S2304N128 r2462S2432N128
private theorem r2462S2560N148 : Budget r2462Packed 2462 r2462Den 2560 148 3290 := @join r2462Packed 2462 r2462Den 2560 128 20 3274 16 r2462S2560N128 r2462S2688N20
private theorem r2462S2304N404 : Budget r2462Packed 2462 r2462Den 2304 404 4796 := @join r2462Packed 2462 r2462Den 2304 256 148 1506 3290 r2462S2304N256 r2462S2560N148
theorem r2462Part3 : Budget r2462Packed 2462 r2462Den 2304 404 4796 := r2462S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
