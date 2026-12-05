import Round2uBatch1412Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1412G144 : Budget r1412Packed 1412 r1412Den 2304 16 1 := by decide +kernel
private theorem r1412G145 : Budget r1412Packed 1412 r1412Den 2320 16 1 := by decide +kernel
private theorem r1412G146 : Budget r1412Packed 1412 r1412Den 2336 16 1 := by decide +kernel
private theorem r1412G147 : Budget r1412Packed 1412 r1412Den 2352 16 1 := by decide +kernel
private theorem r1412G148 : Budget r1412Packed 1412 r1412Den 2368 16 1 := by decide +kernel
private theorem r1412G149 : Budget r1412Packed 1412 r1412Den 2384 16 1 := by decide +kernel
private theorem r1412G150 : Budget r1412Packed 1412 r1412Den 2400 16 1 := by decide +kernel
private theorem r1412G151 : Budget r1412Packed 1412 r1412Den 2416 16 1 := by decide +kernel
private theorem r1412G152 : Budget r1412Packed 1412 r1412Den 2432 16 1 := by decide +kernel
private theorem r1412G153 : Budget r1412Packed 1412 r1412Den 2448 16 1 := by decide +kernel
private theorem r1412G154 : Budget r1412Packed 1412 r1412Den 2464 16 1 := by decide +kernel
private theorem r1412G155 : Budget r1412Packed 1412 r1412Den 2480 16 1 := by decide +kernel
private theorem r1412G156 : Budget r1412Packed 1412 r1412Den 2496 16 1 := by decide +kernel
private theorem r1412G157 : Budget r1412Packed 1412 r1412Den 2512 16 1 := by decide +kernel
private theorem r1412G158 : Budget r1412Packed 1412 r1412Den 2528 16 1 := by decide +kernel
private theorem r1412G159 : Budget r1412Packed 1412 r1412Den 2544 16 1 := by decide +kernel
private theorem r1412G160 : Budget r1412Packed 1412 r1412Den 2560 16 1 := by decide +kernel
private theorem r1412G161 : Budget r1412Packed 1412 r1412Den 2576 16 1 := by decide +kernel
private theorem r1412G162 : Budget r1412Packed 1412 r1412Den 2592 16 1 := by decide +kernel
private theorem r1412G163 : Budget r1412Packed 1412 r1412Den 2608 16 1 := by decide +kernel
private theorem r1412G164 : Budget r1412Packed 1412 r1412Den 2624 16 1 := by decide +kernel
private theorem r1412G165 : Budget r1412Packed 1412 r1412Den 2640 16 1 := by decide +kernel
private theorem r1412G166 : Budget r1412Packed 1412 r1412Den 2656 16 1 := by decide +kernel
private theorem r1412G167 : Budget r1412Packed 1412 r1412Den 2672 16 1 := by decide +kernel
private theorem r1412G168 : Budget r1412Packed 1412 r1412Den 2688 16 1 := by decide +kernel
private theorem r1412G169 : Budget r1412Packed 1412 r1412Den 2704 4 0 := by decide +kernel
private theorem r1412S2304N32 : Budget r1412Packed 1412 r1412Den 2304 32 2 := @join r1412Packed 1412 r1412Den 2304 16 16 1 1 r1412G144 r1412G145
private theorem r1412S2336N32 : Budget r1412Packed 1412 r1412Den 2336 32 2 := @join r1412Packed 1412 r1412Den 2336 16 16 1 1 r1412G146 r1412G147
private theorem r1412S2368N32 : Budget r1412Packed 1412 r1412Den 2368 32 2 := @join r1412Packed 1412 r1412Den 2368 16 16 1 1 r1412G148 r1412G149
private theorem r1412S2400N32 : Budget r1412Packed 1412 r1412Den 2400 32 2 := @join r1412Packed 1412 r1412Den 2400 16 16 1 1 r1412G150 r1412G151
private theorem r1412S2432N32 : Budget r1412Packed 1412 r1412Den 2432 32 2 := @join r1412Packed 1412 r1412Den 2432 16 16 1 1 r1412G152 r1412G153
private theorem r1412S2464N32 : Budget r1412Packed 1412 r1412Den 2464 32 2 := @join r1412Packed 1412 r1412Den 2464 16 16 1 1 r1412G154 r1412G155
private theorem r1412S2496N32 : Budget r1412Packed 1412 r1412Den 2496 32 2 := @join r1412Packed 1412 r1412Den 2496 16 16 1 1 r1412G156 r1412G157
private theorem r1412S2528N32 : Budget r1412Packed 1412 r1412Den 2528 32 2 := @join r1412Packed 1412 r1412Den 2528 16 16 1 1 r1412G158 r1412G159
private theorem r1412S2560N32 : Budget r1412Packed 1412 r1412Den 2560 32 2 := @join r1412Packed 1412 r1412Den 2560 16 16 1 1 r1412G160 r1412G161
private theorem r1412S2592N32 : Budget r1412Packed 1412 r1412Den 2592 32 2 := @join r1412Packed 1412 r1412Den 2592 16 16 1 1 r1412G162 r1412G163
private theorem r1412S2624N32 : Budget r1412Packed 1412 r1412Den 2624 32 2 := @join r1412Packed 1412 r1412Den 2624 16 16 1 1 r1412G164 r1412G165
private theorem r1412S2656N32 : Budget r1412Packed 1412 r1412Den 2656 32 2 := @join r1412Packed 1412 r1412Den 2656 16 16 1 1 r1412G166 r1412G167
private theorem r1412S2688N20 : Budget r1412Packed 1412 r1412Den 2688 20 1 := @join r1412Packed 1412 r1412Den 2688 16 4 1 0 r1412G168 r1412G169
private theorem r1412S2304N64 : Budget r1412Packed 1412 r1412Den 2304 64 4 := @join r1412Packed 1412 r1412Den 2304 32 32 2 2 r1412S2304N32 r1412S2336N32
private theorem r1412S2368N64 : Budget r1412Packed 1412 r1412Den 2368 64 4 := @join r1412Packed 1412 r1412Den 2368 32 32 2 2 r1412S2368N32 r1412S2400N32
private theorem r1412S2432N64 : Budget r1412Packed 1412 r1412Den 2432 64 4 := @join r1412Packed 1412 r1412Den 2432 32 32 2 2 r1412S2432N32 r1412S2464N32
private theorem r1412S2496N64 : Budget r1412Packed 1412 r1412Den 2496 64 4 := @join r1412Packed 1412 r1412Den 2496 32 32 2 2 r1412S2496N32 r1412S2528N32
private theorem r1412S2560N64 : Budget r1412Packed 1412 r1412Den 2560 64 4 := @join r1412Packed 1412 r1412Den 2560 32 32 2 2 r1412S2560N32 r1412S2592N32
private theorem r1412S2624N64 : Budget r1412Packed 1412 r1412Den 2624 64 4 := @join r1412Packed 1412 r1412Den 2624 32 32 2 2 r1412S2624N32 r1412S2656N32
private theorem r1412S2304N128 : Budget r1412Packed 1412 r1412Den 2304 128 8 := @join r1412Packed 1412 r1412Den 2304 64 64 4 4 r1412S2304N64 r1412S2368N64
private theorem r1412S2432N128 : Budget r1412Packed 1412 r1412Den 2432 128 8 := @join r1412Packed 1412 r1412Den 2432 64 64 4 4 r1412S2432N64 r1412S2496N64
private theorem r1412S2560N128 : Budget r1412Packed 1412 r1412Den 2560 128 8 := @join r1412Packed 1412 r1412Den 2560 64 64 4 4 r1412S2560N64 r1412S2624N64
private theorem r1412S2304N256 : Budget r1412Packed 1412 r1412Den 2304 256 16 := @join r1412Packed 1412 r1412Den 2304 128 128 8 8 r1412S2304N128 r1412S2432N128
private theorem r1412S2560N148 : Budget r1412Packed 1412 r1412Den 2560 148 9 := @join r1412Packed 1412 r1412Den 2560 128 20 8 1 r1412S2560N128 r1412S2688N20
private theorem r1412S2304N404 : Budget r1412Packed 1412 r1412Den 2304 404 25 := @join r1412Packed 1412 r1412Den 2304 256 148 16 9 r1412S2304N256 r1412S2560N148
theorem r1412Part3 : Budget r1412Packed 1412 r1412Den 2304 404 25 := r1412S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
