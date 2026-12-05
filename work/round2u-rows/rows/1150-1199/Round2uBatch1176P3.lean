import Round2uBatch1176Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1176G144 : Budget r1176Packed 1176 r1176Den 2304 16 1 := by decide +kernel
private theorem r1176G145 : Budget r1176Packed 1176 r1176Den 2320 16 1 := by decide +kernel
private theorem r1176G146 : Budget r1176Packed 1176 r1176Den 2336 16 1 := by decide +kernel
private theorem r1176G147 : Budget r1176Packed 1176 r1176Den 2352 16 1 := by decide +kernel
private theorem r1176G148 : Budget r1176Packed 1176 r1176Den 2368 16 1 := by decide +kernel
private theorem r1176G149 : Budget r1176Packed 1176 r1176Den 2384 16 1 := by decide +kernel
private theorem r1176G150 : Budget r1176Packed 1176 r1176Den 2400 16 1 := by decide +kernel
private theorem r1176G151 : Budget r1176Packed 1176 r1176Den 2416 16 1 := by decide +kernel
private theorem r1176G152 : Budget r1176Packed 1176 r1176Den 2432 16 1 := by decide +kernel
private theorem r1176G153 : Budget r1176Packed 1176 r1176Den 2448 16 1 := by decide +kernel
private theorem r1176G154 : Budget r1176Packed 1176 r1176Den 2464 16 1 := by decide +kernel
private theorem r1176G155 : Budget r1176Packed 1176 r1176Den 2480 16 1 := by decide +kernel
private theorem r1176G156 : Budget r1176Packed 1176 r1176Den 2496 16 1 := by decide +kernel
private theorem r1176G157 : Budget r1176Packed 1176 r1176Den 2512 16 1 := by decide +kernel
private theorem r1176G158 : Budget r1176Packed 1176 r1176Den 2528 16 1 := by decide +kernel
private theorem r1176G159 : Budget r1176Packed 1176 r1176Den 2544 16 1 := by decide +kernel
private theorem r1176G160 : Budget r1176Packed 1176 r1176Den 2560 16 1 := by decide +kernel
private theorem r1176G161 : Budget r1176Packed 1176 r1176Den 2576 16 1 := by decide +kernel
private theorem r1176G162 : Budget r1176Packed 1176 r1176Den 2592 16 1 := by decide +kernel
private theorem r1176G163 : Budget r1176Packed 1176 r1176Den 2608 16 1 := by decide +kernel
private theorem r1176G164 : Budget r1176Packed 1176 r1176Den 2624 16 1 := by decide +kernel
private theorem r1176G165 : Budget r1176Packed 1176 r1176Den 2640 16 1 := by decide +kernel
private theorem r1176G166 : Budget r1176Packed 1176 r1176Den 2656 16 1 := by decide +kernel
private theorem r1176G167 : Budget r1176Packed 1176 r1176Den 2672 16 1 := by decide +kernel
private theorem r1176G168 : Budget r1176Packed 1176 r1176Den 2688 16 1 := by decide +kernel
private theorem r1176G169 : Budget r1176Packed 1176 r1176Den 2704 4 0 := by decide +kernel
private theorem r1176S2304N32 : Budget r1176Packed 1176 r1176Den 2304 32 2 := @join r1176Packed 1176 r1176Den 2304 16 16 1 1 r1176G144 r1176G145
private theorem r1176S2336N32 : Budget r1176Packed 1176 r1176Den 2336 32 2 := @join r1176Packed 1176 r1176Den 2336 16 16 1 1 r1176G146 r1176G147
private theorem r1176S2368N32 : Budget r1176Packed 1176 r1176Den 2368 32 2 := @join r1176Packed 1176 r1176Den 2368 16 16 1 1 r1176G148 r1176G149
private theorem r1176S2400N32 : Budget r1176Packed 1176 r1176Den 2400 32 2 := @join r1176Packed 1176 r1176Den 2400 16 16 1 1 r1176G150 r1176G151
private theorem r1176S2432N32 : Budget r1176Packed 1176 r1176Den 2432 32 2 := @join r1176Packed 1176 r1176Den 2432 16 16 1 1 r1176G152 r1176G153
private theorem r1176S2464N32 : Budget r1176Packed 1176 r1176Den 2464 32 2 := @join r1176Packed 1176 r1176Den 2464 16 16 1 1 r1176G154 r1176G155
private theorem r1176S2496N32 : Budget r1176Packed 1176 r1176Den 2496 32 2 := @join r1176Packed 1176 r1176Den 2496 16 16 1 1 r1176G156 r1176G157
private theorem r1176S2528N32 : Budget r1176Packed 1176 r1176Den 2528 32 2 := @join r1176Packed 1176 r1176Den 2528 16 16 1 1 r1176G158 r1176G159
private theorem r1176S2560N32 : Budget r1176Packed 1176 r1176Den 2560 32 2 := @join r1176Packed 1176 r1176Den 2560 16 16 1 1 r1176G160 r1176G161
private theorem r1176S2592N32 : Budget r1176Packed 1176 r1176Den 2592 32 2 := @join r1176Packed 1176 r1176Den 2592 16 16 1 1 r1176G162 r1176G163
private theorem r1176S2624N32 : Budget r1176Packed 1176 r1176Den 2624 32 2 := @join r1176Packed 1176 r1176Den 2624 16 16 1 1 r1176G164 r1176G165
private theorem r1176S2656N32 : Budget r1176Packed 1176 r1176Den 2656 32 2 := @join r1176Packed 1176 r1176Den 2656 16 16 1 1 r1176G166 r1176G167
private theorem r1176S2688N20 : Budget r1176Packed 1176 r1176Den 2688 20 1 := @join r1176Packed 1176 r1176Den 2688 16 4 1 0 r1176G168 r1176G169
private theorem r1176S2304N64 : Budget r1176Packed 1176 r1176Den 2304 64 4 := @join r1176Packed 1176 r1176Den 2304 32 32 2 2 r1176S2304N32 r1176S2336N32
private theorem r1176S2368N64 : Budget r1176Packed 1176 r1176Den 2368 64 4 := @join r1176Packed 1176 r1176Den 2368 32 32 2 2 r1176S2368N32 r1176S2400N32
private theorem r1176S2432N64 : Budget r1176Packed 1176 r1176Den 2432 64 4 := @join r1176Packed 1176 r1176Den 2432 32 32 2 2 r1176S2432N32 r1176S2464N32
private theorem r1176S2496N64 : Budget r1176Packed 1176 r1176Den 2496 64 4 := @join r1176Packed 1176 r1176Den 2496 32 32 2 2 r1176S2496N32 r1176S2528N32
private theorem r1176S2560N64 : Budget r1176Packed 1176 r1176Den 2560 64 4 := @join r1176Packed 1176 r1176Den 2560 32 32 2 2 r1176S2560N32 r1176S2592N32
private theorem r1176S2624N64 : Budget r1176Packed 1176 r1176Den 2624 64 4 := @join r1176Packed 1176 r1176Den 2624 32 32 2 2 r1176S2624N32 r1176S2656N32
private theorem r1176S2304N128 : Budget r1176Packed 1176 r1176Den 2304 128 8 := @join r1176Packed 1176 r1176Den 2304 64 64 4 4 r1176S2304N64 r1176S2368N64
private theorem r1176S2432N128 : Budget r1176Packed 1176 r1176Den 2432 128 8 := @join r1176Packed 1176 r1176Den 2432 64 64 4 4 r1176S2432N64 r1176S2496N64
private theorem r1176S2560N128 : Budget r1176Packed 1176 r1176Den 2560 128 8 := @join r1176Packed 1176 r1176Den 2560 64 64 4 4 r1176S2560N64 r1176S2624N64
private theorem r1176S2304N256 : Budget r1176Packed 1176 r1176Den 2304 256 16 := @join r1176Packed 1176 r1176Den 2304 128 128 8 8 r1176S2304N128 r1176S2432N128
private theorem r1176S2560N148 : Budget r1176Packed 1176 r1176Den 2560 148 9 := @join r1176Packed 1176 r1176Den 2560 128 20 8 1 r1176S2560N128 r1176S2688N20
private theorem r1176S2304N404 : Budget r1176Packed 1176 r1176Den 2304 404 25 := @join r1176Packed 1176 r1176Den 2304 256 148 16 9 r1176S2304N256 r1176S2560N148
theorem r1176Part3 : Budget r1176Packed 1176 r1176Den 2304 404 25 := r1176S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
