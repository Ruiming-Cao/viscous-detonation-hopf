import Round2uBatch0642Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0642G144 : Budget r0642Packed 642 r0642Den 2304 16 2 := by decide +kernel
private theorem r0642G145 : Budget r0642Packed 642 r0642Den 2320 16 2 := by decide +kernel
private theorem r0642G146 : Budget r0642Packed 642 r0642Den 2336 16 1 := by decide +kernel
private theorem r0642G147 : Budget r0642Packed 642 r0642Den 2352 16 1 := by decide +kernel
private theorem r0642G148 : Budget r0642Packed 642 r0642Den 2368 16 1 := by decide +kernel
private theorem r0642G149 : Budget r0642Packed 642 r0642Den 2384 16 1 := by decide +kernel
private theorem r0642G150 : Budget r0642Packed 642 r0642Den 2400 16 1 := by decide +kernel
private theorem r0642G151 : Budget r0642Packed 642 r0642Den 2416 16 1 := by decide +kernel
private theorem r0642G152 : Budget r0642Packed 642 r0642Den 2432 16 1 := by decide +kernel
private theorem r0642G153 : Budget r0642Packed 642 r0642Den 2448 16 1 := by decide +kernel
private theorem r0642G154 : Budget r0642Packed 642 r0642Den 2464 16 1 := by decide +kernel
private theorem r0642G155 : Budget r0642Packed 642 r0642Den 2480 16 1 := by decide +kernel
private theorem r0642G156 : Budget r0642Packed 642 r0642Den 2496 16 1 := by decide +kernel
private theorem r0642G157 : Budget r0642Packed 642 r0642Den 2512 16 1 := by decide +kernel
private theorem r0642G158 : Budget r0642Packed 642 r0642Den 2528 16 1 := by decide +kernel
private theorem r0642G159 : Budget r0642Packed 642 r0642Den 2544 16 1 := by decide +kernel
private theorem r0642G160 : Budget r0642Packed 642 r0642Den 2560 16 1 := by decide +kernel
private theorem r0642G161 : Budget r0642Packed 642 r0642Den 2576 16 1 := by decide +kernel
private theorem r0642G162 : Budget r0642Packed 642 r0642Den 2592 16 1 := by decide +kernel
private theorem r0642G163 : Budget r0642Packed 642 r0642Den 2608 16 1 := by decide +kernel
private theorem r0642G164 : Budget r0642Packed 642 r0642Den 2624 16 1 := by decide +kernel
private theorem r0642G165 : Budget r0642Packed 642 r0642Den 2640 16 1 := by decide +kernel
private theorem r0642G166 : Budget r0642Packed 642 r0642Den 2656 16 1 := by decide +kernel
private theorem r0642G167 : Budget r0642Packed 642 r0642Den 2672 16 1 := by decide +kernel
private theorem r0642G168 : Budget r0642Packed 642 r0642Den 2688 16 1 := by decide +kernel
private theorem r0642G169 : Budget r0642Packed 642 r0642Den 2704 4 0 := by decide +kernel
private theorem r0642S2304N32 : Budget r0642Packed 642 r0642Den 2304 32 4 := @join r0642Packed 642 r0642Den 2304 16 16 2 2 r0642G144 r0642G145
private theorem r0642S2336N32 : Budget r0642Packed 642 r0642Den 2336 32 2 := @join r0642Packed 642 r0642Den 2336 16 16 1 1 r0642G146 r0642G147
private theorem r0642S2368N32 : Budget r0642Packed 642 r0642Den 2368 32 2 := @join r0642Packed 642 r0642Den 2368 16 16 1 1 r0642G148 r0642G149
private theorem r0642S2400N32 : Budget r0642Packed 642 r0642Den 2400 32 2 := @join r0642Packed 642 r0642Den 2400 16 16 1 1 r0642G150 r0642G151
private theorem r0642S2432N32 : Budget r0642Packed 642 r0642Den 2432 32 2 := @join r0642Packed 642 r0642Den 2432 16 16 1 1 r0642G152 r0642G153
private theorem r0642S2464N32 : Budget r0642Packed 642 r0642Den 2464 32 2 := @join r0642Packed 642 r0642Den 2464 16 16 1 1 r0642G154 r0642G155
private theorem r0642S2496N32 : Budget r0642Packed 642 r0642Den 2496 32 2 := @join r0642Packed 642 r0642Den 2496 16 16 1 1 r0642G156 r0642G157
private theorem r0642S2528N32 : Budget r0642Packed 642 r0642Den 2528 32 2 := @join r0642Packed 642 r0642Den 2528 16 16 1 1 r0642G158 r0642G159
private theorem r0642S2560N32 : Budget r0642Packed 642 r0642Den 2560 32 2 := @join r0642Packed 642 r0642Den 2560 16 16 1 1 r0642G160 r0642G161
private theorem r0642S2592N32 : Budget r0642Packed 642 r0642Den 2592 32 2 := @join r0642Packed 642 r0642Den 2592 16 16 1 1 r0642G162 r0642G163
private theorem r0642S2624N32 : Budget r0642Packed 642 r0642Den 2624 32 2 := @join r0642Packed 642 r0642Den 2624 16 16 1 1 r0642G164 r0642G165
private theorem r0642S2656N32 : Budget r0642Packed 642 r0642Den 2656 32 2 := @join r0642Packed 642 r0642Den 2656 16 16 1 1 r0642G166 r0642G167
private theorem r0642S2688N20 : Budget r0642Packed 642 r0642Den 2688 20 1 := @join r0642Packed 642 r0642Den 2688 16 4 1 0 r0642G168 r0642G169
private theorem r0642S2304N64 : Budget r0642Packed 642 r0642Den 2304 64 6 := @join r0642Packed 642 r0642Den 2304 32 32 4 2 r0642S2304N32 r0642S2336N32
private theorem r0642S2368N64 : Budget r0642Packed 642 r0642Den 2368 64 4 := @join r0642Packed 642 r0642Den 2368 32 32 2 2 r0642S2368N32 r0642S2400N32
private theorem r0642S2432N64 : Budget r0642Packed 642 r0642Den 2432 64 4 := @join r0642Packed 642 r0642Den 2432 32 32 2 2 r0642S2432N32 r0642S2464N32
private theorem r0642S2496N64 : Budget r0642Packed 642 r0642Den 2496 64 4 := @join r0642Packed 642 r0642Den 2496 32 32 2 2 r0642S2496N32 r0642S2528N32
private theorem r0642S2560N64 : Budget r0642Packed 642 r0642Den 2560 64 4 := @join r0642Packed 642 r0642Den 2560 32 32 2 2 r0642S2560N32 r0642S2592N32
private theorem r0642S2624N64 : Budget r0642Packed 642 r0642Den 2624 64 4 := @join r0642Packed 642 r0642Den 2624 32 32 2 2 r0642S2624N32 r0642S2656N32
private theorem r0642S2304N128 : Budget r0642Packed 642 r0642Den 2304 128 10 := @join r0642Packed 642 r0642Den 2304 64 64 6 4 r0642S2304N64 r0642S2368N64
private theorem r0642S2432N128 : Budget r0642Packed 642 r0642Den 2432 128 8 := @join r0642Packed 642 r0642Den 2432 64 64 4 4 r0642S2432N64 r0642S2496N64
private theorem r0642S2560N128 : Budget r0642Packed 642 r0642Den 2560 128 8 := @join r0642Packed 642 r0642Den 2560 64 64 4 4 r0642S2560N64 r0642S2624N64
private theorem r0642S2304N256 : Budget r0642Packed 642 r0642Den 2304 256 18 := @join r0642Packed 642 r0642Den 2304 128 128 10 8 r0642S2304N128 r0642S2432N128
private theorem r0642S2560N148 : Budget r0642Packed 642 r0642Den 2560 148 9 := @join r0642Packed 642 r0642Den 2560 128 20 8 1 r0642S2560N128 r0642S2688N20
private theorem r0642S2304N404 : Budget r0642Packed 642 r0642Den 2304 404 27 := @join r0642Packed 642 r0642Den 2304 256 148 18 9 r0642S2304N256 r0642S2560N148
theorem r0642Part3 : Budget r0642Packed 642 r0642Den 2304 404 27 := r0642S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
