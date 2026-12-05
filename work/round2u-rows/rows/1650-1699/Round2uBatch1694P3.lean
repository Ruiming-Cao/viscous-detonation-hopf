import Round2uBatch1694Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1694G144 : Budget r1694Packed 1694 r1694Den 2304 16 2 := by decide +kernel
private theorem r1694G145 : Budget r1694Packed 1694 r1694Den 2320 16 1 := by decide +kernel
private theorem r1694G146 : Budget r1694Packed 1694 r1694Den 2336 16 1 := by decide +kernel
private theorem r1694G147 : Budget r1694Packed 1694 r1694Den 2352 16 1 := by decide +kernel
private theorem r1694G148 : Budget r1694Packed 1694 r1694Den 2368 16 1 := by decide +kernel
private theorem r1694G149 : Budget r1694Packed 1694 r1694Den 2384 16 1 := by decide +kernel
private theorem r1694G150 : Budget r1694Packed 1694 r1694Den 2400 16 1 := by decide +kernel
private theorem r1694G151 : Budget r1694Packed 1694 r1694Den 2416 16 1 := by decide +kernel
private theorem r1694G152 : Budget r1694Packed 1694 r1694Den 2432 16 1 := by decide +kernel
private theorem r1694G153 : Budget r1694Packed 1694 r1694Den 2448 16 1 := by decide +kernel
private theorem r1694G154 : Budget r1694Packed 1694 r1694Den 2464 16 1 := by decide +kernel
private theorem r1694G155 : Budget r1694Packed 1694 r1694Den 2480 16 1 := by decide +kernel
private theorem r1694G156 : Budget r1694Packed 1694 r1694Den 2496 16 1 := by decide +kernel
private theorem r1694G157 : Budget r1694Packed 1694 r1694Den 2512 16 1 := by decide +kernel
private theorem r1694G158 : Budget r1694Packed 1694 r1694Den 2528 16 1 := by decide +kernel
private theorem r1694G159 : Budget r1694Packed 1694 r1694Den 2544 16 1 := by decide +kernel
private theorem r1694G160 : Budget r1694Packed 1694 r1694Den 2560 16 1 := by decide +kernel
private theorem r1694G161 : Budget r1694Packed 1694 r1694Den 2576 16 1 := by decide +kernel
private theorem r1694G162 : Budget r1694Packed 1694 r1694Den 2592 16 1 := by decide +kernel
private theorem r1694G163 : Budget r1694Packed 1694 r1694Den 2608 16 1 := by decide +kernel
private theorem r1694G164 : Budget r1694Packed 1694 r1694Den 2624 16 1 := by decide +kernel
private theorem r1694G165 : Budget r1694Packed 1694 r1694Den 2640 16 1 := by decide +kernel
private theorem r1694G166 : Budget r1694Packed 1694 r1694Den 2656 16 1 := by decide +kernel
private theorem r1694G167 : Budget r1694Packed 1694 r1694Den 2672 16 1 := by decide +kernel
private theorem r1694G168 : Budget r1694Packed 1694 r1694Den 2688 16 1 := by decide +kernel
private theorem r1694G169 : Budget r1694Packed 1694 r1694Den 2704 4 0 := by decide +kernel
private theorem r1694S2304N32 : Budget r1694Packed 1694 r1694Den 2304 32 3 := @join r1694Packed 1694 r1694Den 2304 16 16 2 1 r1694G144 r1694G145
private theorem r1694S2336N32 : Budget r1694Packed 1694 r1694Den 2336 32 2 := @join r1694Packed 1694 r1694Den 2336 16 16 1 1 r1694G146 r1694G147
private theorem r1694S2368N32 : Budget r1694Packed 1694 r1694Den 2368 32 2 := @join r1694Packed 1694 r1694Den 2368 16 16 1 1 r1694G148 r1694G149
private theorem r1694S2400N32 : Budget r1694Packed 1694 r1694Den 2400 32 2 := @join r1694Packed 1694 r1694Den 2400 16 16 1 1 r1694G150 r1694G151
private theorem r1694S2432N32 : Budget r1694Packed 1694 r1694Den 2432 32 2 := @join r1694Packed 1694 r1694Den 2432 16 16 1 1 r1694G152 r1694G153
private theorem r1694S2464N32 : Budget r1694Packed 1694 r1694Den 2464 32 2 := @join r1694Packed 1694 r1694Den 2464 16 16 1 1 r1694G154 r1694G155
private theorem r1694S2496N32 : Budget r1694Packed 1694 r1694Den 2496 32 2 := @join r1694Packed 1694 r1694Den 2496 16 16 1 1 r1694G156 r1694G157
private theorem r1694S2528N32 : Budget r1694Packed 1694 r1694Den 2528 32 2 := @join r1694Packed 1694 r1694Den 2528 16 16 1 1 r1694G158 r1694G159
private theorem r1694S2560N32 : Budget r1694Packed 1694 r1694Den 2560 32 2 := @join r1694Packed 1694 r1694Den 2560 16 16 1 1 r1694G160 r1694G161
private theorem r1694S2592N32 : Budget r1694Packed 1694 r1694Den 2592 32 2 := @join r1694Packed 1694 r1694Den 2592 16 16 1 1 r1694G162 r1694G163
private theorem r1694S2624N32 : Budget r1694Packed 1694 r1694Den 2624 32 2 := @join r1694Packed 1694 r1694Den 2624 16 16 1 1 r1694G164 r1694G165
private theorem r1694S2656N32 : Budget r1694Packed 1694 r1694Den 2656 32 2 := @join r1694Packed 1694 r1694Den 2656 16 16 1 1 r1694G166 r1694G167
private theorem r1694S2688N20 : Budget r1694Packed 1694 r1694Den 2688 20 1 := @join r1694Packed 1694 r1694Den 2688 16 4 1 0 r1694G168 r1694G169
private theorem r1694S2304N64 : Budget r1694Packed 1694 r1694Den 2304 64 5 := @join r1694Packed 1694 r1694Den 2304 32 32 3 2 r1694S2304N32 r1694S2336N32
private theorem r1694S2368N64 : Budget r1694Packed 1694 r1694Den 2368 64 4 := @join r1694Packed 1694 r1694Den 2368 32 32 2 2 r1694S2368N32 r1694S2400N32
private theorem r1694S2432N64 : Budget r1694Packed 1694 r1694Den 2432 64 4 := @join r1694Packed 1694 r1694Den 2432 32 32 2 2 r1694S2432N32 r1694S2464N32
private theorem r1694S2496N64 : Budget r1694Packed 1694 r1694Den 2496 64 4 := @join r1694Packed 1694 r1694Den 2496 32 32 2 2 r1694S2496N32 r1694S2528N32
private theorem r1694S2560N64 : Budget r1694Packed 1694 r1694Den 2560 64 4 := @join r1694Packed 1694 r1694Den 2560 32 32 2 2 r1694S2560N32 r1694S2592N32
private theorem r1694S2624N64 : Budget r1694Packed 1694 r1694Den 2624 64 4 := @join r1694Packed 1694 r1694Den 2624 32 32 2 2 r1694S2624N32 r1694S2656N32
private theorem r1694S2304N128 : Budget r1694Packed 1694 r1694Den 2304 128 9 := @join r1694Packed 1694 r1694Den 2304 64 64 5 4 r1694S2304N64 r1694S2368N64
private theorem r1694S2432N128 : Budget r1694Packed 1694 r1694Den 2432 128 8 := @join r1694Packed 1694 r1694Den 2432 64 64 4 4 r1694S2432N64 r1694S2496N64
private theorem r1694S2560N128 : Budget r1694Packed 1694 r1694Den 2560 128 8 := @join r1694Packed 1694 r1694Den 2560 64 64 4 4 r1694S2560N64 r1694S2624N64
private theorem r1694S2304N256 : Budget r1694Packed 1694 r1694Den 2304 256 17 := @join r1694Packed 1694 r1694Den 2304 128 128 9 8 r1694S2304N128 r1694S2432N128
private theorem r1694S2560N148 : Budget r1694Packed 1694 r1694Den 2560 148 9 := @join r1694Packed 1694 r1694Den 2560 128 20 8 1 r1694S2560N128 r1694S2688N20
private theorem r1694S2304N404 : Budget r1694Packed 1694 r1694Den 2304 404 26 := @join r1694Packed 1694 r1694Den 2304 256 148 17 9 r1694S2304N256 r1694S2560N148
theorem r1694Part3 : Budget r1694Packed 1694 r1694Den 2304 404 26 := r1694S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
