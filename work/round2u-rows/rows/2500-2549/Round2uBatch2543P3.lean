import Round2uBatch2543Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2543G144 : Budget r2543Packed 2543 r2543Den 2304 16 1 := by decide +kernel
private theorem r2543G145 : Budget r2543Packed 2543 r2543Den 2320 16 1 := by decide +kernel
private theorem r2543G146 : Budget r2543Packed 2543 r2543Den 2336 16 1 := by decide +kernel
private theorem r2543G147 : Budget r2543Packed 2543 r2543Den 2352 16 1 := by decide +kernel
private theorem r2543G148 : Budget r2543Packed 2543 r2543Den 2368 16 1 := by decide +kernel
private theorem r2543G149 : Budget r2543Packed 2543 r2543Den 2384 16 28 := by decide +kernel
private theorem r2543G150 : Budget r2543Packed 2543 r2543Den 2400 16 16 := by decide +kernel
private theorem r2543G151 : Budget r2543Packed 2543 r2543Den 2416 16 13 := by decide +kernel
private theorem r2543G152 : Budget r2543Packed 2543 r2543Den 2432 16 12 := by decide +kernel
private theorem r2543G153 : Budget r2543Packed 2543 r2543Den 2448 16 12 := by decide +kernel
private theorem r2543G154 : Budget r2543Packed 2543 r2543Den 2464 16 9 := by decide +kernel
private theorem r2543G155 : Budget r2543Packed 2543 r2543Den 2480 16 13 := by decide +kernel
private theorem r2543G156 : Budget r2543Packed 2543 r2543Den 2496 16 28 := by decide +kernel
private theorem r2543G157 : Budget r2543Packed 2543 r2543Den 2512 16 74 := by decide +kernel
private theorem r2543G158 : Budget r2543Packed 2543 r2543Den 2528 16 216 := by decide +kernel
private theorem r2543G159 : Budget r2543Packed 2543 r2543Den 2544 16 24 := by decide +kernel
private theorem r2543G160 : Budget r2543Packed 2543 r2543Den 2560 16 34 := by decide +kernel
private theorem r2543G161 : Budget r2543Packed 2543 r2543Den 2576 16 36 := by decide +kernel
private theorem r2543G162 : Budget r2543Packed 2543 r2543Den 2592 16 33 := by decide +kernel
private theorem r2543G163 : Budget r2543Packed 2543 r2543Den 2608 16 43 := by decide +kernel
private theorem r2543G164 : Budget r2543Packed 2543 r2543Den 2624 16 59 := by decide +kernel
private theorem r2543G165 : Budget r2543Packed 2543 r2543Den 2640 16 55 := by decide +kernel
private theorem r2543G166 : Budget r2543Packed 2543 r2543Den 2656 16 94 := by decide +kernel
private theorem r2543G167 : Budget r2543Packed 2543 r2543Den 2672 16 51 := by decide +kernel
private theorem r2543G168 : Budget r2543Packed 2543 r2543Den 2688 16 3 := by decide +kernel
private theorem r2543G169 : Budget r2543Packed 2543 r2543Den 2704 4 0 := by decide +kernel
private theorem r2543S2304N32 : Budget r2543Packed 2543 r2543Den 2304 32 2 := @join r2543Packed 2543 r2543Den 2304 16 16 1 1 r2543G144 r2543G145
private theorem r2543S2336N32 : Budget r2543Packed 2543 r2543Den 2336 32 2 := @join r2543Packed 2543 r2543Den 2336 16 16 1 1 r2543G146 r2543G147
private theorem r2543S2368N32 : Budget r2543Packed 2543 r2543Den 2368 32 29 := @join r2543Packed 2543 r2543Den 2368 16 16 1 28 r2543G148 r2543G149
private theorem r2543S2400N32 : Budget r2543Packed 2543 r2543Den 2400 32 29 := @join r2543Packed 2543 r2543Den 2400 16 16 16 13 r2543G150 r2543G151
private theorem r2543S2432N32 : Budget r2543Packed 2543 r2543Den 2432 32 24 := @join r2543Packed 2543 r2543Den 2432 16 16 12 12 r2543G152 r2543G153
private theorem r2543S2464N32 : Budget r2543Packed 2543 r2543Den 2464 32 22 := @join r2543Packed 2543 r2543Den 2464 16 16 9 13 r2543G154 r2543G155
private theorem r2543S2496N32 : Budget r2543Packed 2543 r2543Den 2496 32 102 := @join r2543Packed 2543 r2543Den 2496 16 16 28 74 r2543G156 r2543G157
private theorem r2543S2528N32 : Budget r2543Packed 2543 r2543Den 2528 32 240 := @join r2543Packed 2543 r2543Den 2528 16 16 216 24 r2543G158 r2543G159
private theorem r2543S2560N32 : Budget r2543Packed 2543 r2543Den 2560 32 70 := @join r2543Packed 2543 r2543Den 2560 16 16 34 36 r2543G160 r2543G161
private theorem r2543S2592N32 : Budget r2543Packed 2543 r2543Den 2592 32 76 := @join r2543Packed 2543 r2543Den 2592 16 16 33 43 r2543G162 r2543G163
private theorem r2543S2624N32 : Budget r2543Packed 2543 r2543Den 2624 32 114 := @join r2543Packed 2543 r2543Den 2624 16 16 59 55 r2543G164 r2543G165
private theorem r2543S2656N32 : Budget r2543Packed 2543 r2543Den 2656 32 145 := @join r2543Packed 2543 r2543Den 2656 16 16 94 51 r2543G166 r2543G167
private theorem r2543S2688N20 : Budget r2543Packed 2543 r2543Den 2688 20 3 := @join r2543Packed 2543 r2543Den 2688 16 4 3 0 r2543G168 r2543G169
private theorem r2543S2304N64 : Budget r2543Packed 2543 r2543Den 2304 64 4 := @join r2543Packed 2543 r2543Den 2304 32 32 2 2 r2543S2304N32 r2543S2336N32
private theorem r2543S2368N64 : Budget r2543Packed 2543 r2543Den 2368 64 58 := @join r2543Packed 2543 r2543Den 2368 32 32 29 29 r2543S2368N32 r2543S2400N32
private theorem r2543S2432N64 : Budget r2543Packed 2543 r2543Den 2432 64 46 := @join r2543Packed 2543 r2543Den 2432 32 32 24 22 r2543S2432N32 r2543S2464N32
private theorem r2543S2496N64 : Budget r2543Packed 2543 r2543Den 2496 64 342 := @join r2543Packed 2543 r2543Den 2496 32 32 102 240 r2543S2496N32 r2543S2528N32
private theorem r2543S2560N64 : Budget r2543Packed 2543 r2543Den 2560 64 146 := @join r2543Packed 2543 r2543Den 2560 32 32 70 76 r2543S2560N32 r2543S2592N32
private theorem r2543S2624N64 : Budget r2543Packed 2543 r2543Den 2624 64 259 := @join r2543Packed 2543 r2543Den 2624 32 32 114 145 r2543S2624N32 r2543S2656N32
private theorem r2543S2304N128 : Budget r2543Packed 2543 r2543Den 2304 128 62 := @join r2543Packed 2543 r2543Den 2304 64 64 4 58 r2543S2304N64 r2543S2368N64
private theorem r2543S2432N128 : Budget r2543Packed 2543 r2543Den 2432 128 388 := @join r2543Packed 2543 r2543Den 2432 64 64 46 342 r2543S2432N64 r2543S2496N64
private theorem r2543S2560N128 : Budget r2543Packed 2543 r2543Den 2560 128 405 := @join r2543Packed 2543 r2543Den 2560 64 64 146 259 r2543S2560N64 r2543S2624N64
private theorem r2543S2304N256 : Budget r2543Packed 2543 r2543Den 2304 256 450 := @join r2543Packed 2543 r2543Den 2304 128 128 62 388 r2543S2304N128 r2543S2432N128
private theorem r2543S2560N148 : Budget r2543Packed 2543 r2543Den 2560 148 408 := @join r2543Packed 2543 r2543Den 2560 128 20 405 3 r2543S2560N128 r2543S2688N20
private theorem r2543S2304N404 : Budget r2543Packed 2543 r2543Den 2304 404 858 := @join r2543Packed 2543 r2543Den 2304 256 148 450 408 r2543S2304N256 r2543S2560N148
theorem r2543Part3 : Budget r2543Packed 2543 r2543Den 2304 404 858 := r2543S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
