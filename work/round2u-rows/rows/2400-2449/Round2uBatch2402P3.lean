import Round2uBatch2402Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2402G144 : Budget r2402Packed 2402 r2402Den 2304 16 1 := by decide +kernel
private theorem r2402G145 : Budget r2402Packed 2402 r2402Den 2320 16 1 := by decide +kernel
private theorem r2402G146 : Budget r2402Packed 2402 r2402Den 2336 16 1 := by decide +kernel
private theorem r2402G147 : Budget r2402Packed 2402 r2402Den 2352 16 2 := by decide +kernel
private theorem r2402G148 : Budget r2402Packed 2402 r2402Den 2368 16 5 := by decide +kernel
private theorem r2402G149 : Budget r2402Packed 2402 r2402Den 2384 16 102 := by decide +kernel
private theorem r2402G150 : Budget r2402Packed 2402 r2402Den 2400 16 67 := by decide +kernel
private theorem r2402G151 : Budget r2402Packed 2402 r2402Den 2416 16 24 := by decide +kernel
private theorem r2402G152 : Budget r2402Packed 2402 r2402Den 2432 16 31 := by decide +kernel
private theorem r2402G153 : Budget r2402Packed 2402 r2402Den 2448 16 33 := by decide +kernel
private theorem r2402G154 : Budget r2402Packed 2402 r2402Den 2464 16 30 := by decide +kernel
private theorem r2402G155 : Budget r2402Packed 2402 r2402Den 2480 16 24 := by decide +kernel
private theorem r2402G156 : Budget r2402Packed 2402 r2402Den 2496 16 33 := by decide +kernel
private theorem r2402G157 : Budget r2402Packed 2402 r2402Den 2512 16 39 := by decide +kernel
private theorem r2402G158 : Budget r2402Packed 2402 r2402Den 2528 16 30 := by decide +kernel
private theorem r2402G159 : Budget r2402Packed 2402 r2402Den 2544 16 101 := by decide +kernel
private theorem r2402G160 : Budget r2402Packed 2402 r2402Den 2560 16 68 := by decide +kernel
private theorem r2402G161 : Budget r2402Packed 2402 r2402Den 2576 16 61 := by decide +kernel
private theorem r2402G162 : Budget r2402Packed 2402 r2402Den 2592 16 78 := by decide +kernel
private theorem r2402G163 : Budget r2402Packed 2402 r2402Den 2608 16 163 := by decide +kernel
private theorem r2402G164 : Budget r2402Packed 2402 r2402Den 2624 16 167 := by decide +kernel
private theorem r2402G165 : Budget r2402Packed 2402 r2402Den 2640 16 261 := by decide +kernel
private theorem r2402G166 : Budget r2402Packed 2402 r2402Den 2656 16 268 := by decide +kernel
private theorem r2402G167 : Budget r2402Packed 2402 r2402Den 2672 16 217 := by decide +kernel
private theorem r2402G168 : Budget r2402Packed 2402 r2402Den 2688 16 9 := by decide +kernel
private theorem r2402G169 : Budget r2402Packed 2402 r2402Den 2704 4 0 := by decide +kernel
private theorem r2402S2304N32 : Budget r2402Packed 2402 r2402Den 2304 32 2 := @join r2402Packed 2402 r2402Den 2304 16 16 1 1 r2402G144 r2402G145
private theorem r2402S2336N32 : Budget r2402Packed 2402 r2402Den 2336 32 3 := @join r2402Packed 2402 r2402Den 2336 16 16 1 2 r2402G146 r2402G147
private theorem r2402S2368N32 : Budget r2402Packed 2402 r2402Den 2368 32 107 := @join r2402Packed 2402 r2402Den 2368 16 16 5 102 r2402G148 r2402G149
private theorem r2402S2400N32 : Budget r2402Packed 2402 r2402Den 2400 32 91 := @join r2402Packed 2402 r2402Den 2400 16 16 67 24 r2402G150 r2402G151
private theorem r2402S2432N32 : Budget r2402Packed 2402 r2402Den 2432 32 64 := @join r2402Packed 2402 r2402Den 2432 16 16 31 33 r2402G152 r2402G153
private theorem r2402S2464N32 : Budget r2402Packed 2402 r2402Den 2464 32 54 := @join r2402Packed 2402 r2402Den 2464 16 16 30 24 r2402G154 r2402G155
private theorem r2402S2496N32 : Budget r2402Packed 2402 r2402Den 2496 32 72 := @join r2402Packed 2402 r2402Den 2496 16 16 33 39 r2402G156 r2402G157
private theorem r2402S2528N32 : Budget r2402Packed 2402 r2402Den 2528 32 131 := @join r2402Packed 2402 r2402Den 2528 16 16 30 101 r2402G158 r2402G159
private theorem r2402S2560N32 : Budget r2402Packed 2402 r2402Den 2560 32 129 := @join r2402Packed 2402 r2402Den 2560 16 16 68 61 r2402G160 r2402G161
private theorem r2402S2592N32 : Budget r2402Packed 2402 r2402Den 2592 32 241 := @join r2402Packed 2402 r2402Den 2592 16 16 78 163 r2402G162 r2402G163
private theorem r2402S2624N32 : Budget r2402Packed 2402 r2402Den 2624 32 428 := @join r2402Packed 2402 r2402Den 2624 16 16 167 261 r2402G164 r2402G165
private theorem r2402S2656N32 : Budget r2402Packed 2402 r2402Den 2656 32 485 := @join r2402Packed 2402 r2402Den 2656 16 16 268 217 r2402G166 r2402G167
private theorem r2402S2688N20 : Budget r2402Packed 2402 r2402Den 2688 20 9 := @join r2402Packed 2402 r2402Den 2688 16 4 9 0 r2402G168 r2402G169
private theorem r2402S2304N64 : Budget r2402Packed 2402 r2402Den 2304 64 5 := @join r2402Packed 2402 r2402Den 2304 32 32 2 3 r2402S2304N32 r2402S2336N32
private theorem r2402S2368N64 : Budget r2402Packed 2402 r2402Den 2368 64 198 := @join r2402Packed 2402 r2402Den 2368 32 32 107 91 r2402S2368N32 r2402S2400N32
private theorem r2402S2432N64 : Budget r2402Packed 2402 r2402Den 2432 64 118 := @join r2402Packed 2402 r2402Den 2432 32 32 64 54 r2402S2432N32 r2402S2464N32
private theorem r2402S2496N64 : Budget r2402Packed 2402 r2402Den 2496 64 203 := @join r2402Packed 2402 r2402Den 2496 32 32 72 131 r2402S2496N32 r2402S2528N32
private theorem r2402S2560N64 : Budget r2402Packed 2402 r2402Den 2560 64 370 := @join r2402Packed 2402 r2402Den 2560 32 32 129 241 r2402S2560N32 r2402S2592N32
private theorem r2402S2624N64 : Budget r2402Packed 2402 r2402Den 2624 64 913 := @join r2402Packed 2402 r2402Den 2624 32 32 428 485 r2402S2624N32 r2402S2656N32
private theorem r2402S2304N128 : Budget r2402Packed 2402 r2402Den 2304 128 203 := @join r2402Packed 2402 r2402Den 2304 64 64 5 198 r2402S2304N64 r2402S2368N64
private theorem r2402S2432N128 : Budget r2402Packed 2402 r2402Den 2432 128 321 := @join r2402Packed 2402 r2402Den 2432 64 64 118 203 r2402S2432N64 r2402S2496N64
private theorem r2402S2560N128 : Budget r2402Packed 2402 r2402Den 2560 128 1283 := @join r2402Packed 2402 r2402Den 2560 64 64 370 913 r2402S2560N64 r2402S2624N64
private theorem r2402S2304N256 : Budget r2402Packed 2402 r2402Den 2304 256 524 := @join r2402Packed 2402 r2402Den 2304 128 128 203 321 r2402S2304N128 r2402S2432N128
private theorem r2402S2560N148 : Budget r2402Packed 2402 r2402Den 2560 148 1292 := @join r2402Packed 2402 r2402Den 2560 128 20 1283 9 r2402S2560N128 r2402S2688N20
private theorem r2402S2304N404 : Budget r2402Packed 2402 r2402Den 2304 404 1816 := @join r2402Packed 2402 r2402Den 2304 256 148 524 1292 r2402S2304N256 r2402S2560N148
theorem r2402Part3 : Budget r2402Packed 2402 r2402Den 2304 404 1816 := r2402S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
