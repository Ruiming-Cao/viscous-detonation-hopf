import Round2uBatch2374Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2374G144 : Budget r2374Packed 2374 r2374Den 2304 16 1 := by decide +kernel
private theorem r2374G145 : Budget r2374Packed 2374 r2374Den 2320 16 1 := by decide +kernel
private theorem r2374G146 : Budget r2374Packed 2374 r2374Den 2336 16 4 := by decide +kernel
private theorem r2374G147 : Budget r2374Packed 2374 r2374Den 2352 16 13 := by decide +kernel
private theorem r2374G148 : Budget r2374Packed 2374 r2374Den 2368 16 72 := by decide +kernel
private theorem r2374G149 : Budget r2374Packed 2374 r2374Den 2384 16 31 := by decide +kernel
private theorem r2374G150 : Budget r2374Packed 2374 r2374Den 2400 16 22 := by decide +kernel
private theorem r2374G151 : Budget r2374Packed 2374 r2374Den 2416 16 13 := by decide +kernel
private theorem r2374G152 : Budget r2374Packed 2374 r2374Den 2432 16 10 := by decide +kernel
private theorem r2374G153 : Budget r2374Packed 2374 r2374Den 2448 16 18 := by decide +kernel
private theorem r2374G154 : Budget r2374Packed 2374 r2374Den 2464 16 7 := by decide +kernel
private theorem r2374G155 : Budget r2374Packed 2374 r2374Den 2480 16 10 := by decide +kernel
private theorem r2374G156 : Budget r2374Packed 2374 r2374Den 2496 16 9 := by decide +kernel
private theorem r2374G157 : Budget r2374Packed 2374 r2374Den 2512 16 19 := by decide +kernel
private theorem r2374G158 : Budget r2374Packed 2374 r2374Den 2528 16 25 := by decide +kernel
private theorem r2374G159 : Budget r2374Packed 2374 r2374Den 2544 16 28 := by decide +kernel
private theorem r2374G160 : Budget r2374Packed 2374 r2374Den 2560 16 63 := by decide +kernel
private theorem r2374G161 : Budget r2374Packed 2374 r2374Den 2576 16 21 := by decide +kernel
private theorem r2374G162 : Budget r2374Packed 2374 r2374Den 2592 16 68 := by decide +kernel
private theorem r2374G163 : Budget r2374Packed 2374 r2374Den 2608 16 151 := by decide +kernel
private theorem r2374G164 : Budget r2374Packed 2374 r2374Den 2624 16 105 := by decide +kernel
private theorem r2374G165 : Budget r2374Packed 2374 r2374Den 2640 16 101 := by decide +kernel
private theorem r2374G166 : Budget r2374Packed 2374 r2374Den 2656 16 201 := by decide +kernel
private theorem r2374G167 : Budget r2374Packed 2374 r2374Den 2672 16 86 := by decide +kernel
private theorem r2374G168 : Budget r2374Packed 2374 r2374Den 2688 16 3 := by decide +kernel
private theorem r2374G169 : Budget r2374Packed 2374 r2374Den 2704 4 0 := by decide +kernel
private theorem r2374S2304N32 : Budget r2374Packed 2374 r2374Den 2304 32 2 := @join r2374Packed 2374 r2374Den 2304 16 16 1 1 r2374G144 r2374G145
private theorem r2374S2336N32 : Budget r2374Packed 2374 r2374Den 2336 32 17 := @join r2374Packed 2374 r2374Den 2336 16 16 4 13 r2374G146 r2374G147
private theorem r2374S2368N32 : Budget r2374Packed 2374 r2374Den 2368 32 103 := @join r2374Packed 2374 r2374Den 2368 16 16 72 31 r2374G148 r2374G149
private theorem r2374S2400N32 : Budget r2374Packed 2374 r2374Den 2400 32 35 := @join r2374Packed 2374 r2374Den 2400 16 16 22 13 r2374G150 r2374G151
private theorem r2374S2432N32 : Budget r2374Packed 2374 r2374Den 2432 32 28 := @join r2374Packed 2374 r2374Den 2432 16 16 10 18 r2374G152 r2374G153
private theorem r2374S2464N32 : Budget r2374Packed 2374 r2374Den 2464 32 17 := @join r2374Packed 2374 r2374Den 2464 16 16 7 10 r2374G154 r2374G155
private theorem r2374S2496N32 : Budget r2374Packed 2374 r2374Den 2496 32 28 := @join r2374Packed 2374 r2374Den 2496 16 16 9 19 r2374G156 r2374G157
private theorem r2374S2528N32 : Budget r2374Packed 2374 r2374Den 2528 32 53 := @join r2374Packed 2374 r2374Den 2528 16 16 25 28 r2374G158 r2374G159
private theorem r2374S2560N32 : Budget r2374Packed 2374 r2374Den 2560 32 84 := @join r2374Packed 2374 r2374Den 2560 16 16 63 21 r2374G160 r2374G161
private theorem r2374S2592N32 : Budget r2374Packed 2374 r2374Den 2592 32 219 := @join r2374Packed 2374 r2374Den 2592 16 16 68 151 r2374G162 r2374G163
private theorem r2374S2624N32 : Budget r2374Packed 2374 r2374Den 2624 32 206 := @join r2374Packed 2374 r2374Den 2624 16 16 105 101 r2374G164 r2374G165
private theorem r2374S2656N32 : Budget r2374Packed 2374 r2374Den 2656 32 287 := @join r2374Packed 2374 r2374Den 2656 16 16 201 86 r2374G166 r2374G167
private theorem r2374S2688N20 : Budget r2374Packed 2374 r2374Den 2688 20 3 := @join r2374Packed 2374 r2374Den 2688 16 4 3 0 r2374G168 r2374G169
private theorem r2374S2304N64 : Budget r2374Packed 2374 r2374Den 2304 64 19 := @join r2374Packed 2374 r2374Den 2304 32 32 2 17 r2374S2304N32 r2374S2336N32
private theorem r2374S2368N64 : Budget r2374Packed 2374 r2374Den 2368 64 138 := @join r2374Packed 2374 r2374Den 2368 32 32 103 35 r2374S2368N32 r2374S2400N32
private theorem r2374S2432N64 : Budget r2374Packed 2374 r2374Den 2432 64 45 := @join r2374Packed 2374 r2374Den 2432 32 32 28 17 r2374S2432N32 r2374S2464N32
private theorem r2374S2496N64 : Budget r2374Packed 2374 r2374Den 2496 64 81 := @join r2374Packed 2374 r2374Den 2496 32 32 28 53 r2374S2496N32 r2374S2528N32
private theorem r2374S2560N64 : Budget r2374Packed 2374 r2374Den 2560 64 303 := @join r2374Packed 2374 r2374Den 2560 32 32 84 219 r2374S2560N32 r2374S2592N32
private theorem r2374S2624N64 : Budget r2374Packed 2374 r2374Den 2624 64 493 := @join r2374Packed 2374 r2374Den 2624 32 32 206 287 r2374S2624N32 r2374S2656N32
private theorem r2374S2304N128 : Budget r2374Packed 2374 r2374Den 2304 128 157 := @join r2374Packed 2374 r2374Den 2304 64 64 19 138 r2374S2304N64 r2374S2368N64
private theorem r2374S2432N128 : Budget r2374Packed 2374 r2374Den 2432 128 126 := @join r2374Packed 2374 r2374Den 2432 64 64 45 81 r2374S2432N64 r2374S2496N64
private theorem r2374S2560N128 : Budget r2374Packed 2374 r2374Den 2560 128 796 := @join r2374Packed 2374 r2374Den 2560 64 64 303 493 r2374S2560N64 r2374S2624N64
private theorem r2374S2304N256 : Budget r2374Packed 2374 r2374Den 2304 256 283 := @join r2374Packed 2374 r2374Den 2304 128 128 157 126 r2374S2304N128 r2374S2432N128
private theorem r2374S2560N148 : Budget r2374Packed 2374 r2374Den 2560 148 799 := @join r2374Packed 2374 r2374Den 2560 128 20 796 3 r2374S2560N128 r2374S2688N20
private theorem r2374S2304N404 : Budget r2374Packed 2374 r2374Den 2304 404 1082 := @join r2374Packed 2374 r2374Den 2304 256 148 283 799 r2374S2304N256 r2374S2560N148
theorem r2374Part3 : Budget r2374Packed 2374 r2374Den 2304 404 1082 := r2374S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
