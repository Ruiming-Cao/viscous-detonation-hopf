import Round2uBatch1925Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1925G144 : Budget r1925Packed 1925 r1925Den 2304 16 1 := by decide +kernel
private theorem r1925G145 : Budget r1925Packed 1925 r1925Den 2320 16 1 := by decide +kernel
private theorem r1925G146 : Budget r1925Packed 1925 r1925Den 2336 16 1 := by decide +kernel
private theorem r1925G147 : Budget r1925Packed 1925 r1925Den 2352 16 1 := by decide +kernel
private theorem r1925G148 : Budget r1925Packed 1925 r1925Den 2368 16 1 := by decide +kernel
private theorem r1925G149 : Budget r1925Packed 1925 r1925Den 2384 16 1 := by decide +kernel
private theorem r1925G150 : Budget r1925Packed 1925 r1925Den 2400 16 1 := by decide +kernel
private theorem r1925G151 : Budget r1925Packed 1925 r1925Den 2416 16 1 := by decide +kernel
private theorem r1925G152 : Budget r1925Packed 1925 r1925Den 2432 16 1 := by decide +kernel
private theorem r1925G153 : Budget r1925Packed 1925 r1925Den 2448 16 1 := by decide +kernel
private theorem r1925G154 : Budget r1925Packed 1925 r1925Den 2464 16 1 := by decide +kernel
private theorem r1925G155 : Budget r1925Packed 1925 r1925Den 2480 16 1 := by decide +kernel
private theorem r1925G156 : Budget r1925Packed 1925 r1925Den 2496 16 1 := by decide +kernel
private theorem r1925G157 : Budget r1925Packed 1925 r1925Den 2512 16 1 := by decide +kernel
private theorem r1925G158 : Budget r1925Packed 1925 r1925Den 2528 16 1 := by decide +kernel
private theorem r1925G159 : Budget r1925Packed 1925 r1925Den 2544 16 1 := by decide +kernel
private theorem r1925G160 : Budget r1925Packed 1925 r1925Den 2560 16 1 := by decide +kernel
private theorem r1925G161 : Budget r1925Packed 1925 r1925Den 2576 16 1 := by decide +kernel
private theorem r1925G162 : Budget r1925Packed 1925 r1925Den 2592 16 1 := by decide +kernel
private theorem r1925G163 : Budget r1925Packed 1925 r1925Den 2608 16 1 := by decide +kernel
private theorem r1925G164 : Budget r1925Packed 1925 r1925Den 2624 16 1 := by decide +kernel
private theorem r1925G165 : Budget r1925Packed 1925 r1925Den 2640 16 1 := by decide +kernel
private theorem r1925G166 : Budget r1925Packed 1925 r1925Den 2656 16 1 := by decide +kernel
private theorem r1925G167 : Budget r1925Packed 1925 r1925Den 2672 16 1 := by decide +kernel
private theorem r1925G168 : Budget r1925Packed 1925 r1925Den 2688 16 1 := by decide +kernel
private theorem r1925G169 : Budget r1925Packed 1925 r1925Den 2704 4 0 := by decide +kernel
private theorem r1925S2304N32 : Budget r1925Packed 1925 r1925Den 2304 32 2 := @join r1925Packed 1925 r1925Den 2304 16 16 1 1 r1925G144 r1925G145
private theorem r1925S2336N32 : Budget r1925Packed 1925 r1925Den 2336 32 2 := @join r1925Packed 1925 r1925Den 2336 16 16 1 1 r1925G146 r1925G147
private theorem r1925S2368N32 : Budget r1925Packed 1925 r1925Den 2368 32 2 := @join r1925Packed 1925 r1925Den 2368 16 16 1 1 r1925G148 r1925G149
private theorem r1925S2400N32 : Budget r1925Packed 1925 r1925Den 2400 32 2 := @join r1925Packed 1925 r1925Den 2400 16 16 1 1 r1925G150 r1925G151
private theorem r1925S2432N32 : Budget r1925Packed 1925 r1925Den 2432 32 2 := @join r1925Packed 1925 r1925Den 2432 16 16 1 1 r1925G152 r1925G153
private theorem r1925S2464N32 : Budget r1925Packed 1925 r1925Den 2464 32 2 := @join r1925Packed 1925 r1925Den 2464 16 16 1 1 r1925G154 r1925G155
private theorem r1925S2496N32 : Budget r1925Packed 1925 r1925Den 2496 32 2 := @join r1925Packed 1925 r1925Den 2496 16 16 1 1 r1925G156 r1925G157
private theorem r1925S2528N32 : Budget r1925Packed 1925 r1925Den 2528 32 2 := @join r1925Packed 1925 r1925Den 2528 16 16 1 1 r1925G158 r1925G159
private theorem r1925S2560N32 : Budget r1925Packed 1925 r1925Den 2560 32 2 := @join r1925Packed 1925 r1925Den 2560 16 16 1 1 r1925G160 r1925G161
private theorem r1925S2592N32 : Budget r1925Packed 1925 r1925Den 2592 32 2 := @join r1925Packed 1925 r1925Den 2592 16 16 1 1 r1925G162 r1925G163
private theorem r1925S2624N32 : Budget r1925Packed 1925 r1925Den 2624 32 2 := @join r1925Packed 1925 r1925Den 2624 16 16 1 1 r1925G164 r1925G165
private theorem r1925S2656N32 : Budget r1925Packed 1925 r1925Den 2656 32 2 := @join r1925Packed 1925 r1925Den 2656 16 16 1 1 r1925G166 r1925G167
private theorem r1925S2688N20 : Budget r1925Packed 1925 r1925Den 2688 20 1 := @join r1925Packed 1925 r1925Den 2688 16 4 1 0 r1925G168 r1925G169
private theorem r1925S2304N64 : Budget r1925Packed 1925 r1925Den 2304 64 4 := @join r1925Packed 1925 r1925Den 2304 32 32 2 2 r1925S2304N32 r1925S2336N32
private theorem r1925S2368N64 : Budget r1925Packed 1925 r1925Den 2368 64 4 := @join r1925Packed 1925 r1925Den 2368 32 32 2 2 r1925S2368N32 r1925S2400N32
private theorem r1925S2432N64 : Budget r1925Packed 1925 r1925Den 2432 64 4 := @join r1925Packed 1925 r1925Den 2432 32 32 2 2 r1925S2432N32 r1925S2464N32
private theorem r1925S2496N64 : Budget r1925Packed 1925 r1925Den 2496 64 4 := @join r1925Packed 1925 r1925Den 2496 32 32 2 2 r1925S2496N32 r1925S2528N32
private theorem r1925S2560N64 : Budget r1925Packed 1925 r1925Den 2560 64 4 := @join r1925Packed 1925 r1925Den 2560 32 32 2 2 r1925S2560N32 r1925S2592N32
private theorem r1925S2624N64 : Budget r1925Packed 1925 r1925Den 2624 64 4 := @join r1925Packed 1925 r1925Den 2624 32 32 2 2 r1925S2624N32 r1925S2656N32
private theorem r1925S2304N128 : Budget r1925Packed 1925 r1925Den 2304 128 8 := @join r1925Packed 1925 r1925Den 2304 64 64 4 4 r1925S2304N64 r1925S2368N64
private theorem r1925S2432N128 : Budget r1925Packed 1925 r1925Den 2432 128 8 := @join r1925Packed 1925 r1925Den 2432 64 64 4 4 r1925S2432N64 r1925S2496N64
private theorem r1925S2560N128 : Budget r1925Packed 1925 r1925Den 2560 128 8 := @join r1925Packed 1925 r1925Den 2560 64 64 4 4 r1925S2560N64 r1925S2624N64
private theorem r1925S2304N256 : Budget r1925Packed 1925 r1925Den 2304 256 16 := @join r1925Packed 1925 r1925Den 2304 128 128 8 8 r1925S2304N128 r1925S2432N128
private theorem r1925S2560N148 : Budget r1925Packed 1925 r1925Den 2560 148 9 := @join r1925Packed 1925 r1925Den 2560 128 20 8 1 r1925S2560N128 r1925S2688N20
private theorem r1925S2304N404 : Budget r1925Packed 1925 r1925Den 2304 404 25 := @join r1925Packed 1925 r1925Den 2304 256 148 16 9 r1925S2304N256 r1925S2560N148
theorem r1925Part3 : Budget r1925Packed 1925 r1925Den 2304 404 25 := r1925S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
