import Round2uBatch2359Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2359G144 : Budget r2359Packed 2359 r2359Den 2304 16 2 := by decide +kernel
private theorem r2359G145 : Budget r2359Packed 2359 r2359Den 2320 16 6 := by decide +kernel
private theorem r2359G146 : Budget r2359Packed 2359 r2359Den 2336 16 16 := by decide +kernel
private theorem r2359G147 : Budget r2359Packed 2359 r2359Den 2352 16 61 := by decide +kernel
private theorem r2359G148 : Budget r2359Packed 2359 r2359Den 2368 16 10 := by decide +kernel
private theorem r2359G149 : Budget r2359Packed 2359 r2359Den 2384 16 9 := by decide +kernel
private theorem r2359G150 : Budget r2359Packed 2359 r2359Den 2400 16 10 := by decide +kernel
private theorem r2359G151 : Budget r2359Packed 2359 r2359Den 2416 16 3 := by decide +kernel
private theorem r2359G152 : Budget r2359Packed 2359 r2359Den 2432 16 4 := by decide +kernel
private theorem r2359G153 : Budget r2359Packed 2359 r2359Den 2448 16 3 := by decide +kernel
private theorem r2359G154 : Budget r2359Packed 2359 r2359Den 2464 16 4 := by decide +kernel
private theorem r2359G155 : Budget r2359Packed 2359 r2359Den 2480 16 3 := by decide +kernel
private theorem r2359G156 : Budget r2359Packed 2359 r2359Den 2496 16 4 := by decide +kernel
private theorem r2359G157 : Budget r2359Packed 2359 r2359Den 2512 16 5 := by decide +kernel
private theorem r2359G158 : Budget r2359Packed 2359 r2359Den 2528 16 4 := by decide +kernel
private theorem r2359G159 : Budget r2359Packed 2359 r2359Den 2544 16 12 := by decide +kernel
private theorem r2359G160 : Budget r2359Packed 2359 r2359Den 2560 16 9 := by decide +kernel
private theorem r2359G161 : Budget r2359Packed 2359 r2359Den 2576 16 14 := by decide +kernel
private theorem r2359G162 : Budget r2359Packed 2359 r2359Den 2592 16 12 := by decide +kernel
private theorem r2359G163 : Budget r2359Packed 2359 r2359Den 2608 16 7 := by decide +kernel
private theorem r2359G164 : Budget r2359Packed 2359 r2359Den 2624 16 12 := by decide +kernel
private theorem r2359G165 : Budget r2359Packed 2359 r2359Den 2640 16 24 := by decide +kernel
private theorem r2359G166 : Budget r2359Packed 2359 r2359Den 2656 16 36 := by decide +kernel
private theorem r2359G167 : Budget r2359Packed 2359 r2359Den 2672 16 22 := by decide +kernel
private theorem r2359G168 : Budget r2359Packed 2359 r2359Den 2688 16 1 := by decide +kernel
private theorem r2359G169 : Budget r2359Packed 2359 r2359Den 2704 4 0 := by decide +kernel
private theorem r2359S2304N32 : Budget r2359Packed 2359 r2359Den 2304 32 8 := @join r2359Packed 2359 r2359Den 2304 16 16 2 6 r2359G144 r2359G145
private theorem r2359S2336N32 : Budget r2359Packed 2359 r2359Den 2336 32 77 := @join r2359Packed 2359 r2359Den 2336 16 16 16 61 r2359G146 r2359G147
private theorem r2359S2368N32 : Budget r2359Packed 2359 r2359Den 2368 32 19 := @join r2359Packed 2359 r2359Den 2368 16 16 10 9 r2359G148 r2359G149
private theorem r2359S2400N32 : Budget r2359Packed 2359 r2359Den 2400 32 13 := @join r2359Packed 2359 r2359Den 2400 16 16 10 3 r2359G150 r2359G151
private theorem r2359S2432N32 : Budget r2359Packed 2359 r2359Den 2432 32 7 := @join r2359Packed 2359 r2359Den 2432 16 16 4 3 r2359G152 r2359G153
private theorem r2359S2464N32 : Budget r2359Packed 2359 r2359Den 2464 32 7 := @join r2359Packed 2359 r2359Den 2464 16 16 4 3 r2359G154 r2359G155
private theorem r2359S2496N32 : Budget r2359Packed 2359 r2359Den 2496 32 9 := @join r2359Packed 2359 r2359Den 2496 16 16 4 5 r2359G156 r2359G157
private theorem r2359S2528N32 : Budget r2359Packed 2359 r2359Den 2528 32 16 := @join r2359Packed 2359 r2359Den 2528 16 16 4 12 r2359G158 r2359G159
private theorem r2359S2560N32 : Budget r2359Packed 2359 r2359Den 2560 32 23 := @join r2359Packed 2359 r2359Den 2560 16 16 9 14 r2359G160 r2359G161
private theorem r2359S2592N32 : Budget r2359Packed 2359 r2359Den 2592 32 19 := @join r2359Packed 2359 r2359Den 2592 16 16 12 7 r2359G162 r2359G163
private theorem r2359S2624N32 : Budget r2359Packed 2359 r2359Den 2624 32 36 := @join r2359Packed 2359 r2359Den 2624 16 16 12 24 r2359G164 r2359G165
private theorem r2359S2656N32 : Budget r2359Packed 2359 r2359Den 2656 32 58 := @join r2359Packed 2359 r2359Den 2656 16 16 36 22 r2359G166 r2359G167
private theorem r2359S2688N20 : Budget r2359Packed 2359 r2359Den 2688 20 1 := @join r2359Packed 2359 r2359Den 2688 16 4 1 0 r2359G168 r2359G169
private theorem r2359S2304N64 : Budget r2359Packed 2359 r2359Den 2304 64 85 := @join r2359Packed 2359 r2359Den 2304 32 32 8 77 r2359S2304N32 r2359S2336N32
private theorem r2359S2368N64 : Budget r2359Packed 2359 r2359Den 2368 64 32 := @join r2359Packed 2359 r2359Den 2368 32 32 19 13 r2359S2368N32 r2359S2400N32
private theorem r2359S2432N64 : Budget r2359Packed 2359 r2359Den 2432 64 14 := @join r2359Packed 2359 r2359Den 2432 32 32 7 7 r2359S2432N32 r2359S2464N32
private theorem r2359S2496N64 : Budget r2359Packed 2359 r2359Den 2496 64 25 := @join r2359Packed 2359 r2359Den 2496 32 32 9 16 r2359S2496N32 r2359S2528N32
private theorem r2359S2560N64 : Budget r2359Packed 2359 r2359Den 2560 64 42 := @join r2359Packed 2359 r2359Den 2560 32 32 23 19 r2359S2560N32 r2359S2592N32
private theorem r2359S2624N64 : Budget r2359Packed 2359 r2359Den 2624 64 94 := @join r2359Packed 2359 r2359Den 2624 32 32 36 58 r2359S2624N32 r2359S2656N32
private theorem r2359S2304N128 : Budget r2359Packed 2359 r2359Den 2304 128 117 := @join r2359Packed 2359 r2359Den 2304 64 64 85 32 r2359S2304N64 r2359S2368N64
private theorem r2359S2432N128 : Budget r2359Packed 2359 r2359Den 2432 128 39 := @join r2359Packed 2359 r2359Den 2432 64 64 14 25 r2359S2432N64 r2359S2496N64
private theorem r2359S2560N128 : Budget r2359Packed 2359 r2359Den 2560 128 136 := @join r2359Packed 2359 r2359Den 2560 64 64 42 94 r2359S2560N64 r2359S2624N64
private theorem r2359S2304N256 : Budget r2359Packed 2359 r2359Den 2304 256 156 := @join r2359Packed 2359 r2359Den 2304 128 128 117 39 r2359S2304N128 r2359S2432N128
private theorem r2359S2560N148 : Budget r2359Packed 2359 r2359Den 2560 148 137 := @join r2359Packed 2359 r2359Den 2560 128 20 136 1 r2359S2560N128 r2359S2688N20
private theorem r2359S2304N404 : Budget r2359Packed 2359 r2359Den 2304 404 293 := @join r2359Packed 2359 r2359Den 2304 256 148 156 137 r2359S2304N256 r2359S2560N148
theorem r2359Part3 : Budget r2359Packed 2359 r2359Den 2304 404 293 := r2359S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
