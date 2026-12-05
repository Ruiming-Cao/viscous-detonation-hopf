import Round2uBatch2694Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2694G144 : Budget r2694Packed 2694 r2694Den 2304 16 1 := by decide +kernel
private theorem r2694G145 : Budget r2694Packed 2694 r2694Den 2320 16 1 := by decide +kernel
private theorem r2694G146 : Budget r2694Packed 2694 r2694Den 2336 16 1 := by decide +kernel
private theorem r2694G147 : Budget r2694Packed 2694 r2694Den 2352 16 1 := by decide +kernel
private theorem r2694G148 : Budget r2694Packed 2694 r2694Den 2368 16 1 := by decide +kernel
private theorem r2694G149 : Budget r2694Packed 2694 r2694Den 2384 16 80 := by decide +kernel
private theorem r2694G150 : Budget r2694Packed 2694 r2694Den 2400 16 53 := by decide +kernel
private theorem r2694G151 : Budget r2694Packed 2694 r2694Den 2416 16 31 := by decide +kernel
private theorem r2694G152 : Budget r2694Packed 2694 r2694Den 2432 16 47 := by decide +kernel
private theorem r2694G153 : Budget r2694Packed 2694 r2694Den 2448 16 37 := by decide +kernel
private theorem r2694G154 : Budget r2694Packed 2694 r2694Den 2464 16 44 := by decide +kernel
private theorem r2694G155 : Budget r2694Packed 2694 r2694Den 2480 16 29 := by decide +kernel
private theorem r2694G156 : Budget r2694Packed 2694 r2694Den 2496 16 34 := by decide +kernel
private theorem r2694G157 : Budget r2694Packed 2694 r2694Den 2512 16 33 := by decide +kernel
private theorem r2694G158 : Budget r2694Packed 2694 r2694Den 2528 16 34 := by decide +kernel
private theorem r2694G159 : Budget r2694Packed 2694 r2694Den 2544 16 91 := by decide +kernel
private theorem r2694G160 : Budget r2694Packed 2694 r2694Den 2560 16 134 := by decide +kernel
private theorem r2694G161 : Budget r2694Packed 2694 r2694Den 2576 16 42 := by decide +kernel
private theorem r2694G162 : Budget r2694Packed 2694 r2694Den 2592 16 82 := by decide +kernel
private theorem r2694G163 : Budget r2694Packed 2694 r2694Den 2608 16 150 := by decide +kernel
private theorem r2694G164 : Budget r2694Packed 2694 r2694Den 2624 16 161 := by decide +kernel
private theorem r2694G165 : Budget r2694Packed 2694 r2694Den 2640 16 171 := by decide +kernel
private theorem r2694G166 : Budget r2694Packed 2694 r2694Den 2656 16 212 := by decide +kernel
private theorem r2694G167 : Budget r2694Packed 2694 r2694Den 2672 16 250 := by decide +kernel
private theorem r2694G168 : Budget r2694Packed 2694 r2694Den 2688 16 11 := by decide +kernel
private theorem r2694G169 : Budget r2694Packed 2694 r2694Den 2704 4 0 := by decide +kernel
private theorem r2694S2304N32 : Budget r2694Packed 2694 r2694Den 2304 32 2 := @join r2694Packed 2694 r2694Den 2304 16 16 1 1 r2694G144 r2694G145
private theorem r2694S2336N32 : Budget r2694Packed 2694 r2694Den 2336 32 2 := @join r2694Packed 2694 r2694Den 2336 16 16 1 1 r2694G146 r2694G147
private theorem r2694S2368N32 : Budget r2694Packed 2694 r2694Den 2368 32 81 := @join r2694Packed 2694 r2694Den 2368 16 16 1 80 r2694G148 r2694G149
private theorem r2694S2400N32 : Budget r2694Packed 2694 r2694Den 2400 32 84 := @join r2694Packed 2694 r2694Den 2400 16 16 53 31 r2694G150 r2694G151
private theorem r2694S2432N32 : Budget r2694Packed 2694 r2694Den 2432 32 84 := @join r2694Packed 2694 r2694Den 2432 16 16 47 37 r2694G152 r2694G153
private theorem r2694S2464N32 : Budget r2694Packed 2694 r2694Den 2464 32 73 := @join r2694Packed 2694 r2694Den 2464 16 16 44 29 r2694G154 r2694G155
private theorem r2694S2496N32 : Budget r2694Packed 2694 r2694Den 2496 32 67 := @join r2694Packed 2694 r2694Den 2496 16 16 34 33 r2694G156 r2694G157
private theorem r2694S2528N32 : Budget r2694Packed 2694 r2694Den 2528 32 125 := @join r2694Packed 2694 r2694Den 2528 16 16 34 91 r2694G158 r2694G159
private theorem r2694S2560N32 : Budget r2694Packed 2694 r2694Den 2560 32 176 := @join r2694Packed 2694 r2694Den 2560 16 16 134 42 r2694G160 r2694G161
private theorem r2694S2592N32 : Budget r2694Packed 2694 r2694Den 2592 32 232 := @join r2694Packed 2694 r2694Den 2592 16 16 82 150 r2694G162 r2694G163
private theorem r2694S2624N32 : Budget r2694Packed 2694 r2694Den 2624 32 332 := @join r2694Packed 2694 r2694Den 2624 16 16 161 171 r2694G164 r2694G165
private theorem r2694S2656N32 : Budget r2694Packed 2694 r2694Den 2656 32 462 := @join r2694Packed 2694 r2694Den 2656 16 16 212 250 r2694G166 r2694G167
private theorem r2694S2688N20 : Budget r2694Packed 2694 r2694Den 2688 20 11 := @join r2694Packed 2694 r2694Den 2688 16 4 11 0 r2694G168 r2694G169
private theorem r2694S2304N64 : Budget r2694Packed 2694 r2694Den 2304 64 4 := @join r2694Packed 2694 r2694Den 2304 32 32 2 2 r2694S2304N32 r2694S2336N32
private theorem r2694S2368N64 : Budget r2694Packed 2694 r2694Den 2368 64 165 := @join r2694Packed 2694 r2694Den 2368 32 32 81 84 r2694S2368N32 r2694S2400N32
private theorem r2694S2432N64 : Budget r2694Packed 2694 r2694Den 2432 64 157 := @join r2694Packed 2694 r2694Den 2432 32 32 84 73 r2694S2432N32 r2694S2464N32
private theorem r2694S2496N64 : Budget r2694Packed 2694 r2694Den 2496 64 192 := @join r2694Packed 2694 r2694Den 2496 32 32 67 125 r2694S2496N32 r2694S2528N32
private theorem r2694S2560N64 : Budget r2694Packed 2694 r2694Den 2560 64 408 := @join r2694Packed 2694 r2694Den 2560 32 32 176 232 r2694S2560N32 r2694S2592N32
private theorem r2694S2624N64 : Budget r2694Packed 2694 r2694Den 2624 64 794 := @join r2694Packed 2694 r2694Den 2624 32 32 332 462 r2694S2624N32 r2694S2656N32
private theorem r2694S2304N128 : Budget r2694Packed 2694 r2694Den 2304 128 169 := @join r2694Packed 2694 r2694Den 2304 64 64 4 165 r2694S2304N64 r2694S2368N64
private theorem r2694S2432N128 : Budget r2694Packed 2694 r2694Den 2432 128 349 := @join r2694Packed 2694 r2694Den 2432 64 64 157 192 r2694S2432N64 r2694S2496N64
private theorem r2694S2560N128 : Budget r2694Packed 2694 r2694Den 2560 128 1202 := @join r2694Packed 2694 r2694Den 2560 64 64 408 794 r2694S2560N64 r2694S2624N64
private theorem r2694S2304N256 : Budget r2694Packed 2694 r2694Den 2304 256 518 := @join r2694Packed 2694 r2694Den 2304 128 128 169 349 r2694S2304N128 r2694S2432N128
private theorem r2694S2560N148 : Budget r2694Packed 2694 r2694Den 2560 148 1213 := @join r2694Packed 2694 r2694Den 2560 128 20 1202 11 r2694S2560N128 r2694S2688N20
private theorem r2694S2304N404 : Budget r2694Packed 2694 r2694Den 2304 404 1731 := @join r2694Packed 2694 r2694Den 2304 256 148 518 1213 r2694S2304N256 r2694S2560N148
theorem r2694Part3 : Budget r2694Packed 2694 r2694Den 2304 404 1731 := r2694S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
