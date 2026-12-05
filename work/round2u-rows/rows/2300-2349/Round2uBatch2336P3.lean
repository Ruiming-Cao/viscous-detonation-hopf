import Round2uBatch2336Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2336G144 : Budget r2336Packed 2336 r2336Den 2304 16 1 := by decide +kernel
private theorem r2336G145 : Budget r2336Packed 2336 r2336Den 2320 16 5 := by decide +kernel
private theorem r2336G146 : Budget r2336Packed 2336 r2336Den 2336 16 8 := by decide +kernel
private theorem r2336G147 : Budget r2336Packed 2336 r2336Den 2352 16 8 := by decide +kernel
private theorem r2336G148 : Budget r2336Packed 2336 r2336Den 2368 16 5 := by decide +kernel
private theorem r2336G149 : Budget r2336Packed 2336 r2336Den 2384 16 2 := by decide +kernel
private theorem r2336G150 : Budget r2336Packed 2336 r2336Den 2400 16 3 := by decide +kernel
private theorem r2336G151 : Budget r2336Packed 2336 r2336Den 2416 16 3 := by decide +kernel
private theorem r2336G152 : Budget r2336Packed 2336 r2336Den 2432 16 2 := by decide +kernel
private theorem r2336G153 : Budget r2336Packed 2336 r2336Den 2448 16 2 := by decide +kernel
private theorem r2336G154 : Budget r2336Packed 2336 r2336Den 2464 16 1 := by decide +kernel
private theorem r2336G155 : Budget r2336Packed 2336 r2336Den 2480 16 2 := by decide +kernel
private theorem r2336G156 : Budget r2336Packed 2336 r2336Den 2496 16 2 := by decide +kernel
private theorem r2336G157 : Budget r2336Packed 2336 r2336Den 2512 16 2 := by decide +kernel
private theorem r2336G158 : Budget r2336Packed 2336 r2336Den 2528 16 3 := by decide +kernel
private theorem r2336G159 : Budget r2336Packed 2336 r2336Den 2544 16 3 := by decide +kernel
private theorem r2336G160 : Budget r2336Packed 2336 r2336Den 2560 16 6 := by decide +kernel
private theorem r2336G161 : Budget r2336Packed 2336 r2336Den 2576 16 8 := by decide +kernel
private theorem r2336G162 : Budget r2336Packed 2336 r2336Den 2592 16 7 := by decide +kernel
private theorem r2336G163 : Budget r2336Packed 2336 r2336Den 2608 16 5 := by decide +kernel
private theorem r2336G164 : Budget r2336Packed 2336 r2336Den 2624 16 8 := by decide +kernel
private theorem r2336G165 : Budget r2336Packed 2336 r2336Den 2640 16 12 := by decide +kernel
private theorem r2336G166 : Budget r2336Packed 2336 r2336Den 2656 16 14 := by decide +kernel
private theorem r2336G167 : Budget r2336Packed 2336 r2336Den 2672 16 15 := by decide +kernel
private theorem r2336G168 : Budget r2336Packed 2336 r2336Den 2688 16 1 := by decide +kernel
private theorem r2336G169 : Budget r2336Packed 2336 r2336Den 2704 4 0 := by decide +kernel
private theorem r2336S2304N32 : Budget r2336Packed 2336 r2336Den 2304 32 6 := @join r2336Packed 2336 r2336Den 2304 16 16 1 5 r2336G144 r2336G145
private theorem r2336S2336N32 : Budget r2336Packed 2336 r2336Den 2336 32 16 := @join r2336Packed 2336 r2336Den 2336 16 16 8 8 r2336G146 r2336G147
private theorem r2336S2368N32 : Budget r2336Packed 2336 r2336Den 2368 32 7 := @join r2336Packed 2336 r2336Den 2368 16 16 5 2 r2336G148 r2336G149
private theorem r2336S2400N32 : Budget r2336Packed 2336 r2336Den 2400 32 6 := @join r2336Packed 2336 r2336Den 2400 16 16 3 3 r2336G150 r2336G151
private theorem r2336S2432N32 : Budget r2336Packed 2336 r2336Den 2432 32 4 := @join r2336Packed 2336 r2336Den 2432 16 16 2 2 r2336G152 r2336G153
private theorem r2336S2464N32 : Budget r2336Packed 2336 r2336Den 2464 32 3 := @join r2336Packed 2336 r2336Den 2464 16 16 1 2 r2336G154 r2336G155
private theorem r2336S2496N32 : Budget r2336Packed 2336 r2336Den 2496 32 4 := @join r2336Packed 2336 r2336Den 2496 16 16 2 2 r2336G156 r2336G157
private theorem r2336S2528N32 : Budget r2336Packed 2336 r2336Den 2528 32 6 := @join r2336Packed 2336 r2336Den 2528 16 16 3 3 r2336G158 r2336G159
private theorem r2336S2560N32 : Budget r2336Packed 2336 r2336Den 2560 32 14 := @join r2336Packed 2336 r2336Den 2560 16 16 6 8 r2336G160 r2336G161
private theorem r2336S2592N32 : Budget r2336Packed 2336 r2336Den 2592 32 12 := @join r2336Packed 2336 r2336Den 2592 16 16 7 5 r2336G162 r2336G163
private theorem r2336S2624N32 : Budget r2336Packed 2336 r2336Den 2624 32 20 := @join r2336Packed 2336 r2336Den 2624 16 16 8 12 r2336G164 r2336G165
private theorem r2336S2656N32 : Budget r2336Packed 2336 r2336Den 2656 32 29 := @join r2336Packed 2336 r2336Den 2656 16 16 14 15 r2336G166 r2336G167
private theorem r2336S2688N20 : Budget r2336Packed 2336 r2336Den 2688 20 1 := @join r2336Packed 2336 r2336Den 2688 16 4 1 0 r2336G168 r2336G169
private theorem r2336S2304N64 : Budget r2336Packed 2336 r2336Den 2304 64 22 := @join r2336Packed 2336 r2336Den 2304 32 32 6 16 r2336S2304N32 r2336S2336N32
private theorem r2336S2368N64 : Budget r2336Packed 2336 r2336Den 2368 64 13 := @join r2336Packed 2336 r2336Den 2368 32 32 7 6 r2336S2368N32 r2336S2400N32
private theorem r2336S2432N64 : Budget r2336Packed 2336 r2336Den 2432 64 7 := @join r2336Packed 2336 r2336Den 2432 32 32 4 3 r2336S2432N32 r2336S2464N32
private theorem r2336S2496N64 : Budget r2336Packed 2336 r2336Den 2496 64 10 := @join r2336Packed 2336 r2336Den 2496 32 32 4 6 r2336S2496N32 r2336S2528N32
private theorem r2336S2560N64 : Budget r2336Packed 2336 r2336Den 2560 64 26 := @join r2336Packed 2336 r2336Den 2560 32 32 14 12 r2336S2560N32 r2336S2592N32
private theorem r2336S2624N64 : Budget r2336Packed 2336 r2336Den 2624 64 49 := @join r2336Packed 2336 r2336Den 2624 32 32 20 29 r2336S2624N32 r2336S2656N32
private theorem r2336S2304N128 : Budget r2336Packed 2336 r2336Den 2304 128 35 := @join r2336Packed 2336 r2336Den 2304 64 64 22 13 r2336S2304N64 r2336S2368N64
private theorem r2336S2432N128 : Budget r2336Packed 2336 r2336Den 2432 128 17 := @join r2336Packed 2336 r2336Den 2432 64 64 7 10 r2336S2432N64 r2336S2496N64
private theorem r2336S2560N128 : Budget r2336Packed 2336 r2336Den 2560 128 75 := @join r2336Packed 2336 r2336Den 2560 64 64 26 49 r2336S2560N64 r2336S2624N64
private theorem r2336S2304N256 : Budget r2336Packed 2336 r2336Den 2304 256 52 := @join r2336Packed 2336 r2336Den 2304 128 128 35 17 r2336S2304N128 r2336S2432N128
private theorem r2336S2560N148 : Budget r2336Packed 2336 r2336Den 2560 148 76 := @join r2336Packed 2336 r2336Den 2560 128 20 75 1 r2336S2560N128 r2336S2688N20
private theorem r2336S2304N404 : Budget r2336Packed 2336 r2336Den 2304 404 128 := @join r2336Packed 2336 r2336Den 2304 256 148 52 76 r2336S2304N256 r2336S2560N148
theorem r2336Part3 : Budget r2336Packed 2336 r2336Den 2304 404 128 := r2336S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
