import Round2uBatch1139Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1139G144 : Budget r1139Packed 1139 r1139Den 2304 16 1 := by decide +kernel
private theorem r1139G145 : Budget r1139Packed 1139 r1139Den 2320 16 1 := by decide +kernel
private theorem r1139G146 : Budget r1139Packed 1139 r1139Den 2336 16 1 := by decide +kernel
private theorem r1139G147 : Budget r1139Packed 1139 r1139Den 2352 16 1 := by decide +kernel
private theorem r1139G148 : Budget r1139Packed 1139 r1139Den 2368 16 1 := by decide +kernel
private theorem r1139G149 : Budget r1139Packed 1139 r1139Den 2384 16 1 := by decide +kernel
private theorem r1139G150 : Budget r1139Packed 1139 r1139Den 2400 16 1 := by decide +kernel
private theorem r1139G151 : Budget r1139Packed 1139 r1139Den 2416 16 1 := by decide +kernel
private theorem r1139G152 : Budget r1139Packed 1139 r1139Den 2432 16 1 := by decide +kernel
private theorem r1139G153 : Budget r1139Packed 1139 r1139Den 2448 16 1 := by decide +kernel
private theorem r1139G154 : Budget r1139Packed 1139 r1139Den 2464 16 1 := by decide +kernel
private theorem r1139G155 : Budget r1139Packed 1139 r1139Den 2480 16 1 := by decide +kernel
private theorem r1139G156 : Budget r1139Packed 1139 r1139Den 2496 16 1 := by decide +kernel
private theorem r1139G157 : Budget r1139Packed 1139 r1139Den 2512 16 1 := by decide +kernel
private theorem r1139G158 : Budget r1139Packed 1139 r1139Den 2528 16 1 := by decide +kernel
private theorem r1139G159 : Budget r1139Packed 1139 r1139Den 2544 16 1 := by decide +kernel
private theorem r1139G160 : Budget r1139Packed 1139 r1139Den 2560 16 1 := by decide +kernel
private theorem r1139G161 : Budget r1139Packed 1139 r1139Den 2576 16 1 := by decide +kernel
private theorem r1139G162 : Budget r1139Packed 1139 r1139Den 2592 16 1 := by decide +kernel
private theorem r1139G163 : Budget r1139Packed 1139 r1139Den 2608 16 1 := by decide +kernel
private theorem r1139G164 : Budget r1139Packed 1139 r1139Den 2624 16 1 := by decide +kernel
private theorem r1139G165 : Budget r1139Packed 1139 r1139Den 2640 16 1 := by decide +kernel
private theorem r1139G166 : Budget r1139Packed 1139 r1139Den 2656 16 1 := by decide +kernel
private theorem r1139G167 : Budget r1139Packed 1139 r1139Den 2672 16 1 := by decide +kernel
private theorem r1139G168 : Budget r1139Packed 1139 r1139Den 2688 16 1 := by decide +kernel
private theorem r1139G169 : Budget r1139Packed 1139 r1139Den 2704 4 0 := by decide +kernel
private theorem r1139S2304N32 : Budget r1139Packed 1139 r1139Den 2304 32 2 := @join r1139Packed 1139 r1139Den 2304 16 16 1 1 r1139G144 r1139G145
private theorem r1139S2336N32 : Budget r1139Packed 1139 r1139Den 2336 32 2 := @join r1139Packed 1139 r1139Den 2336 16 16 1 1 r1139G146 r1139G147
private theorem r1139S2368N32 : Budget r1139Packed 1139 r1139Den 2368 32 2 := @join r1139Packed 1139 r1139Den 2368 16 16 1 1 r1139G148 r1139G149
private theorem r1139S2400N32 : Budget r1139Packed 1139 r1139Den 2400 32 2 := @join r1139Packed 1139 r1139Den 2400 16 16 1 1 r1139G150 r1139G151
private theorem r1139S2432N32 : Budget r1139Packed 1139 r1139Den 2432 32 2 := @join r1139Packed 1139 r1139Den 2432 16 16 1 1 r1139G152 r1139G153
private theorem r1139S2464N32 : Budget r1139Packed 1139 r1139Den 2464 32 2 := @join r1139Packed 1139 r1139Den 2464 16 16 1 1 r1139G154 r1139G155
private theorem r1139S2496N32 : Budget r1139Packed 1139 r1139Den 2496 32 2 := @join r1139Packed 1139 r1139Den 2496 16 16 1 1 r1139G156 r1139G157
private theorem r1139S2528N32 : Budget r1139Packed 1139 r1139Den 2528 32 2 := @join r1139Packed 1139 r1139Den 2528 16 16 1 1 r1139G158 r1139G159
private theorem r1139S2560N32 : Budget r1139Packed 1139 r1139Den 2560 32 2 := @join r1139Packed 1139 r1139Den 2560 16 16 1 1 r1139G160 r1139G161
private theorem r1139S2592N32 : Budget r1139Packed 1139 r1139Den 2592 32 2 := @join r1139Packed 1139 r1139Den 2592 16 16 1 1 r1139G162 r1139G163
private theorem r1139S2624N32 : Budget r1139Packed 1139 r1139Den 2624 32 2 := @join r1139Packed 1139 r1139Den 2624 16 16 1 1 r1139G164 r1139G165
private theorem r1139S2656N32 : Budget r1139Packed 1139 r1139Den 2656 32 2 := @join r1139Packed 1139 r1139Den 2656 16 16 1 1 r1139G166 r1139G167
private theorem r1139S2688N20 : Budget r1139Packed 1139 r1139Den 2688 20 1 := @join r1139Packed 1139 r1139Den 2688 16 4 1 0 r1139G168 r1139G169
private theorem r1139S2304N64 : Budget r1139Packed 1139 r1139Den 2304 64 4 := @join r1139Packed 1139 r1139Den 2304 32 32 2 2 r1139S2304N32 r1139S2336N32
private theorem r1139S2368N64 : Budget r1139Packed 1139 r1139Den 2368 64 4 := @join r1139Packed 1139 r1139Den 2368 32 32 2 2 r1139S2368N32 r1139S2400N32
private theorem r1139S2432N64 : Budget r1139Packed 1139 r1139Den 2432 64 4 := @join r1139Packed 1139 r1139Den 2432 32 32 2 2 r1139S2432N32 r1139S2464N32
private theorem r1139S2496N64 : Budget r1139Packed 1139 r1139Den 2496 64 4 := @join r1139Packed 1139 r1139Den 2496 32 32 2 2 r1139S2496N32 r1139S2528N32
private theorem r1139S2560N64 : Budget r1139Packed 1139 r1139Den 2560 64 4 := @join r1139Packed 1139 r1139Den 2560 32 32 2 2 r1139S2560N32 r1139S2592N32
private theorem r1139S2624N64 : Budget r1139Packed 1139 r1139Den 2624 64 4 := @join r1139Packed 1139 r1139Den 2624 32 32 2 2 r1139S2624N32 r1139S2656N32
private theorem r1139S2304N128 : Budget r1139Packed 1139 r1139Den 2304 128 8 := @join r1139Packed 1139 r1139Den 2304 64 64 4 4 r1139S2304N64 r1139S2368N64
private theorem r1139S2432N128 : Budget r1139Packed 1139 r1139Den 2432 128 8 := @join r1139Packed 1139 r1139Den 2432 64 64 4 4 r1139S2432N64 r1139S2496N64
private theorem r1139S2560N128 : Budget r1139Packed 1139 r1139Den 2560 128 8 := @join r1139Packed 1139 r1139Den 2560 64 64 4 4 r1139S2560N64 r1139S2624N64
private theorem r1139S2304N256 : Budget r1139Packed 1139 r1139Den 2304 256 16 := @join r1139Packed 1139 r1139Den 2304 128 128 8 8 r1139S2304N128 r1139S2432N128
private theorem r1139S2560N148 : Budget r1139Packed 1139 r1139Den 2560 148 9 := @join r1139Packed 1139 r1139Den 2560 128 20 8 1 r1139S2560N128 r1139S2688N20
private theorem r1139S2304N404 : Budget r1139Packed 1139 r1139Den 2304 404 25 := @join r1139Packed 1139 r1139Den 2304 256 148 16 9 r1139S2304N256 r1139S2560N148
theorem r1139Part3 : Budget r1139Packed 1139 r1139Den 2304 404 25 := r1139S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
