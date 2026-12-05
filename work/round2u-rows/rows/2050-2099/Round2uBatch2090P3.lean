import Round2uBatch2090Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2090G144 : Budget r2090Packed 2090 r2090Den 2304 16 1 := by decide +kernel
private theorem r2090G145 : Budget r2090Packed 2090 r2090Den 2320 16 1 := by decide +kernel
private theorem r2090G146 : Budget r2090Packed 2090 r2090Den 2336 16 1 := by decide +kernel
private theorem r2090G147 : Budget r2090Packed 2090 r2090Den 2352 16 1 := by decide +kernel
private theorem r2090G148 : Budget r2090Packed 2090 r2090Den 2368 16 1 := by decide +kernel
private theorem r2090G149 : Budget r2090Packed 2090 r2090Den 2384 16 1 := by decide +kernel
private theorem r2090G150 : Budget r2090Packed 2090 r2090Den 2400 16 1 := by decide +kernel
private theorem r2090G151 : Budget r2090Packed 2090 r2090Den 2416 16 1 := by decide +kernel
private theorem r2090G152 : Budget r2090Packed 2090 r2090Den 2432 16 1 := by decide +kernel
private theorem r2090G153 : Budget r2090Packed 2090 r2090Den 2448 16 1 := by decide +kernel
private theorem r2090G154 : Budget r2090Packed 2090 r2090Den 2464 16 1 := by decide +kernel
private theorem r2090G155 : Budget r2090Packed 2090 r2090Den 2480 16 1 := by decide +kernel
private theorem r2090G156 : Budget r2090Packed 2090 r2090Den 2496 16 1 := by decide +kernel
private theorem r2090G157 : Budget r2090Packed 2090 r2090Den 2512 16 1 := by decide +kernel
private theorem r2090G158 : Budget r2090Packed 2090 r2090Den 2528 16 1 := by decide +kernel
private theorem r2090G159 : Budget r2090Packed 2090 r2090Den 2544 16 1 := by decide +kernel
private theorem r2090G160 : Budget r2090Packed 2090 r2090Den 2560 16 1 := by decide +kernel
private theorem r2090G161 : Budget r2090Packed 2090 r2090Den 2576 16 1 := by decide +kernel
private theorem r2090G162 : Budget r2090Packed 2090 r2090Den 2592 16 1 := by decide +kernel
private theorem r2090G163 : Budget r2090Packed 2090 r2090Den 2608 16 1 := by decide +kernel
private theorem r2090G164 : Budget r2090Packed 2090 r2090Den 2624 16 1 := by decide +kernel
private theorem r2090G165 : Budget r2090Packed 2090 r2090Den 2640 16 1 := by decide +kernel
private theorem r2090G166 : Budget r2090Packed 2090 r2090Den 2656 16 1 := by decide +kernel
private theorem r2090G167 : Budget r2090Packed 2090 r2090Den 2672 16 1 := by decide +kernel
private theorem r2090G168 : Budget r2090Packed 2090 r2090Den 2688 16 1 := by decide +kernel
private theorem r2090G169 : Budget r2090Packed 2090 r2090Den 2704 4 0 := by decide +kernel
private theorem r2090S2304N32 : Budget r2090Packed 2090 r2090Den 2304 32 2 := @join r2090Packed 2090 r2090Den 2304 16 16 1 1 r2090G144 r2090G145
private theorem r2090S2336N32 : Budget r2090Packed 2090 r2090Den 2336 32 2 := @join r2090Packed 2090 r2090Den 2336 16 16 1 1 r2090G146 r2090G147
private theorem r2090S2368N32 : Budget r2090Packed 2090 r2090Den 2368 32 2 := @join r2090Packed 2090 r2090Den 2368 16 16 1 1 r2090G148 r2090G149
private theorem r2090S2400N32 : Budget r2090Packed 2090 r2090Den 2400 32 2 := @join r2090Packed 2090 r2090Den 2400 16 16 1 1 r2090G150 r2090G151
private theorem r2090S2432N32 : Budget r2090Packed 2090 r2090Den 2432 32 2 := @join r2090Packed 2090 r2090Den 2432 16 16 1 1 r2090G152 r2090G153
private theorem r2090S2464N32 : Budget r2090Packed 2090 r2090Den 2464 32 2 := @join r2090Packed 2090 r2090Den 2464 16 16 1 1 r2090G154 r2090G155
private theorem r2090S2496N32 : Budget r2090Packed 2090 r2090Den 2496 32 2 := @join r2090Packed 2090 r2090Den 2496 16 16 1 1 r2090G156 r2090G157
private theorem r2090S2528N32 : Budget r2090Packed 2090 r2090Den 2528 32 2 := @join r2090Packed 2090 r2090Den 2528 16 16 1 1 r2090G158 r2090G159
private theorem r2090S2560N32 : Budget r2090Packed 2090 r2090Den 2560 32 2 := @join r2090Packed 2090 r2090Den 2560 16 16 1 1 r2090G160 r2090G161
private theorem r2090S2592N32 : Budget r2090Packed 2090 r2090Den 2592 32 2 := @join r2090Packed 2090 r2090Den 2592 16 16 1 1 r2090G162 r2090G163
private theorem r2090S2624N32 : Budget r2090Packed 2090 r2090Den 2624 32 2 := @join r2090Packed 2090 r2090Den 2624 16 16 1 1 r2090G164 r2090G165
private theorem r2090S2656N32 : Budget r2090Packed 2090 r2090Den 2656 32 2 := @join r2090Packed 2090 r2090Den 2656 16 16 1 1 r2090G166 r2090G167
private theorem r2090S2688N20 : Budget r2090Packed 2090 r2090Den 2688 20 1 := @join r2090Packed 2090 r2090Den 2688 16 4 1 0 r2090G168 r2090G169
private theorem r2090S2304N64 : Budget r2090Packed 2090 r2090Den 2304 64 4 := @join r2090Packed 2090 r2090Den 2304 32 32 2 2 r2090S2304N32 r2090S2336N32
private theorem r2090S2368N64 : Budget r2090Packed 2090 r2090Den 2368 64 4 := @join r2090Packed 2090 r2090Den 2368 32 32 2 2 r2090S2368N32 r2090S2400N32
private theorem r2090S2432N64 : Budget r2090Packed 2090 r2090Den 2432 64 4 := @join r2090Packed 2090 r2090Den 2432 32 32 2 2 r2090S2432N32 r2090S2464N32
private theorem r2090S2496N64 : Budget r2090Packed 2090 r2090Den 2496 64 4 := @join r2090Packed 2090 r2090Den 2496 32 32 2 2 r2090S2496N32 r2090S2528N32
private theorem r2090S2560N64 : Budget r2090Packed 2090 r2090Den 2560 64 4 := @join r2090Packed 2090 r2090Den 2560 32 32 2 2 r2090S2560N32 r2090S2592N32
private theorem r2090S2624N64 : Budget r2090Packed 2090 r2090Den 2624 64 4 := @join r2090Packed 2090 r2090Den 2624 32 32 2 2 r2090S2624N32 r2090S2656N32
private theorem r2090S2304N128 : Budget r2090Packed 2090 r2090Den 2304 128 8 := @join r2090Packed 2090 r2090Den 2304 64 64 4 4 r2090S2304N64 r2090S2368N64
private theorem r2090S2432N128 : Budget r2090Packed 2090 r2090Den 2432 128 8 := @join r2090Packed 2090 r2090Den 2432 64 64 4 4 r2090S2432N64 r2090S2496N64
private theorem r2090S2560N128 : Budget r2090Packed 2090 r2090Den 2560 128 8 := @join r2090Packed 2090 r2090Den 2560 64 64 4 4 r2090S2560N64 r2090S2624N64
private theorem r2090S2304N256 : Budget r2090Packed 2090 r2090Den 2304 256 16 := @join r2090Packed 2090 r2090Den 2304 128 128 8 8 r2090S2304N128 r2090S2432N128
private theorem r2090S2560N148 : Budget r2090Packed 2090 r2090Den 2560 148 9 := @join r2090Packed 2090 r2090Den 2560 128 20 8 1 r2090S2560N128 r2090S2688N20
private theorem r2090S2304N404 : Budget r2090Packed 2090 r2090Den 2304 404 25 := @join r2090Packed 2090 r2090Den 2304 256 148 16 9 r2090S2304N256 r2090S2560N148
theorem r2090Part3 : Budget r2090Packed 2090 r2090Den 2304 404 25 := r2090S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
