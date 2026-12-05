import Round2uBatch2642Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2642G144 : Budget r2642Packed 2642 r2642Den 2304 16 1 := by decide +kernel
private theorem r2642G145 : Budget r2642Packed 2642 r2642Den 2320 16 1 := by decide +kernel
private theorem r2642G146 : Budget r2642Packed 2642 r2642Den 2336 16 1 := by decide +kernel
private theorem r2642G147 : Budget r2642Packed 2642 r2642Den 2352 16 1 := by decide +kernel
private theorem r2642G148 : Budget r2642Packed 2642 r2642Den 2368 16 4 := by decide +kernel
private theorem r2642G149 : Budget r2642Packed 2642 r2642Den 2384 16 105 := by decide +kernel
private theorem r2642G150 : Budget r2642Packed 2642 r2642Den 2400 16 69 := by decide +kernel
private theorem r2642G151 : Budget r2642Packed 2642 r2642Den 2416 16 79 := by decide +kernel
private theorem r2642G152 : Budget r2642Packed 2642 r2642Den 2432 16 50 := by decide +kernel
private theorem r2642G153 : Budget r2642Packed 2642 r2642Den 2448 16 36 := by decide +kernel
private theorem r2642G154 : Budget r2642Packed 2642 r2642Den 2464 16 29 := by decide +kernel
private theorem r2642G155 : Budget r2642Packed 2642 r2642Den 2480 16 57 := by decide +kernel
private theorem r2642G156 : Budget r2642Packed 2642 r2642Den 2496 16 72 := by decide +kernel
private theorem r2642G157 : Budget r2642Packed 2642 r2642Den 2512 16 65 := by decide +kernel
private theorem r2642G158 : Budget r2642Packed 2642 r2642Den 2528 16 113 := by decide +kernel
private theorem r2642G159 : Budget r2642Packed 2642 r2642Den 2544 16 120 := by decide +kernel
private theorem r2642G160 : Budget r2642Packed 2642 r2642Den 2560 16 160 := by decide +kernel
private theorem r2642G161 : Budget r2642Packed 2642 r2642Den 2576 16 91 := by decide +kernel
private theorem r2642G162 : Budget r2642Packed 2642 r2642Den 2592 16 218 := by decide +kernel
private theorem r2642G163 : Budget r2642Packed 2642 r2642Den 2608 16 379 := by decide +kernel
private theorem r2642G164 : Budget r2642Packed 2642 r2642Den 2624 16 279 := by decide +kernel
private theorem r2642G165 : Budget r2642Packed 2642 r2642Den 2640 16 303 := by decide +kernel
private theorem r2642G166 : Budget r2642Packed 2642 r2642Den 2656 16 447 := by decide +kernel
private theorem r2642G167 : Budget r2642Packed 2642 r2642Den 2672 16 502 := by decide +kernel
private theorem r2642G168 : Budget r2642Packed 2642 r2642Den 2688 16 14 := by decide +kernel
private theorem r2642G169 : Budget r2642Packed 2642 r2642Den 2704 4 0 := by decide +kernel
private theorem r2642S2304N32 : Budget r2642Packed 2642 r2642Den 2304 32 2 := @join r2642Packed 2642 r2642Den 2304 16 16 1 1 r2642G144 r2642G145
private theorem r2642S2336N32 : Budget r2642Packed 2642 r2642Den 2336 32 2 := @join r2642Packed 2642 r2642Den 2336 16 16 1 1 r2642G146 r2642G147
private theorem r2642S2368N32 : Budget r2642Packed 2642 r2642Den 2368 32 109 := @join r2642Packed 2642 r2642Den 2368 16 16 4 105 r2642G148 r2642G149
private theorem r2642S2400N32 : Budget r2642Packed 2642 r2642Den 2400 32 148 := @join r2642Packed 2642 r2642Den 2400 16 16 69 79 r2642G150 r2642G151
private theorem r2642S2432N32 : Budget r2642Packed 2642 r2642Den 2432 32 86 := @join r2642Packed 2642 r2642Den 2432 16 16 50 36 r2642G152 r2642G153
private theorem r2642S2464N32 : Budget r2642Packed 2642 r2642Den 2464 32 86 := @join r2642Packed 2642 r2642Den 2464 16 16 29 57 r2642G154 r2642G155
private theorem r2642S2496N32 : Budget r2642Packed 2642 r2642Den 2496 32 137 := @join r2642Packed 2642 r2642Den 2496 16 16 72 65 r2642G156 r2642G157
private theorem r2642S2528N32 : Budget r2642Packed 2642 r2642Den 2528 32 233 := @join r2642Packed 2642 r2642Den 2528 16 16 113 120 r2642G158 r2642G159
private theorem r2642S2560N32 : Budget r2642Packed 2642 r2642Den 2560 32 251 := @join r2642Packed 2642 r2642Den 2560 16 16 160 91 r2642G160 r2642G161
private theorem r2642S2592N32 : Budget r2642Packed 2642 r2642Den 2592 32 597 := @join r2642Packed 2642 r2642Den 2592 16 16 218 379 r2642G162 r2642G163
private theorem r2642S2624N32 : Budget r2642Packed 2642 r2642Den 2624 32 582 := @join r2642Packed 2642 r2642Den 2624 16 16 279 303 r2642G164 r2642G165
private theorem r2642S2656N32 : Budget r2642Packed 2642 r2642Den 2656 32 949 := @join r2642Packed 2642 r2642Den 2656 16 16 447 502 r2642G166 r2642G167
private theorem r2642S2688N20 : Budget r2642Packed 2642 r2642Den 2688 20 14 := @join r2642Packed 2642 r2642Den 2688 16 4 14 0 r2642G168 r2642G169
private theorem r2642S2304N64 : Budget r2642Packed 2642 r2642Den 2304 64 4 := @join r2642Packed 2642 r2642Den 2304 32 32 2 2 r2642S2304N32 r2642S2336N32
private theorem r2642S2368N64 : Budget r2642Packed 2642 r2642Den 2368 64 257 := @join r2642Packed 2642 r2642Den 2368 32 32 109 148 r2642S2368N32 r2642S2400N32
private theorem r2642S2432N64 : Budget r2642Packed 2642 r2642Den 2432 64 172 := @join r2642Packed 2642 r2642Den 2432 32 32 86 86 r2642S2432N32 r2642S2464N32
private theorem r2642S2496N64 : Budget r2642Packed 2642 r2642Den 2496 64 370 := @join r2642Packed 2642 r2642Den 2496 32 32 137 233 r2642S2496N32 r2642S2528N32
private theorem r2642S2560N64 : Budget r2642Packed 2642 r2642Den 2560 64 848 := @join r2642Packed 2642 r2642Den 2560 32 32 251 597 r2642S2560N32 r2642S2592N32
private theorem r2642S2624N64 : Budget r2642Packed 2642 r2642Den 2624 64 1531 := @join r2642Packed 2642 r2642Den 2624 32 32 582 949 r2642S2624N32 r2642S2656N32
private theorem r2642S2304N128 : Budget r2642Packed 2642 r2642Den 2304 128 261 := @join r2642Packed 2642 r2642Den 2304 64 64 4 257 r2642S2304N64 r2642S2368N64
private theorem r2642S2432N128 : Budget r2642Packed 2642 r2642Den 2432 128 542 := @join r2642Packed 2642 r2642Den 2432 64 64 172 370 r2642S2432N64 r2642S2496N64
private theorem r2642S2560N128 : Budget r2642Packed 2642 r2642Den 2560 128 2379 := @join r2642Packed 2642 r2642Den 2560 64 64 848 1531 r2642S2560N64 r2642S2624N64
private theorem r2642S2304N256 : Budget r2642Packed 2642 r2642Den 2304 256 803 := @join r2642Packed 2642 r2642Den 2304 128 128 261 542 r2642S2304N128 r2642S2432N128
private theorem r2642S2560N148 : Budget r2642Packed 2642 r2642Den 2560 148 2393 := @join r2642Packed 2642 r2642Den 2560 128 20 2379 14 r2642S2560N128 r2642S2688N20
private theorem r2642S2304N404 : Budget r2642Packed 2642 r2642Den 2304 404 3196 := @join r2642Packed 2642 r2642Den 2304 256 148 803 2393 r2642S2304N256 r2642S2560N148
theorem r2642Part3 : Budget r2642Packed 2642 r2642Den 2304 404 3196 := r2642S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
