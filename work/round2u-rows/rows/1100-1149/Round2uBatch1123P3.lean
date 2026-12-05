import Round2uBatch1123Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1123G144 : Budget r1123Packed 1123 r1123Den 2304 16 1 := by decide +kernel
private theorem r1123G145 : Budget r1123Packed 1123 r1123Den 2320 16 1 := by decide +kernel
private theorem r1123G146 : Budget r1123Packed 1123 r1123Den 2336 16 1 := by decide +kernel
private theorem r1123G147 : Budget r1123Packed 1123 r1123Den 2352 16 1 := by decide +kernel
private theorem r1123G148 : Budget r1123Packed 1123 r1123Den 2368 16 1 := by decide +kernel
private theorem r1123G149 : Budget r1123Packed 1123 r1123Den 2384 16 1 := by decide +kernel
private theorem r1123G150 : Budget r1123Packed 1123 r1123Den 2400 16 1 := by decide +kernel
private theorem r1123G151 : Budget r1123Packed 1123 r1123Den 2416 16 1 := by decide +kernel
private theorem r1123G152 : Budget r1123Packed 1123 r1123Den 2432 16 1 := by decide +kernel
private theorem r1123G153 : Budget r1123Packed 1123 r1123Den 2448 16 1 := by decide +kernel
private theorem r1123G154 : Budget r1123Packed 1123 r1123Den 2464 16 1 := by decide +kernel
private theorem r1123G155 : Budget r1123Packed 1123 r1123Den 2480 16 1 := by decide +kernel
private theorem r1123G156 : Budget r1123Packed 1123 r1123Den 2496 16 1 := by decide +kernel
private theorem r1123G157 : Budget r1123Packed 1123 r1123Den 2512 16 1 := by decide +kernel
private theorem r1123G158 : Budget r1123Packed 1123 r1123Den 2528 16 1 := by decide +kernel
private theorem r1123G159 : Budget r1123Packed 1123 r1123Den 2544 16 1 := by decide +kernel
private theorem r1123G160 : Budget r1123Packed 1123 r1123Den 2560 16 1 := by decide +kernel
private theorem r1123G161 : Budget r1123Packed 1123 r1123Den 2576 16 1 := by decide +kernel
private theorem r1123G162 : Budget r1123Packed 1123 r1123Den 2592 16 1 := by decide +kernel
private theorem r1123G163 : Budget r1123Packed 1123 r1123Den 2608 16 1 := by decide +kernel
private theorem r1123G164 : Budget r1123Packed 1123 r1123Den 2624 16 1 := by decide +kernel
private theorem r1123G165 : Budget r1123Packed 1123 r1123Den 2640 16 1 := by decide +kernel
private theorem r1123G166 : Budget r1123Packed 1123 r1123Den 2656 16 1 := by decide +kernel
private theorem r1123G167 : Budget r1123Packed 1123 r1123Den 2672 16 1 := by decide +kernel
private theorem r1123G168 : Budget r1123Packed 1123 r1123Den 2688 16 1 := by decide +kernel
private theorem r1123G169 : Budget r1123Packed 1123 r1123Den 2704 4 0 := by decide +kernel
private theorem r1123S2304N32 : Budget r1123Packed 1123 r1123Den 2304 32 2 := @join r1123Packed 1123 r1123Den 2304 16 16 1 1 r1123G144 r1123G145
private theorem r1123S2336N32 : Budget r1123Packed 1123 r1123Den 2336 32 2 := @join r1123Packed 1123 r1123Den 2336 16 16 1 1 r1123G146 r1123G147
private theorem r1123S2368N32 : Budget r1123Packed 1123 r1123Den 2368 32 2 := @join r1123Packed 1123 r1123Den 2368 16 16 1 1 r1123G148 r1123G149
private theorem r1123S2400N32 : Budget r1123Packed 1123 r1123Den 2400 32 2 := @join r1123Packed 1123 r1123Den 2400 16 16 1 1 r1123G150 r1123G151
private theorem r1123S2432N32 : Budget r1123Packed 1123 r1123Den 2432 32 2 := @join r1123Packed 1123 r1123Den 2432 16 16 1 1 r1123G152 r1123G153
private theorem r1123S2464N32 : Budget r1123Packed 1123 r1123Den 2464 32 2 := @join r1123Packed 1123 r1123Den 2464 16 16 1 1 r1123G154 r1123G155
private theorem r1123S2496N32 : Budget r1123Packed 1123 r1123Den 2496 32 2 := @join r1123Packed 1123 r1123Den 2496 16 16 1 1 r1123G156 r1123G157
private theorem r1123S2528N32 : Budget r1123Packed 1123 r1123Den 2528 32 2 := @join r1123Packed 1123 r1123Den 2528 16 16 1 1 r1123G158 r1123G159
private theorem r1123S2560N32 : Budget r1123Packed 1123 r1123Den 2560 32 2 := @join r1123Packed 1123 r1123Den 2560 16 16 1 1 r1123G160 r1123G161
private theorem r1123S2592N32 : Budget r1123Packed 1123 r1123Den 2592 32 2 := @join r1123Packed 1123 r1123Den 2592 16 16 1 1 r1123G162 r1123G163
private theorem r1123S2624N32 : Budget r1123Packed 1123 r1123Den 2624 32 2 := @join r1123Packed 1123 r1123Den 2624 16 16 1 1 r1123G164 r1123G165
private theorem r1123S2656N32 : Budget r1123Packed 1123 r1123Den 2656 32 2 := @join r1123Packed 1123 r1123Den 2656 16 16 1 1 r1123G166 r1123G167
private theorem r1123S2688N20 : Budget r1123Packed 1123 r1123Den 2688 20 1 := @join r1123Packed 1123 r1123Den 2688 16 4 1 0 r1123G168 r1123G169
private theorem r1123S2304N64 : Budget r1123Packed 1123 r1123Den 2304 64 4 := @join r1123Packed 1123 r1123Den 2304 32 32 2 2 r1123S2304N32 r1123S2336N32
private theorem r1123S2368N64 : Budget r1123Packed 1123 r1123Den 2368 64 4 := @join r1123Packed 1123 r1123Den 2368 32 32 2 2 r1123S2368N32 r1123S2400N32
private theorem r1123S2432N64 : Budget r1123Packed 1123 r1123Den 2432 64 4 := @join r1123Packed 1123 r1123Den 2432 32 32 2 2 r1123S2432N32 r1123S2464N32
private theorem r1123S2496N64 : Budget r1123Packed 1123 r1123Den 2496 64 4 := @join r1123Packed 1123 r1123Den 2496 32 32 2 2 r1123S2496N32 r1123S2528N32
private theorem r1123S2560N64 : Budget r1123Packed 1123 r1123Den 2560 64 4 := @join r1123Packed 1123 r1123Den 2560 32 32 2 2 r1123S2560N32 r1123S2592N32
private theorem r1123S2624N64 : Budget r1123Packed 1123 r1123Den 2624 64 4 := @join r1123Packed 1123 r1123Den 2624 32 32 2 2 r1123S2624N32 r1123S2656N32
private theorem r1123S2304N128 : Budget r1123Packed 1123 r1123Den 2304 128 8 := @join r1123Packed 1123 r1123Den 2304 64 64 4 4 r1123S2304N64 r1123S2368N64
private theorem r1123S2432N128 : Budget r1123Packed 1123 r1123Den 2432 128 8 := @join r1123Packed 1123 r1123Den 2432 64 64 4 4 r1123S2432N64 r1123S2496N64
private theorem r1123S2560N128 : Budget r1123Packed 1123 r1123Den 2560 128 8 := @join r1123Packed 1123 r1123Den 2560 64 64 4 4 r1123S2560N64 r1123S2624N64
private theorem r1123S2304N256 : Budget r1123Packed 1123 r1123Den 2304 256 16 := @join r1123Packed 1123 r1123Den 2304 128 128 8 8 r1123S2304N128 r1123S2432N128
private theorem r1123S2560N148 : Budget r1123Packed 1123 r1123Den 2560 148 9 := @join r1123Packed 1123 r1123Den 2560 128 20 8 1 r1123S2560N128 r1123S2688N20
private theorem r1123S2304N404 : Budget r1123Packed 1123 r1123Den 2304 404 25 := @join r1123Packed 1123 r1123Den 2304 256 148 16 9 r1123S2304N256 r1123S2560N148
theorem r1123Part3 : Budget r1123Packed 1123 r1123Den 2304 404 25 := r1123S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
