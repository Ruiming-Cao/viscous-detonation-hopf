import Round2uBatch2662Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2662G144 : Budget r2662Packed 2662 r2662Den 2304 16 1 := by decide +kernel
private theorem r2662G145 : Budget r2662Packed 2662 r2662Den 2320 16 1 := by decide +kernel
private theorem r2662G146 : Budget r2662Packed 2662 r2662Den 2336 16 1 := by decide +kernel
private theorem r2662G147 : Budget r2662Packed 2662 r2662Den 2352 16 1 := by decide +kernel
private theorem r2662G148 : Budget r2662Packed 2662 r2662Den 2368 16 2 := by decide +kernel
private theorem r2662G149 : Budget r2662Packed 2662 r2662Den 2384 16 70 := by decide +kernel
private theorem r2662G150 : Budget r2662Packed 2662 r2662Den 2400 16 76 := by decide +kernel
private theorem r2662G151 : Budget r2662Packed 2662 r2662Den 2416 16 74 := by decide +kernel
private theorem r2662G152 : Budget r2662Packed 2662 r2662Den 2432 16 38 := by decide +kernel
private theorem r2662G153 : Budget r2662Packed 2662 r2662Den 2448 16 61 := by decide +kernel
private theorem r2662G154 : Budget r2662Packed 2662 r2662Den 2464 16 23 := by decide +kernel
private theorem r2662G155 : Budget r2662Packed 2662 r2662Den 2480 16 61 := by decide +kernel
private theorem r2662G156 : Budget r2662Packed 2662 r2662Den 2496 16 85 := by decide +kernel
private theorem r2662G157 : Budget r2662Packed 2662 r2662Den 2512 16 47 := by decide +kernel
private theorem r2662G158 : Budget r2662Packed 2662 r2662Den 2528 16 57 := by decide +kernel
private theorem r2662G159 : Budget r2662Packed 2662 r2662Den 2544 16 77 := by decide +kernel
private theorem r2662G160 : Budget r2662Packed 2662 r2662Den 2560 16 105 := by decide +kernel
private theorem r2662G161 : Budget r2662Packed 2662 r2662Den 2576 16 143 := by decide +kernel
private theorem r2662G162 : Budget r2662Packed 2662 r2662Den 2592 16 104 := by decide +kernel
private theorem r2662G163 : Budget r2662Packed 2662 r2662Den 2608 16 198 := by decide +kernel
private theorem r2662G164 : Budget r2662Packed 2662 r2662Den 2624 16 235 := by decide +kernel
private theorem r2662G165 : Budget r2662Packed 2662 r2662Den 2640 16 354 := by decide +kernel
private theorem r2662G166 : Budget r2662Packed 2662 r2662Den 2656 16 367 := by decide +kernel
private theorem r2662G167 : Budget r2662Packed 2662 r2662Den 2672 16 369 := by decide +kernel
private theorem r2662G168 : Budget r2662Packed 2662 r2662Den 2688 16 10 := by decide +kernel
private theorem r2662G169 : Budget r2662Packed 2662 r2662Den 2704 4 0 := by decide +kernel
private theorem r2662S2304N32 : Budget r2662Packed 2662 r2662Den 2304 32 2 := @join r2662Packed 2662 r2662Den 2304 16 16 1 1 r2662G144 r2662G145
private theorem r2662S2336N32 : Budget r2662Packed 2662 r2662Den 2336 32 2 := @join r2662Packed 2662 r2662Den 2336 16 16 1 1 r2662G146 r2662G147
private theorem r2662S2368N32 : Budget r2662Packed 2662 r2662Den 2368 32 72 := @join r2662Packed 2662 r2662Den 2368 16 16 2 70 r2662G148 r2662G149
private theorem r2662S2400N32 : Budget r2662Packed 2662 r2662Den 2400 32 150 := @join r2662Packed 2662 r2662Den 2400 16 16 76 74 r2662G150 r2662G151
private theorem r2662S2432N32 : Budget r2662Packed 2662 r2662Den 2432 32 99 := @join r2662Packed 2662 r2662Den 2432 16 16 38 61 r2662G152 r2662G153
private theorem r2662S2464N32 : Budget r2662Packed 2662 r2662Den 2464 32 84 := @join r2662Packed 2662 r2662Den 2464 16 16 23 61 r2662G154 r2662G155
private theorem r2662S2496N32 : Budget r2662Packed 2662 r2662Den 2496 32 132 := @join r2662Packed 2662 r2662Den 2496 16 16 85 47 r2662G156 r2662G157
private theorem r2662S2528N32 : Budget r2662Packed 2662 r2662Den 2528 32 134 := @join r2662Packed 2662 r2662Den 2528 16 16 57 77 r2662G158 r2662G159
private theorem r2662S2560N32 : Budget r2662Packed 2662 r2662Den 2560 32 248 := @join r2662Packed 2662 r2662Den 2560 16 16 105 143 r2662G160 r2662G161
private theorem r2662S2592N32 : Budget r2662Packed 2662 r2662Den 2592 32 302 := @join r2662Packed 2662 r2662Den 2592 16 16 104 198 r2662G162 r2662G163
private theorem r2662S2624N32 : Budget r2662Packed 2662 r2662Den 2624 32 589 := @join r2662Packed 2662 r2662Den 2624 16 16 235 354 r2662G164 r2662G165
private theorem r2662S2656N32 : Budget r2662Packed 2662 r2662Den 2656 32 736 := @join r2662Packed 2662 r2662Den 2656 16 16 367 369 r2662G166 r2662G167
private theorem r2662S2688N20 : Budget r2662Packed 2662 r2662Den 2688 20 10 := @join r2662Packed 2662 r2662Den 2688 16 4 10 0 r2662G168 r2662G169
private theorem r2662S2304N64 : Budget r2662Packed 2662 r2662Den 2304 64 4 := @join r2662Packed 2662 r2662Den 2304 32 32 2 2 r2662S2304N32 r2662S2336N32
private theorem r2662S2368N64 : Budget r2662Packed 2662 r2662Den 2368 64 222 := @join r2662Packed 2662 r2662Den 2368 32 32 72 150 r2662S2368N32 r2662S2400N32
private theorem r2662S2432N64 : Budget r2662Packed 2662 r2662Den 2432 64 183 := @join r2662Packed 2662 r2662Den 2432 32 32 99 84 r2662S2432N32 r2662S2464N32
private theorem r2662S2496N64 : Budget r2662Packed 2662 r2662Den 2496 64 266 := @join r2662Packed 2662 r2662Den 2496 32 32 132 134 r2662S2496N32 r2662S2528N32
private theorem r2662S2560N64 : Budget r2662Packed 2662 r2662Den 2560 64 550 := @join r2662Packed 2662 r2662Den 2560 32 32 248 302 r2662S2560N32 r2662S2592N32
private theorem r2662S2624N64 : Budget r2662Packed 2662 r2662Den 2624 64 1325 := @join r2662Packed 2662 r2662Den 2624 32 32 589 736 r2662S2624N32 r2662S2656N32
private theorem r2662S2304N128 : Budget r2662Packed 2662 r2662Den 2304 128 226 := @join r2662Packed 2662 r2662Den 2304 64 64 4 222 r2662S2304N64 r2662S2368N64
private theorem r2662S2432N128 : Budget r2662Packed 2662 r2662Den 2432 128 449 := @join r2662Packed 2662 r2662Den 2432 64 64 183 266 r2662S2432N64 r2662S2496N64
private theorem r2662S2560N128 : Budget r2662Packed 2662 r2662Den 2560 128 1875 := @join r2662Packed 2662 r2662Den 2560 64 64 550 1325 r2662S2560N64 r2662S2624N64
private theorem r2662S2304N256 : Budget r2662Packed 2662 r2662Den 2304 256 675 := @join r2662Packed 2662 r2662Den 2304 128 128 226 449 r2662S2304N128 r2662S2432N128
private theorem r2662S2560N148 : Budget r2662Packed 2662 r2662Den 2560 148 1885 := @join r2662Packed 2662 r2662Den 2560 128 20 1875 10 r2662S2560N128 r2662S2688N20
private theorem r2662S2304N404 : Budget r2662Packed 2662 r2662Den 2304 404 2560 := @join r2662Packed 2662 r2662Den 2304 256 148 675 1885 r2662S2304N256 r2662S2560N148
theorem r2662Part3 : Budget r2662Packed 2662 r2662Den 2304 404 2560 := r2662S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
