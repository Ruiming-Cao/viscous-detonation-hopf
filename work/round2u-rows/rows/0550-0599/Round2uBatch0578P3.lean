import Round2uBatch0578Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0578G144 : Budget r0578Packed 578 r0578Den 2304 16 1 := by decide +kernel
private theorem r0578G145 : Budget r0578Packed 578 r0578Den 2320 16 1 := by decide +kernel
private theorem r0578G146 : Budget r0578Packed 578 r0578Den 2336 16 1 := by decide +kernel
private theorem r0578G147 : Budget r0578Packed 578 r0578Den 2352 16 1 := by decide +kernel
private theorem r0578G148 : Budget r0578Packed 578 r0578Den 2368 16 1 := by decide +kernel
private theorem r0578G149 : Budget r0578Packed 578 r0578Den 2384 16 1 := by decide +kernel
private theorem r0578G150 : Budget r0578Packed 578 r0578Den 2400 16 1 := by decide +kernel
private theorem r0578G151 : Budget r0578Packed 578 r0578Den 2416 16 1 := by decide +kernel
private theorem r0578G152 : Budget r0578Packed 578 r0578Den 2432 16 1 := by decide +kernel
private theorem r0578G153 : Budget r0578Packed 578 r0578Den 2448 16 1 := by decide +kernel
private theorem r0578G154 : Budget r0578Packed 578 r0578Den 2464 16 1 := by decide +kernel
private theorem r0578G155 : Budget r0578Packed 578 r0578Den 2480 16 1 := by decide +kernel
private theorem r0578G156 : Budget r0578Packed 578 r0578Den 2496 16 1 := by decide +kernel
private theorem r0578G157 : Budget r0578Packed 578 r0578Den 2512 16 1 := by decide +kernel
private theorem r0578G158 : Budget r0578Packed 578 r0578Den 2528 16 1 := by decide +kernel
private theorem r0578G159 : Budget r0578Packed 578 r0578Den 2544 16 1 := by decide +kernel
private theorem r0578G160 : Budget r0578Packed 578 r0578Den 2560 16 1 := by decide +kernel
private theorem r0578G161 : Budget r0578Packed 578 r0578Den 2576 16 1 := by decide +kernel
private theorem r0578G162 : Budget r0578Packed 578 r0578Den 2592 16 1 := by decide +kernel
private theorem r0578G163 : Budget r0578Packed 578 r0578Den 2608 16 1 := by decide +kernel
private theorem r0578G164 : Budget r0578Packed 578 r0578Den 2624 16 1 := by decide +kernel
private theorem r0578G165 : Budget r0578Packed 578 r0578Den 2640 16 1 := by decide +kernel
private theorem r0578G166 : Budget r0578Packed 578 r0578Den 2656 16 1 := by decide +kernel
private theorem r0578G167 : Budget r0578Packed 578 r0578Den 2672 16 1 := by decide +kernel
private theorem r0578G168 : Budget r0578Packed 578 r0578Den 2688 16 1 := by decide +kernel
private theorem r0578G169 : Budget r0578Packed 578 r0578Den 2704 4 0 := by decide +kernel
private theorem r0578S2304N32 : Budget r0578Packed 578 r0578Den 2304 32 2 := @join r0578Packed 578 r0578Den 2304 16 16 1 1 r0578G144 r0578G145
private theorem r0578S2336N32 : Budget r0578Packed 578 r0578Den 2336 32 2 := @join r0578Packed 578 r0578Den 2336 16 16 1 1 r0578G146 r0578G147
private theorem r0578S2368N32 : Budget r0578Packed 578 r0578Den 2368 32 2 := @join r0578Packed 578 r0578Den 2368 16 16 1 1 r0578G148 r0578G149
private theorem r0578S2400N32 : Budget r0578Packed 578 r0578Den 2400 32 2 := @join r0578Packed 578 r0578Den 2400 16 16 1 1 r0578G150 r0578G151
private theorem r0578S2432N32 : Budget r0578Packed 578 r0578Den 2432 32 2 := @join r0578Packed 578 r0578Den 2432 16 16 1 1 r0578G152 r0578G153
private theorem r0578S2464N32 : Budget r0578Packed 578 r0578Den 2464 32 2 := @join r0578Packed 578 r0578Den 2464 16 16 1 1 r0578G154 r0578G155
private theorem r0578S2496N32 : Budget r0578Packed 578 r0578Den 2496 32 2 := @join r0578Packed 578 r0578Den 2496 16 16 1 1 r0578G156 r0578G157
private theorem r0578S2528N32 : Budget r0578Packed 578 r0578Den 2528 32 2 := @join r0578Packed 578 r0578Den 2528 16 16 1 1 r0578G158 r0578G159
private theorem r0578S2560N32 : Budget r0578Packed 578 r0578Den 2560 32 2 := @join r0578Packed 578 r0578Den 2560 16 16 1 1 r0578G160 r0578G161
private theorem r0578S2592N32 : Budget r0578Packed 578 r0578Den 2592 32 2 := @join r0578Packed 578 r0578Den 2592 16 16 1 1 r0578G162 r0578G163
private theorem r0578S2624N32 : Budget r0578Packed 578 r0578Den 2624 32 2 := @join r0578Packed 578 r0578Den 2624 16 16 1 1 r0578G164 r0578G165
private theorem r0578S2656N32 : Budget r0578Packed 578 r0578Den 2656 32 2 := @join r0578Packed 578 r0578Den 2656 16 16 1 1 r0578G166 r0578G167
private theorem r0578S2688N20 : Budget r0578Packed 578 r0578Den 2688 20 1 := @join r0578Packed 578 r0578Den 2688 16 4 1 0 r0578G168 r0578G169
private theorem r0578S2304N64 : Budget r0578Packed 578 r0578Den 2304 64 4 := @join r0578Packed 578 r0578Den 2304 32 32 2 2 r0578S2304N32 r0578S2336N32
private theorem r0578S2368N64 : Budget r0578Packed 578 r0578Den 2368 64 4 := @join r0578Packed 578 r0578Den 2368 32 32 2 2 r0578S2368N32 r0578S2400N32
private theorem r0578S2432N64 : Budget r0578Packed 578 r0578Den 2432 64 4 := @join r0578Packed 578 r0578Den 2432 32 32 2 2 r0578S2432N32 r0578S2464N32
private theorem r0578S2496N64 : Budget r0578Packed 578 r0578Den 2496 64 4 := @join r0578Packed 578 r0578Den 2496 32 32 2 2 r0578S2496N32 r0578S2528N32
private theorem r0578S2560N64 : Budget r0578Packed 578 r0578Den 2560 64 4 := @join r0578Packed 578 r0578Den 2560 32 32 2 2 r0578S2560N32 r0578S2592N32
private theorem r0578S2624N64 : Budget r0578Packed 578 r0578Den 2624 64 4 := @join r0578Packed 578 r0578Den 2624 32 32 2 2 r0578S2624N32 r0578S2656N32
private theorem r0578S2304N128 : Budget r0578Packed 578 r0578Den 2304 128 8 := @join r0578Packed 578 r0578Den 2304 64 64 4 4 r0578S2304N64 r0578S2368N64
private theorem r0578S2432N128 : Budget r0578Packed 578 r0578Den 2432 128 8 := @join r0578Packed 578 r0578Den 2432 64 64 4 4 r0578S2432N64 r0578S2496N64
private theorem r0578S2560N128 : Budget r0578Packed 578 r0578Den 2560 128 8 := @join r0578Packed 578 r0578Den 2560 64 64 4 4 r0578S2560N64 r0578S2624N64
private theorem r0578S2304N256 : Budget r0578Packed 578 r0578Den 2304 256 16 := @join r0578Packed 578 r0578Den 2304 128 128 8 8 r0578S2304N128 r0578S2432N128
private theorem r0578S2560N148 : Budget r0578Packed 578 r0578Den 2560 148 9 := @join r0578Packed 578 r0578Den 2560 128 20 8 1 r0578S2560N128 r0578S2688N20
private theorem r0578S2304N404 : Budget r0578Packed 578 r0578Den 2304 404 25 := @join r0578Packed 578 r0578Den 2304 256 148 16 9 r0578S2304N256 r0578S2560N148
theorem r0578Part3 : Budget r0578Packed 578 r0578Den 2304 404 25 := r0578S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
