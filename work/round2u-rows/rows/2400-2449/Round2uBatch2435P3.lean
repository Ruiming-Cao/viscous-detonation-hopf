import Round2uBatch2435Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2435G144 : Budget r2435Packed 2435 r2435Den 2304 16 1 := by decide +kernel
private theorem r2435G145 : Budget r2435Packed 2435 r2435Den 2320 16 1 := by decide +kernel
private theorem r2435G146 : Budget r2435Packed 2435 r2435Den 2336 16 1 := by decide +kernel
private theorem r2435G147 : Budget r2435Packed 2435 r2435Den 2352 16 1 := by decide +kernel
private theorem r2435G148 : Budget r2435Packed 2435 r2435Den 2368 16 2 := by decide +kernel
private theorem r2435G149 : Budget r2435Packed 2435 r2435Den 2384 16 29 := by decide +kernel
private theorem r2435G150 : Budget r2435Packed 2435 r2435Den 2400 16 35 := by decide +kernel
private theorem r2435G151 : Budget r2435Packed 2435 r2435Den 2416 16 38 := by decide +kernel
private theorem r2435G152 : Budget r2435Packed 2435 r2435Den 2432 16 23 := by decide +kernel
private theorem r2435G153 : Budget r2435Packed 2435 r2435Den 2448 16 20 := by decide +kernel
private theorem r2435G154 : Budget r2435Packed 2435 r2435Den 2464 16 17 := by decide +kernel
private theorem r2435G155 : Budget r2435Packed 2435 r2435Den 2480 16 16 := by decide +kernel
private theorem r2435G156 : Budget r2435Packed 2435 r2435Den 2496 16 18 := by decide +kernel
private theorem r2435G157 : Budget r2435Packed 2435 r2435Den 2512 16 18 := by decide +kernel
private theorem r2435G158 : Budget r2435Packed 2435 r2435Den 2528 16 28 := by decide +kernel
private theorem r2435G159 : Budget r2435Packed 2435 r2435Den 2544 16 46 := by decide +kernel
private theorem r2435G160 : Budget r2435Packed 2435 r2435Den 2560 16 60 := by decide +kernel
private theorem r2435G161 : Budget r2435Packed 2435 r2435Den 2576 16 50 := by decide +kernel
private theorem r2435G162 : Budget r2435Packed 2435 r2435Den 2592 16 61 := by decide +kernel
private theorem r2435G163 : Budget r2435Packed 2435 r2435Den 2608 16 91 := by decide +kernel
private theorem r2435G164 : Budget r2435Packed 2435 r2435Den 2624 16 76 := by decide +kernel
private theorem r2435G165 : Budget r2435Packed 2435 r2435Den 2640 16 204 := by decide +kernel
private theorem r2435G166 : Budget r2435Packed 2435 r2435Den 2656 16 215 := by decide +kernel
private theorem r2435G167 : Budget r2435Packed 2435 r2435Den 2672 16 173 := by decide +kernel
private theorem r2435G168 : Budget r2435Packed 2435 r2435Den 2688 16 4 := by decide +kernel
private theorem r2435G169 : Budget r2435Packed 2435 r2435Den 2704 4 0 := by decide +kernel
private theorem r2435S2304N32 : Budget r2435Packed 2435 r2435Den 2304 32 2 := @join r2435Packed 2435 r2435Den 2304 16 16 1 1 r2435G144 r2435G145
private theorem r2435S2336N32 : Budget r2435Packed 2435 r2435Den 2336 32 2 := @join r2435Packed 2435 r2435Den 2336 16 16 1 1 r2435G146 r2435G147
private theorem r2435S2368N32 : Budget r2435Packed 2435 r2435Den 2368 32 31 := @join r2435Packed 2435 r2435Den 2368 16 16 2 29 r2435G148 r2435G149
private theorem r2435S2400N32 : Budget r2435Packed 2435 r2435Den 2400 32 73 := @join r2435Packed 2435 r2435Den 2400 16 16 35 38 r2435G150 r2435G151
private theorem r2435S2432N32 : Budget r2435Packed 2435 r2435Den 2432 32 43 := @join r2435Packed 2435 r2435Den 2432 16 16 23 20 r2435G152 r2435G153
private theorem r2435S2464N32 : Budget r2435Packed 2435 r2435Den 2464 32 33 := @join r2435Packed 2435 r2435Den 2464 16 16 17 16 r2435G154 r2435G155
private theorem r2435S2496N32 : Budget r2435Packed 2435 r2435Den 2496 32 36 := @join r2435Packed 2435 r2435Den 2496 16 16 18 18 r2435G156 r2435G157
private theorem r2435S2528N32 : Budget r2435Packed 2435 r2435Den 2528 32 74 := @join r2435Packed 2435 r2435Den 2528 16 16 28 46 r2435G158 r2435G159
private theorem r2435S2560N32 : Budget r2435Packed 2435 r2435Den 2560 32 110 := @join r2435Packed 2435 r2435Den 2560 16 16 60 50 r2435G160 r2435G161
private theorem r2435S2592N32 : Budget r2435Packed 2435 r2435Den 2592 32 152 := @join r2435Packed 2435 r2435Den 2592 16 16 61 91 r2435G162 r2435G163
private theorem r2435S2624N32 : Budget r2435Packed 2435 r2435Den 2624 32 280 := @join r2435Packed 2435 r2435Den 2624 16 16 76 204 r2435G164 r2435G165
private theorem r2435S2656N32 : Budget r2435Packed 2435 r2435Den 2656 32 388 := @join r2435Packed 2435 r2435Den 2656 16 16 215 173 r2435G166 r2435G167
private theorem r2435S2688N20 : Budget r2435Packed 2435 r2435Den 2688 20 4 := @join r2435Packed 2435 r2435Den 2688 16 4 4 0 r2435G168 r2435G169
private theorem r2435S2304N64 : Budget r2435Packed 2435 r2435Den 2304 64 4 := @join r2435Packed 2435 r2435Den 2304 32 32 2 2 r2435S2304N32 r2435S2336N32
private theorem r2435S2368N64 : Budget r2435Packed 2435 r2435Den 2368 64 104 := @join r2435Packed 2435 r2435Den 2368 32 32 31 73 r2435S2368N32 r2435S2400N32
private theorem r2435S2432N64 : Budget r2435Packed 2435 r2435Den 2432 64 76 := @join r2435Packed 2435 r2435Den 2432 32 32 43 33 r2435S2432N32 r2435S2464N32
private theorem r2435S2496N64 : Budget r2435Packed 2435 r2435Den 2496 64 110 := @join r2435Packed 2435 r2435Den 2496 32 32 36 74 r2435S2496N32 r2435S2528N32
private theorem r2435S2560N64 : Budget r2435Packed 2435 r2435Den 2560 64 262 := @join r2435Packed 2435 r2435Den 2560 32 32 110 152 r2435S2560N32 r2435S2592N32
private theorem r2435S2624N64 : Budget r2435Packed 2435 r2435Den 2624 64 668 := @join r2435Packed 2435 r2435Den 2624 32 32 280 388 r2435S2624N32 r2435S2656N32
private theorem r2435S2304N128 : Budget r2435Packed 2435 r2435Den 2304 128 108 := @join r2435Packed 2435 r2435Den 2304 64 64 4 104 r2435S2304N64 r2435S2368N64
private theorem r2435S2432N128 : Budget r2435Packed 2435 r2435Den 2432 128 186 := @join r2435Packed 2435 r2435Den 2432 64 64 76 110 r2435S2432N64 r2435S2496N64
private theorem r2435S2560N128 : Budget r2435Packed 2435 r2435Den 2560 128 930 := @join r2435Packed 2435 r2435Den 2560 64 64 262 668 r2435S2560N64 r2435S2624N64
private theorem r2435S2304N256 : Budget r2435Packed 2435 r2435Den 2304 256 294 := @join r2435Packed 2435 r2435Den 2304 128 128 108 186 r2435S2304N128 r2435S2432N128
private theorem r2435S2560N148 : Budget r2435Packed 2435 r2435Den 2560 148 934 := @join r2435Packed 2435 r2435Den 2560 128 20 930 4 r2435S2560N128 r2435S2688N20
private theorem r2435S2304N404 : Budget r2435Packed 2435 r2435Den 2304 404 1228 := @join r2435Packed 2435 r2435Den 2304 256 148 294 934 r2435S2304N256 r2435S2560N148
theorem r2435Part3 : Budget r2435Packed 2435 r2435Den 2304 404 1228 := r2435S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
