import Round2uBatch0585Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0585G144 : Budget r0585Packed 585 r0585Den 2304 16 1 := by decide +kernel
private theorem r0585G145 : Budget r0585Packed 585 r0585Den 2320 16 1 := by decide +kernel
private theorem r0585G146 : Budget r0585Packed 585 r0585Den 2336 16 1 := by decide +kernel
private theorem r0585G147 : Budget r0585Packed 585 r0585Den 2352 16 1 := by decide +kernel
private theorem r0585G148 : Budget r0585Packed 585 r0585Den 2368 16 1 := by decide +kernel
private theorem r0585G149 : Budget r0585Packed 585 r0585Den 2384 16 1 := by decide +kernel
private theorem r0585G150 : Budget r0585Packed 585 r0585Den 2400 16 1 := by decide +kernel
private theorem r0585G151 : Budget r0585Packed 585 r0585Den 2416 16 1 := by decide +kernel
private theorem r0585G152 : Budget r0585Packed 585 r0585Den 2432 16 1 := by decide +kernel
private theorem r0585G153 : Budget r0585Packed 585 r0585Den 2448 16 1 := by decide +kernel
private theorem r0585G154 : Budget r0585Packed 585 r0585Den 2464 16 1 := by decide +kernel
private theorem r0585G155 : Budget r0585Packed 585 r0585Den 2480 16 1 := by decide +kernel
private theorem r0585G156 : Budget r0585Packed 585 r0585Den 2496 16 1 := by decide +kernel
private theorem r0585G157 : Budget r0585Packed 585 r0585Den 2512 16 1 := by decide +kernel
private theorem r0585G158 : Budget r0585Packed 585 r0585Den 2528 16 1 := by decide +kernel
private theorem r0585G159 : Budget r0585Packed 585 r0585Den 2544 16 1 := by decide +kernel
private theorem r0585G160 : Budget r0585Packed 585 r0585Den 2560 16 1 := by decide +kernel
private theorem r0585G161 : Budget r0585Packed 585 r0585Den 2576 16 1 := by decide +kernel
private theorem r0585G162 : Budget r0585Packed 585 r0585Den 2592 16 1 := by decide +kernel
private theorem r0585G163 : Budget r0585Packed 585 r0585Den 2608 16 1 := by decide +kernel
private theorem r0585G164 : Budget r0585Packed 585 r0585Den 2624 16 1 := by decide +kernel
private theorem r0585G165 : Budget r0585Packed 585 r0585Den 2640 16 1 := by decide +kernel
private theorem r0585G166 : Budget r0585Packed 585 r0585Den 2656 16 1 := by decide +kernel
private theorem r0585G167 : Budget r0585Packed 585 r0585Den 2672 16 1 := by decide +kernel
private theorem r0585G168 : Budget r0585Packed 585 r0585Den 2688 16 1 := by decide +kernel
private theorem r0585G169 : Budget r0585Packed 585 r0585Den 2704 4 0 := by decide +kernel
private theorem r0585S2304N32 : Budget r0585Packed 585 r0585Den 2304 32 2 := @join r0585Packed 585 r0585Den 2304 16 16 1 1 r0585G144 r0585G145
private theorem r0585S2336N32 : Budget r0585Packed 585 r0585Den 2336 32 2 := @join r0585Packed 585 r0585Den 2336 16 16 1 1 r0585G146 r0585G147
private theorem r0585S2368N32 : Budget r0585Packed 585 r0585Den 2368 32 2 := @join r0585Packed 585 r0585Den 2368 16 16 1 1 r0585G148 r0585G149
private theorem r0585S2400N32 : Budget r0585Packed 585 r0585Den 2400 32 2 := @join r0585Packed 585 r0585Den 2400 16 16 1 1 r0585G150 r0585G151
private theorem r0585S2432N32 : Budget r0585Packed 585 r0585Den 2432 32 2 := @join r0585Packed 585 r0585Den 2432 16 16 1 1 r0585G152 r0585G153
private theorem r0585S2464N32 : Budget r0585Packed 585 r0585Den 2464 32 2 := @join r0585Packed 585 r0585Den 2464 16 16 1 1 r0585G154 r0585G155
private theorem r0585S2496N32 : Budget r0585Packed 585 r0585Den 2496 32 2 := @join r0585Packed 585 r0585Den 2496 16 16 1 1 r0585G156 r0585G157
private theorem r0585S2528N32 : Budget r0585Packed 585 r0585Den 2528 32 2 := @join r0585Packed 585 r0585Den 2528 16 16 1 1 r0585G158 r0585G159
private theorem r0585S2560N32 : Budget r0585Packed 585 r0585Den 2560 32 2 := @join r0585Packed 585 r0585Den 2560 16 16 1 1 r0585G160 r0585G161
private theorem r0585S2592N32 : Budget r0585Packed 585 r0585Den 2592 32 2 := @join r0585Packed 585 r0585Den 2592 16 16 1 1 r0585G162 r0585G163
private theorem r0585S2624N32 : Budget r0585Packed 585 r0585Den 2624 32 2 := @join r0585Packed 585 r0585Den 2624 16 16 1 1 r0585G164 r0585G165
private theorem r0585S2656N32 : Budget r0585Packed 585 r0585Den 2656 32 2 := @join r0585Packed 585 r0585Den 2656 16 16 1 1 r0585G166 r0585G167
private theorem r0585S2688N20 : Budget r0585Packed 585 r0585Den 2688 20 1 := @join r0585Packed 585 r0585Den 2688 16 4 1 0 r0585G168 r0585G169
private theorem r0585S2304N64 : Budget r0585Packed 585 r0585Den 2304 64 4 := @join r0585Packed 585 r0585Den 2304 32 32 2 2 r0585S2304N32 r0585S2336N32
private theorem r0585S2368N64 : Budget r0585Packed 585 r0585Den 2368 64 4 := @join r0585Packed 585 r0585Den 2368 32 32 2 2 r0585S2368N32 r0585S2400N32
private theorem r0585S2432N64 : Budget r0585Packed 585 r0585Den 2432 64 4 := @join r0585Packed 585 r0585Den 2432 32 32 2 2 r0585S2432N32 r0585S2464N32
private theorem r0585S2496N64 : Budget r0585Packed 585 r0585Den 2496 64 4 := @join r0585Packed 585 r0585Den 2496 32 32 2 2 r0585S2496N32 r0585S2528N32
private theorem r0585S2560N64 : Budget r0585Packed 585 r0585Den 2560 64 4 := @join r0585Packed 585 r0585Den 2560 32 32 2 2 r0585S2560N32 r0585S2592N32
private theorem r0585S2624N64 : Budget r0585Packed 585 r0585Den 2624 64 4 := @join r0585Packed 585 r0585Den 2624 32 32 2 2 r0585S2624N32 r0585S2656N32
private theorem r0585S2304N128 : Budget r0585Packed 585 r0585Den 2304 128 8 := @join r0585Packed 585 r0585Den 2304 64 64 4 4 r0585S2304N64 r0585S2368N64
private theorem r0585S2432N128 : Budget r0585Packed 585 r0585Den 2432 128 8 := @join r0585Packed 585 r0585Den 2432 64 64 4 4 r0585S2432N64 r0585S2496N64
private theorem r0585S2560N128 : Budget r0585Packed 585 r0585Den 2560 128 8 := @join r0585Packed 585 r0585Den 2560 64 64 4 4 r0585S2560N64 r0585S2624N64
private theorem r0585S2304N256 : Budget r0585Packed 585 r0585Den 2304 256 16 := @join r0585Packed 585 r0585Den 2304 128 128 8 8 r0585S2304N128 r0585S2432N128
private theorem r0585S2560N148 : Budget r0585Packed 585 r0585Den 2560 148 9 := @join r0585Packed 585 r0585Den 2560 128 20 8 1 r0585S2560N128 r0585S2688N20
private theorem r0585S2304N404 : Budget r0585Packed 585 r0585Den 2304 404 25 := @join r0585Packed 585 r0585Den 2304 256 148 16 9 r0585S2304N256 r0585S2560N148
theorem r0585Part3 : Budget r0585Packed 585 r0585Den 2304 404 25 := r0585S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
