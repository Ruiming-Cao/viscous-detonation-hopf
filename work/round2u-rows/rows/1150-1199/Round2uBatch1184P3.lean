import Round2uBatch1184Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1184G144 : Budget r1184Packed 1184 r1184Den 2304 16 1 := by decide +kernel
private theorem r1184G145 : Budget r1184Packed 1184 r1184Den 2320 16 1 := by decide +kernel
private theorem r1184G146 : Budget r1184Packed 1184 r1184Den 2336 16 1 := by decide +kernel
private theorem r1184G147 : Budget r1184Packed 1184 r1184Den 2352 16 1 := by decide +kernel
private theorem r1184G148 : Budget r1184Packed 1184 r1184Den 2368 16 1 := by decide +kernel
private theorem r1184G149 : Budget r1184Packed 1184 r1184Den 2384 16 1 := by decide +kernel
private theorem r1184G150 : Budget r1184Packed 1184 r1184Den 2400 16 1 := by decide +kernel
private theorem r1184G151 : Budget r1184Packed 1184 r1184Den 2416 16 1 := by decide +kernel
private theorem r1184G152 : Budget r1184Packed 1184 r1184Den 2432 16 1 := by decide +kernel
private theorem r1184G153 : Budget r1184Packed 1184 r1184Den 2448 16 1 := by decide +kernel
private theorem r1184G154 : Budget r1184Packed 1184 r1184Den 2464 16 1 := by decide +kernel
private theorem r1184G155 : Budget r1184Packed 1184 r1184Den 2480 16 1 := by decide +kernel
private theorem r1184G156 : Budget r1184Packed 1184 r1184Den 2496 16 1 := by decide +kernel
private theorem r1184G157 : Budget r1184Packed 1184 r1184Den 2512 16 1 := by decide +kernel
private theorem r1184G158 : Budget r1184Packed 1184 r1184Den 2528 16 1 := by decide +kernel
private theorem r1184G159 : Budget r1184Packed 1184 r1184Den 2544 16 1 := by decide +kernel
private theorem r1184G160 : Budget r1184Packed 1184 r1184Den 2560 16 1 := by decide +kernel
private theorem r1184G161 : Budget r1184Packed 1184 r1184Den 2576 16 1 := by decide +kernel
private theorem r1184G162 : Budget r1184Packed 1184 r1184Den 2592 16 1 := by decide +kernel
private theorem r1184G163 : Budget r1184Packed 1184 r1184Den 2608 16 1 := by decide +kernel
private theorem r1184G164 : Budget r1184Packed 1184 r1184Den 2624 16 1 := by decide +kernel
private theorem r1184G165 : Budget r1184Packed 1184 r1184Den 2640 16 1 := by decide +kernel
private theorem r1184G166 : Budget r1184Packed 1184 r1184Den 2656 16 1 := by decide +kernel
private theorem r1184G167 : Budget r1184Packed 1184 r1184Den 2672 16 1 := by decide +kernel
private theorem r1184G168 : Budget r1184Packed 1184 r1184Den 2688 16 1 := by decide +kernel
private theorem r1184G169 : Budget r1184Packed 1184 r1184Den 2704 4 0 := by decide +kernel
private theorem r1184S2304N32 : Budget r1184Packed 1184 r1184Den 2304 32 2 := @join r1184Packed 1184 r1184Den 2304 16 16 1 1 r1184G144 r1184G145
private theorem r1184S2336N32 : Budget r1184Packed 1184 r1184Den 2336 32 2 := @join r1184Packed 1184 r1184Den 2336 16 16 1 1 r1184G146 r1184G147
private theorem r1184S2368N32 : Budget r1184Packed 1184 r1184Den 2368 32 2 := @join r1184Packed 1184 r1184Den 2368 16 16 1 1 r1184G148 r1184G149
private theorem r1184S2400N32 : Budget r1184Packed 1184 r1184Den 2400 32 2 := @join r1184Packed 1184 r1184Den 2400 16 16 1 1 r1184G150 r1184G151
private theorem r1184S2432N32 : Budget r1184Packed 1184 r1184Den 2432 32 2 := @join r1184Packed 1184 r1184Den 2432 16 16 1 1 r1184G152 r1184G153
private theorem r1184S2464N32 : Budget r1184Packed 1184 r1184Den 2464 32 2 := @join r1184Packed 1184 r1184Den 2464 16 16 1 1 r1184G154 r1184G155
private theorem r1184S2496N32 : Budget r1184Packed 1184 r1184Den 2496 32 2 := @join r1184Packed 1184 r1184Den 2496 16 16 1 1 r1184G156 r1184G157
private theorem r1184S2528N32 : Budget r1184Packed 1184 r1184Den 2528 32 2 := @join r1184Packed 1184 r1184Den 2528 16 16 1 1 r1184G158 r1184G159
private theorem r1184S2560N32 : Budget r1184Packed 1184 r1184Den 2560 32 2 := @join r1184Packed 1184 r1184Den 2560 16 16 1 1 r1184G160 r1184G161
private theorem r1184S2592N32 : Budget r1184Packed 1184 r1184Den 2592 32 2 := @join r1184Packed 1184 r1184Den 2592 16 16 1 1 r1184G162 r1184G163
private theorem r1184S2624N32 : Budget r1184Packed 1184 r1184Den 2624 32 2 := @join r1184Packed 1184 r1184Den 2624 16 16 1 1 r1184G164 r1184G165
private theorem r1184S2656N32 : Budget r1184Packed 1184 r1184Den 2656 32 2 := @join r1184Packed 1184 r1184Den 2656 16 16 1 1 r1184G166 r1184G167
private theorem r1184S2688N20 : Budget r1184Packed 1184 r1184Den 2688 20 1 := @join r1184Packed 1184 r1184Den 2688 16 4 1 0 r1184G168 r1184G169
private theorem r1184S2304N64 : Budget r1184Packed 1184 r1184Den 2304 64 4 := @join r1184Packed 1184 r1184Den 2304 32 32 2 2 r1184S2304N32 r1184S2336N32
private theorem r1184S2368N64 : Budget r1184Packed 1184 r1184Den 2368 64 4 := @join r1184Packed 1184 r1184Den 2368 32 32 2 2 r1184S2368N32 r1184S2400N32
private theorem r1184S2432N64 : Budget r1184Packed 1184 r1184Den 2432 64 4 := @join r1184Packed 1184 r1184Den 2432 32 32 2 2 r1184S2432N32 r1184S2464N32
private theorem r1184S2496N64 : Budget r1184Packed 1184 r1184Den 2496 64 4 := @join r1184Packed 1184 r1184Den 2496 32 32 2 2 r1184S2496N32 r1184S2528N32
private theorem r1184S2560N64 : Budget r1184Packed 1184 r1184Den 2560 64 4 := @join r1184Packed 1184 r1184Den 2560 32 32 2 2 r1184S2560N32 r1184S2592N32
private theorem r1184S2624N64 : Budget r1184Packed 1184 r1184Den 2624 64 4 := @join r1184Packed 1184 r1184Den 2624 32 32 2 2 r1184S2624N32 r1184S2656N32
private theorem r1184S2304N128 : Budget r1184Packed 1184 r1184Den 2304 128 8 := @join r1184Packed 1184 r1184Den 2304 64 64 4 4 r1184S2304N64 r1184S2368N64
private theorem r1184S2432N128 : Budget r1184Packed 1184 r1184Den 2432 128 8 := @join r1184Packed 1184 r1184Den 2432 64 64 4 4 r1184S2432N64 r1184S2496N64
private theorem r1184S2560N128 : Budget r1184Packed 1184 r1184Den 2560 128 8 := @join r1184Packed 1184 r1184Den 2560 64 64 4 4 r1184S2560N64 r1184S2624N64
private theorem r1184S2304N256 : Budget r1184Packed 1184 r1184Den 2304 256 16 := @join r1184Packed 1184 r1184Den 2304 128 128 8 8 r1184S2304N128 r1184S2432N128
private theorem r1184S2560N148 : Budget r1184Packed 1184 r1184Den 2560 148 9 := @join r1184Packed 1184 r1184Den 2560 128 20 8 1 r1184S2560N128 r1184S2688N20
private theorem r1184S2304N404 : Budget r1184Packed 1184 r1184Den 2304 404 25 := @join r1184Packed 1184 r1184Den 2304 256 148 16 9 r1184S2304N256 r1184S2560N148
theorem r1184Part3 : Budget r1184Packed 1184 r1184Den 2304 404 25 := r1184S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
