import Round2uBatch1374Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1374G144 : Budget r1374Packed 1374 r1374Den 2304 16 1 := by decide +kernel
private theorem r1374G145 : Budget r1374Packed 1374 r1374Den 2320 16 1 := by decide +kernel
private theorem r1374G146 : Budget r1374Packed 1374 r1374Den 2336 16 1 := by decide +kernel
private theorem r1374G147 : Budget r1374Packed 1374 r1374Den 2352 16 1 := by decide +kernel
private theorem r1374G148 : Budget r1374Packed 1374 r1374Den 2368 16 1 := by decide +kernel
private theorem r1374G149 : Budget r1374Packed 1374 r1374Den 2384 16 1 := by decide +kernel
private theorem r1374G150 : Budget r1374Packed 1374 r1374Den 2400 16 1 := by decide +kernel
private theorem r1374G151 : Budget r1374Packed 1374 r1374Den 2416 16 1 := by decide +kernel
private theorem r1374G152 : Budget r1374Packed 1374 r1374Den 2432 16 1 := by decide +kernel
private theorem r1374G153 : Budget r1374Packed 1374 r1374Den 2448 16 1 := by decide +kernel
private theorem r1374G154 : Budget r1374Packed 1374 r1374Den 2464 16 1 := by decide +kernel
private theorem r1374G155 : Budget r1374Packed 1374 r1374Den 2480 16 1 := by decide +kernel
private theorem r1374G156 : Budget r1374Packed 1374 r1374Den 2496 16 1 := by decide +kernel
private theorem r1374G157 : Budget r1374Packed 1374 r1374Den 2512 16 1 := by decide +kernel
private theorem r1374G158 : Budget r1374Packed 1374 r1374Den 2528 16 1 := by decide +kernel
private theorem r1374G159 : Budget r1374Packed 1374 r1374Den 2544 16 1 := by decide +kernel
private theorem r1374G160 : Budget r1374Packed 1374 r1374Den 2560 16 1 := by decide +kernel
private theorem r1374G161 : Budget r1374Packed 1374 r1374Den 2576 16 1 := by decide +kernel
private theorem r1374G162 : Budget r1374Packed 1374 r1374Den 2592 16 1 := by decide +kernel
private theorem r1374G163 : Budget r1374Packed 1374 r1374Den 2608 16 1 := by decide +kernel
private theorem r1374G164 : Budget r1374Packed 1374 r1374Den 2624 16 1 := by decide +kernel
private theorem r1374G165 : Budget r1374Packed 1374 r1374Den 2640 16 1 := by decide +kernel
private theorem r1374G166 : Budget r1374Packed 1374 r1374Den 2656 16 1 := by decide +kernel
private theorem r1374G167 : Budget r1374Packed 1374 r1374Den 2672 16 1 := by decide +kernel
private theorem r1374G168 : Budget r1374Packed 1374 r1374Den 2688 16 1 := by decide +kernel
private theorem r1374G169 : Budget r1374Packed 1374 r1374Den 2704 4 0 := by decide +kernel
private theorem r1374S2304N32 : Budget r1374Packed 1374 r1374Den 2304 32 2 := @join r1374Packed 1374 r1374Den 2304 16 16 1 1 r1374G144 r1374G145
private theorem r1374S2336N32 : Budget r1374Packed 1374 r1374Den 2336 32 2 := @join r1374Packed 1374 r1374Den 2336 16 16 1 1 r1374G146 r1374G147
private theorem r1374S2368N32 : Budget r1374Packed 1374 r1374Den 2368 32 2 := @join r1374Packed 1374 r1374Den 2368 16 16 1 1 r1374G148 r1374G149
private theorem r1374S2400N32 : Budget r1374Packed 1374 r1374Den 2400 32 2 := @join r1374Packed 1374 r1374Den 2400 16 16 1 1 r1374G150 r1374G151
private theorem r1374S2432N32 : Budget r1374Packed 1374 r1374Den 2432 32 2 := @join r1374Packed 1374 r1374Den 2432 16 16 1 1 r1374G152 r1374G153
private theorem r1374S2464N32 : Budget r1374Packed 1374 r1374Den 2464 32 2 := @join r1374Packed 1374 r1374Den 2464 16 16 1 1 r1374G154 r1374G155
private theorem r1374S2496N32 : Budget r1374Packed 1374 r1374Den 2496 32 2 := @join r1374Packed 1374 r1374Den 2496 16 16 1 1 r1374G156 r1374G157
private theorem r1374S2528N32 : Budget r1374Packed 1374 r1374Den 2528 32 2 := @join r1374Packed 1374 r1374Den 2528 16 16 1 1 r1374G158 r1374G159
private theorem r1374S2560N32 : Budget r1374Packed 1374 r1374Den 2560 32 2 := @join r1374Packed 1374 r1374Den 2560 16 16 1 1 r1374G160 r1374G161
private theorem r1374S2592N32 : Budget r1374Packed 1374 r1374Den 2592 32 2 := @join r1374Packed 1374 r1374Den 2592 16 16 1 1 r1374G162 r1374G163
private theorem r1374S2624N32 : Budget r1374Packed 1374 r1374Den 2624 32 2 := @join r1374Packed 1374 r1374Den 2624 16 16 1 1 r1374G164 r1374G165
private theorem r1374S2656N32 : Budget r1374Packed 1374 r1374Den 2656 32 2 := @join r1374Packed 1374 r1374Den 2656 16 16 1 1 r1374G166 r1374G167
private theorem r1374S2688N20 : Budget r1374Packed 1374 r1374Den 2688 20 1 := @join r1374Packed 1374 r1374Den 2688 16 4 1 0 r1374G168 r1374G169
private theorem r1374S2304N64 : Budget r1374Packed 1374 r1374Den 2304 64 4 := @join r1374Packed 1374 r1374Den 2304 32 32 2 2 r1374S2304N32 r1374S2336N32
private theorem r1374S2368N64 : Budget r1374Packed 1374 r1374Den 2368 64 4 := @join r1374Packed 1374 r1374Den 2368 32 32 2 2 r1374S2368N32 r1374S2400N32
private theorem r1374S2432N64 : Budget r1374Packed 1374 r1374Den 2432 64 4 := @join r1374Packed 1374 r1374Den 2432 32 32 2 2 r1374S2432N32 r1374S2464N32
private theorem r1374S2496N64 : Budget r1374Packed 1374 r1374Den 2496 64 4 := @join r1374Packed 1374 r1374Den 2496 32 32 2 2 r1374S2496N32 r1374S2528N32
private theorem r1374S2560N64 : Budget r1374Packed 1374 r1374Den 2560 64 4 := @join r1374Packed 1374 r1374Den 2560 32 32 2 2 r1374S2560N32 r1374S2592N32
private theorem r1374S2624N64 : Budget r1374Packed 1374 r1374Den 2624 64 4 := @join r1374Packed 1374 r1374Den 2624 32 32 2 2 r1374S2624N32 r1374S2656N32
private theorem r1374S2304N128 : Budget r1374Packed 1374 r1374Den 2304 128 8 := @join r1374Packed 1374 r1374Den 2304 64 64 4 4 r1374S2304N64 r1374S2368N64
private theorem r1374S2432N128 : Budget r1374Packed 1374 r1374Den 2432 128 8 := @join r1374Packed 1374 r1374Den 2432 64 64 4 4 r1374S2432N64 r1374S2496N64
private theorem r1374S2560N128 : Budget r1374Packed 1374 r1374Den 2560 128 8 := @join r1374Packed 1374 r1374Den 2560 64 64 4 4 r1374S2560N64 r1374S2624N64
private theorem r1374S2304N256 : Budget r1374Packed 1374 r1374Den 2304 256 16 := @join r1374Packed 1374 r1374Den 2304 128 128 8 8 r1374S2304N128 r1374S2432N128
private theorem r1374S2560N148 : Budget r1374Packed 1374 r1374Den 2560 148 9 := @join r1374Packed 1374 r1374Den 2560 128 20 8 1 r1374S2560N128 r1374S2688N20
private theorem r1374S2304N404 : Budget r1374Packed 1374 r1374Den 2304 404 25 := @join r1374Packed 1374 r1374Den 2304 256 148 16 9 r1374S2304N256 r1374S2560N148
theorem r1374Part3 : Budget r1374Packed 1374 r1374Den 2304 404 25 := r1374S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
