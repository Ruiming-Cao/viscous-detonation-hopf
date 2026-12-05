import Round2uBatch2600Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2600G144 : Budget r2600Packed 2600 r2600Den 2304 16 1 := by decide +kernel
private theorem r2600G145 : Budget r2600Packed 2600 r2600Den 2320 16 1 := by decide +kernel
private theorem r2600G146 : Budget r2600Packed 2600 r2600Den 2336 16 1 := by decide +kernel
private theorem r2600G147 : Budget r2600Packed 2600 r2600Den 2352 16 1 := by decide +kernel
private theorem r2600G148 : Budget r2600Packed 2600 r2600Den 2368 16 1 := by decide +kernel
private theorem r2600G149 : Budget r2600Packed 2600 r2600Den 2384 16 19 := by decide +kernel
private theorem r2600G150 : Budget r2600Packed 2600 r2600Den 2400 16 19 := by decide +kernel
private theorem r2600G151 : Budget r2600Packed 2600 r2600Den 2416 16 16 := by decide +kernel
private theorem r2600G152 : Budget r2600Packed 2600 r2600Den 2432 16 9 := by decide +kernel
private theorem r2600G153 : Budget r2600Packed 2600 r2600Den 2448 16 9 := by decide +kernel
private theorem r2600G154 : Budget r2600Packed 2600 r2600Den 2464 16 7 := by decide +kernel
private theorem r2600G155 : Budget r2600Packed 2600 r2600Den 2480 16 6 := by decide +kernel
private theorem r2600G156 : Budget r2600Packed 2600 r2600Den 2496 16 12 := by decide +kernel
private theorem r2600G157 : Budget r2600Packed 2600 r2600Den 2512 16 13 := by decide +kernel
private theorem r2600G158 : Budget r2600Packed 2600 r2600Den 2528 16 9 := by decide +kernel
private theorem r2600G159 : Budget r2600Packed 2600 r2600Den 2544 16 25 := by decide +kernel
private theorem r2600G160 : Budget r2600Packed 2600 r2600Den 2560 16 16 := by decide +kernel
private theorem r2600G161 : Budget r2600Packed 2600 r2600Den 2576 16 37 := by decide +kernel
private theorem r2600G162 : Budget r2600Packed 2600 r2600Den 2592 16 21 := by decide +kernel
private theorem r2600G163 : Budget r2600Packed 2600 r2600Den 2608 16 30 := by decide +kernel
private theorem r2600G164 : Budget r2600Packed 2600 r2600Den 2624 16 39 := by decide +kernel
private theorem r2600G165 : Budget r2600Packed 2600 r2600Den 2640 16 66 := by decide +kernel
private theorem r2600G166 : Budget r2600Packed 2600 r2600Den 2656 16 34 := by decide +kernel
private theorem r2600G167 : Budget r2600Packed 2600 r2600Den 2672 16 77 := by decide +kernel
private theorem r2600G168 : Budget r2600Packed 2600 r2600Den 2688 16 2 := by decide +kernel
private theorem r2600G169 : Budget r2600Packed 2600 r2600Den 2704 4 0 := by decide +kernel
private theorem r2600S2304N32 : Budget r2600Packed 2600 r2600Den 2304 32 2 := @join r2600Packed 2600 r2600Den 2304 16 16 1 1 r2600G144 r2600G145
private theorem r2600S2336N32 : Budget r2600Packed 2600 r2600Den 2336 32 2 := @join r2600Packed 2600 r2600Den 2336 16 16 1 1 r2600G146 r2600G147
private theorem r2600S2368N32 : Budget r2600Packed 2600 r2600Den 2368 32 20 := @join r2600Packed 2600 r2600Den 2368 16 16 1 19 r2600G148 r2600G149
private theorem r2600S2400N32 : Budget r2600Packed 2600 r2600Den 2400 32 35 := @join r2600Packed 2600 r2600Den 2400 16 16 19 16 r2600G150 r2600G151
private theorem r2600S2432N32 : Budget r2600Packed 2600 r2600Den 2432 32 18 := @join r2600Packed 2600 r2600Den 2432 16 16 9 9 r2600G152 r2600G153
private theorem r2600S2464N32 : Budget r2600Packed 2600 r2600Den 2464 32 13 := @join r2600Packed 2600 r2600Den 2464 16 16 7 6 r2600G154 r2600G155
private theorem r2600S2496N32 : Budget r2600Packed 2600 r2600Den 2496 32 25 := @join r2600Packed 2600 r2600Den 2496 16 16 12 13 r2600G156 r2600G157
private theorem r2600S2528N32 : Budget r2600Packed 2600 r2600Den 2528 32 34 := @join r2600Packed 2600 r2600Den 2528 16 16 9 25 r2600G158 r2600G159
private theorem r2600S2560N32 : Budget r2600Packed 2600 r2600Den 2560 32 53 := @join r2600Packed 2600 r2600Den 2560 16 16 16 37 r2600G160 r2600G161
private theorem r2600S2592N32 : Budget r2600Packed 2600 r2600Den 2592 32 51 := @join r2600Packed 2600 r2600Den 2592 16 16 21 30 r2600G162 r2600G163
private theorem r2600S2624N32 : Budget r2600Packed 2600 r2600Den 2624 32 105 := @join r2600Packed 2600 r2600Den 2624 16 16 39 66 r2600G164 r2600G165
private theorem r2600S2656N32 : Budget r2600Packed 2600 r2600Den 2656 32 111 := @join r2600Packed 2600 r2600Den 2656 16 16 34 77 r2600G166 r2600G167
private theorem r2600S2688N20 : Budget r2600Packed 2600 r2600Den 2688 20 2 := @join r2600Packed 2600 r2600Den 2688 16 4 2 0 r2600G168 r2600G169
private theorem r2600S2304N64 : Budget r2600Packed 2600 r2600Den 2304 64 4 := @join r2600Packed 2600 r2600Den 2304 32 32 2 2 r2600S2304N32 r2600S2336N32
private theorem r2600S2368N64 : Budget r2600Packed 2600 r2600Den 2368 64 55 := @join r2600Packed 2600 r2600Den 2368 32 32 20 35 r2600S2368N32 r2600S2400N32
private theorem r2600S2432N64 : Budget r2600Packed 2600 r2600Den 2432 64 31 := @join r2600Packed 2600 r2600Den 2432 32 32 18 13 r2600S2432N32 r2600S2464N32
private theorem r2600S2496N64 : Budget r2600Packed 2600 r2600Den 2496 64 59 := @join r2600Packed 2600 r2600Den 2496 32 32 25 34 r2600S2496N32 r2600S2528N32
private theorem r2600S2560N64 : Budget r2600Packed 2600 r2600Den 2560 64 104 := @join r2600Packed 2600 r2600Den 2560 32 32 53 51 r2600S2560N32 r2600S2592N32
private theorem r2600S2624N64 : Budget r2600Packed 2600 r2600Den 2624 64 216 := @join r2600Packed 2600 r2600Den 2624 32 32 105 111 r2600S2624N32 r2600S2656N32
private theorem r2600S2304N128 : Budget r2600Packed 2600 r2600Den 2304 128 59 := @join r2600Packed 2600 r2600Den 2304 64 64 4 55 r2600S2304N64 r2600S2368N64
private theorem r2600S2432N128 : Budget r2600Packed 2600 r2600Den 2432 128 90 := @join r2600Packed 2600 r2600Den 2432 64 64 31 59 r2600S2432N64 r2600S2496N64
private theorem r2600S2560N128 : Budget r2600Packed 2600 r2600Den 2560 128 320 := @join r2600Packed 2600 r2600Den 2560 64 64 104 216 r2600S2560N64 r2600S2624N64
private theorem r2600S2304N256 : Budget r2600Packed 2600 r2600Den 2304 256 149 := @join r2600Packed 2600 r2600Den 2304 128 128 59 90 r2600S2304N128 r2600S2432N128
private theorem r2600S2560N148 : Budget r2600Packed 2600 r2600Den 2560 148 322 := @join r2600Packed 2600 r2600Den 2560 128 20 320 2 r2600S2560N128 r2600S2688N20
private theorem r2600S2304N404 : Budget r2600Packed 2600 r2600Den 2304 404 471 := @join r2600Packed 2600 r2600Den 2304 256 148 149 322 r2600S2304N256 r2600S2560N148
theorem r2600Part3 : Budget r2600Packed 2600 r2600Den 2304 404 471 := r2600S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
