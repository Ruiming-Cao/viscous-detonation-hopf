import Round2uBatch2583Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2583G144 : Budget r2583Packed 2583 r2583Den 2304 16 1 := by decide +kernel
private theorem r2583G145 : Budget r2583Packed 2583 r2583Den 2320 16 1 := by decide +kernel
private theorem r2583G146 : Budget r2583Packed 2583 r2583Den 2336 16 1 := by decide +kernel
private theorem r2583G147 : Budget r2583Packed 2583 r2583Den 2352 16 1 := by decide +kernel
private theorem r2583G148 : Budget r2583Packed 2583 r2583Den 2368 16 1 := by decide +kernel
private theorem r2583G149 : Budget r2583Packed 2583 r2583Den 2384 16 3 := by decide +kernel
private theorem r2583G150 : Budget r2583Packed 2583 r2583Den 2400 16 3 := by decide +kernel
private theorem r2583G151 : Budget r2583Packed 2583 r2583Den 2416 16 2 := by decide +kernel
private theorem r2583G152 : Budget r2583Packed 2583 r2583Den 2432 16 3 := by decide +kernel
private theorem r2583G153 : Budget r2583Packed 2583 r2583Den 2448 16 2 := by decide +kernel
private theorem r2583G154 : Budget r2583Packed 2583 r2583Den 2464 16 3 := by decide +kernel
private theorem r2583G155 : Budget r2583Packed 2583 r2583Den 2480 16 3 := by decide +kernel
private theorem r2583G156 : Budget r2583Packed 2583 r2583Den 2496 16 5 := by decide +kernel
private theorem r2583G157 : Budget r2583Packed 2583 r2583Den 2512 16 10 := by decide +kernel
private theorem r2583G158 : Budget r2583Packed 2583 r2583Den 2528 16 63 := by decide +kernel
private theorem r2583G159 : Budget r2583Packed 2583 r2583Den 2544 16 97 := by decide +kernel
private theorem r2583G160 : Budget r2583Packed 2583 r2583Den 2560 16 197 := by decide +kernel
private theorem r2583G161 : Budget r2583Packed 2583 r2583Den 2576 16 96 := by decide +kernel
private theorem r2583G162 : Budget r2583Packed 2583 r2583Den 2592 16 7 := by decide +kernel
private theorem r2583G163 : Budget r2583Packed 2583 r2583Den 2608 16 10 := by decide +kernel
private theorem r2583G164 : Budget r2583Packed 2583 r2583Den 2624 16 6 := by decide +kernel
private theorem r2583G165 : Budget r2583Packed 2583 r2583Den 2640 16 9 := by decide +kernel
private theorem r2583G166 : Budget r2583Packed 2583 r2583Den 2656 16 13 := by decide +kernel
private theorem r2583G167 : Budget r2583Packed 2583 r2583Den 2672 16 19 := by decide +kernel
private theorem r2583G168 : Budget r2583Packed 2583 r2583Den 2688 16 1 := by decide +kernel
private theorem r2583G169 : Budget r2583Packed 2583 r2583Den 2704 4 0 := by decide +kernel
private theorem r2583S2304N32 : Budget r2583Packed 2583 r2583Den 2304 32 2 := @join r2583Packed 2583 r2583Den 2304 16 16 1 1 r2583G144 r2583G145
private theorem r2583S2336N32 : Budget r2583Packed 2583 r2583Den 2336 32 2 := @join r2583Packed 2583 r2583Den 2336 16 16 1 1 r2583G146 r2583G147
private theorem r2583S2368N32 : Budget r2583Packed 2583 r2583Den 2368 32 4 := @join r2583Packed 2583 r2583Den 2368 16 16 1 3 r2583G148 r2583G149
private theorem r2583S2400N32 : Budget r2583Packed 2583 r2583Den 2400 32 5 := @join r2583Packed 2583 r2583Den 2400 16 16 3 2 r2583G150 r2583G151
private theorem r2583S2432N32 : Budget r2583Packed 2583 r2583Den 2432 32 5 := @join r2583Packed 2583 r2583Den 2432 16 16 3 2 r2583G152 r2583G153
private theorem r2583S2464N32 : Budget r2583Packed 2583 r2583Den 2464 32 6 := @join r2583Packed 2583 r2583Den 2464 16 16 3 3 r2583G154 r2583G155
private theorem r2583S2496N32 : Budget r2583Packed 2583 r2583Den 2496 32 15 := @join r2583Packed 2583 r2583Den 2496 16 16 5 10 r2583G156 r2583G157
private theorem r2583S2528N32 : Budget r2583Packed 2583 r2583Den 2528 32 160 := @join r2583Packed 2583 r2583Den 2528 16 16 63 97 r2583G158 r2583G159
private theorem r2583S2560N32 : Budget r2583Packed 2583 r2583Den 2560 32 293 := @join r2583Packed 2583 r2583Den 2560 16 16 197 96 r2583G160 r2583G161
private theorem r2583S2592N32 : Budget r2583Packed 2583 r2583Den 2592 32 17 := @join r2583Packed 2583 r2583Den 2592 16 16 7 10 r2583G162 r2583G163
private theorem r2583S2624N32 : Budget r2583Packed 2583 r2583Den 2624 32 15 := @join r2583Packed 2583 r2583Den 2624 16 16 6 9 r2583G164 r2583G165
private theorem r2583S2656N32 : Budget r2583Packed 2583 r2583Den 2656 32 32 := @join r2583Packed 2583 r2583Den 2656 16 16 13 19 r2583G166 r2583G167
private theorem r2583S2688N20 : Budget r2583Packed 2583 r2583Den 2688 20 1 := @join r2583Packed 2583 r2583Den 2688 16 4 1 0 r2583G168 r2583G169
private theorem r2583S2304N64 : Budget r2583Packed 2583 r2583Den 2304 64 4 := @join r2583Packed 2583 r2583Den 2304 32 32 2 2 r2583S2304N32 r2583S2336N32
private theorem r2583S2368N64 : Budget r2583Packed 2583 r2583Den 2368 64 9 := @join r2583Packed 2583 r2583Den 2368 32 32 4 5 r2583S2368N32 r2583S2400N32
private theorem r2583S2432N64 : Budget r2583Packed 2583 r2583Den 2432 64 11 := @join r2583Packed 2583 r2583Den 2432 32 32 5 6 r2583S2432N32 r2583S2464N32
private theorem r2583S2496N64 : Budget r2583Packed 2583 r2583Den 2496 64 175 := @join r2583Packed 2583 r2583Den 2496 32 32 15 160 r2583S2496N32 r2583S2528N32
private theorem r2583S2560N64 : Budget r2583Packed 2583 r2583Den 2560 64 310 := @join r2583Packed 2583 r2583Den 2560 32 32 293 17 r2583S2560N32 r2583S2592N32
private theorem r2583S2624N64 : Budget r2583Packed 2583 r2583Den 2624 64 47 := @join r2583Packed 2583 r2583Den 2624 32 32 15 32 r2583S2624N32 r2583S2656N32
private theorem r2583S2304N128 : Budget r2583Packed 2583 r2583Den 2304 128 13 := @join r2583Packed 2583 r2583Den 2304 64 64 4 9 r2583S2304N64 r2583S2368N64
private theorem r2583S2432N128 : Budget r2583Packed 2583 r2583Den 2432 128 186 := @join r2583Packed 2583 r2583Den 2432 64 64 11 175 r2583S2432N64 r2583S2496N64
private theorem r2583S2560N128 : Budget r2583Packed 2583 r2583Den 2560 128 357 := @join r2583Packed 2583 r2583Den 2560 64 64 310 47 r2583S2560N64 r2583S2624N64
private theorem r2583S2304N256 : Budget r2583Packed 2583 r2583Den 2304 256 199 := @join r2583Packed 2583 r2583Den 2304 128 128 13 186 r2583S2304N128 r2583S2432N128
private theorem r2583S2560N148 : Budget r2583Packed 2583 r2583Den 2560 148 358 := @join r2583Packed 2583 r2583Den 2560 128 20 357 1 r2583S2560N128 r2583S2688N20
private theorem r2583S2304N404 : Budget r2583Packed 2583 r2583Den 2304 404 557 := @join r2583Packed 2583 r2583Den 2304 256 148 199 358 r2583S2304N256 r2583S2560N148
theorem r2583Part3 : Budget r2583Packed 2583 r2583Den 2304 404 557 := r2583S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
