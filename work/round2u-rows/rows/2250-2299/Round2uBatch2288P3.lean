import Round2uBatch2288Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2288G144 : Budget r2288Packed 2288 r2288Den 2304 16 8 := by decide +kernel
private theorem r2288G145 : Budget r2288Packed 2288 r2288Den 2320 16 5 := by decide +kernel
private theorem r2288G146 : Budget r2288Packed 2288 r2288Den 2336 16 3 := by decide +kernel
private theorem r2288G147 : Budget r2288Packed 2288 r2288Den 2352 16 2 := by decide +kernel
private theorem r2288G148 : Budget r2288Packed 2288 r2288Den 2368 16 2 := by decide +kernel
private theorem r2288G149 : Budget r2288Packed 2288 r2288Den 2384 16 1 := by decide +kernel
private theorem r2288G150 : Budget r2288Packed 2288 r2288Den 2400 16 1 := by decide +kernel
private theorem r2288G151 : Budget r2288Packed 2288 r2288Den 2416 16 1 := by decide +kernel
private theorem r2288G152 : Budget r2288Packed 2288 r2288Den 2432 16 1 := by decide +kernel
private theorem r2288G153 : Budget r2288Packed 2288 r2288Den 2448 16 1 := by decide +kernel
private theorem r2288G154 : Budget r2288Packed 2288 r2288Den 2464 16 1 := by decide +kernel
private theorem r2288G155 : Budget r2288Packed 2288 r2288Den 2480 16 1 := by decide +kernel
private theorem r2288G156 : Budget r2288Packed 2288 r2288Den 2496 16 1 := by decide +kernel
private theorem r2288G157 : Budget r2288Packed 2288 r2288Den 2512 16 1 := by decide +kernel
private theorem r2288G158 : Budget r2288Packed 2288 r2288Den 2528 16 1 := by decide +kernel
private theorem r2288G159 : Budget r2288Packed 2288 r2288Den 2544 16 1 := by decide +kernel
private theorem r2288G160 : Budget r2288Packed 2288 r2288Den 2560 16 1 := by decide +kernel
private theorem r2288G161 : Budget r2288Packed 2288 r2288Den 2576 16 2 := by decide +kernel
private theorem r2288G162 : Budget r2288Packed 2288 r2288Den 2592 16 3 := by decide +kernel
private theorem r2288G163 : Budget r2288Packed 2288 r2288Den 2608 16 2 := by decide +kernel
private theorem r2288G164 : Budget r2288Packed 2288 r2288Den 2624 16 4 := by decide +kernel
private theorem r2288G165 : Budget r2288Packed 2288 r2288Den 2640 16 6 := by decide +kernel
private theorem r2288G166 : Budget r2288Packed 2288 r2288Den 2656 16 3 := by decide +kernel
private theorem r2288G167 : Budget r2288Packed 2288 r2288Den 2672 16 3 := by decide +kernel
private theorem r2288G168 : Budget r2288Packed 2288 r2288Den 2688 16 1 := by decide +kernel
private theorem r2288G169 : Budget r2288Packed 2288 r2288Den 2704 4 0 := by decide +kernel
private theorem r2288S2304N32 : Budget r2288Packed 2288 r2288Den 2304 32 13 := @join r2288Packed 2288 r2288Den 2304 16 16 8 5 r2288G144 r2288G145
private theorem r2288S2336N32 : Budget r2288Packed 2288 r2288Den 2336 32 5 := @join r2288Packed 2288 r2288Den 2336 16 16 3 2 r2288G146 r2288G147
private theorem r2288S2368N32 : Budget r2288Packed 2288 r2288Den 2368 32 3 := @join r2288Packed 2288 r2288Den 2368 16 16 2 1 r2288G148 r2288G149
private theorem r2288S2400N32 : Budget r2288Packed 2288 r2288Den 2400 32 2 := @join r2288Packed 2288 r2288Den 2400 16 16 1 1 r2288G150 r2288G151
private theorem r2288S2432N32 : Budget r2288Packed 2288 r2288Den 2432 32 2 := @join r2288Packed 2288 r2288Den 2432 16 16 1 1 r2288G152 r2288G153
private theorem r2288S2464N32 : Budget r2288Packed 2288 r2288Den 2464 32 2 := @join r2288Packed 2288 r2288Den 2464 16 16 1 1 r2288G154 r2288G155
private theorem r2288S2496N32 : Budget r2288Packed 2288 r2288Den 2496 32 2 := @join r2288Packed 2288 r2288Den 2496 16 16 1 1 r2288G156 r2288G157
private theorem r2288S2528N32 : Budget r2288Packed 2288 r2288Den 2528 32 2 := @join r2288Packed 2288 r2288Den 2528 16 16 1 1 r2288G158 r2288G159
private theorem r2288S2560N32 : Budget r2288Packed 2288 r2288Den 2560 32 3 := @join r2288Packed 2288 r2288Den 2560 16 16 1 2 r2288G160 r2288G161
private theorem r2288S2592N32 : Budget r2288Packed 2288 r2288Den 2592 32 5 := @join r2288Packed 2288 r2288Den 2592 16 16 3 2 r2288G162 r2288G163
private theorem r2288S2624N32 : Budget r2288Packed 2288 r2288Den 2624 32 10 := @join r2288Packed 2288 r2288Den 2624 16 16 4 6 r2288G164 r2288G165
private theorem r2288S2656N32 : Budget r2288Packed 2288 r2288Den 2656 32 6 := @join r2288Packed 2288 r2288Den 2656 16 16 3 3 r2288G166 r2288G167
private theorem r2288S2688N20 : Budget r2288Packed 2288 r2288Den 2688 20 1 := @join r2288Packed 2288 r2288Den 2688 16 4 1 0 r2288G168 r2288G169
private theorem r2288S2304N64 : Budget r2288Packed 2288 r2288Den 2304 64 18 := @join r2288Packed 2288 r2288Den 2304 32 32 13 5 r2288S2304N32 r2288S2336N32
private theorem r2288S2368N64 : Budget r2288Packed 2288 r2288Den 2368 64 5 := @join r2288Packed 2288 r2288Den 2368 32 32 3 2 r2288S2368N32 r2288S2400N32
private theorem r2288S2432N64 : Budget r2288Packed 2288 r2288Den 2432 64 4 := @join r2288Packed 2288 r2288Den 2432 32 32 2 2 r2288S2432N32 r2288S2464N32
private theorem r2288S2496N64 : Budget r2288Packed 2288 r2288Den 2496 64 4 := @join r2288Packed 2288 r2288Den 2496 32 32 2 2 r2288S2496N32 r2288S2528N32
private theorem r2288S2560N64 : Budget r2288Packed 2288 r2288Den 2560 64 8 := @join r2288Packed 2288 r2288Den 2560 32 32 3 5 r2288S2560N32 r2288S2592N32
private theorem r2288S2624N64 : Budget r2288Packed 2288 r2288Den 2624 64 16 := @join r2288Packed 2288 r2288Den 2624 32 32 10 6 r2288S2624N32 r2288S2656N32
private theorem r2288S2304N128 : Budget r2288Packed 2288 r2288Den 2304 128 23 := @join r2288Packed 2288 r2288Den 2304 64 64 18 5 r2288S2304N64 r2288S2368N64
private theorem r2288S2432N128 : Budget r2288Packed 2288 r2288Den 2432 128 8 := @join r2288Packed 2288 r2288Den 2432 64 64 4 4 r2288S2432N64 r2288S2496N64
private theorem r2288S2560N128 : Budget r2288Packed 2288 r2288Den 2560 128 24 := @join r2288Packed 2288 r2288Den 2560 64 64 8 16 r2288S2560N64 r2288S2624N64
private theorem r2288S2304N256 : Budget r2288Packed 2288 r2288Den 2304 256 31 := @join r2288Packed 2288 r2288Den 2304 128 128 23 8 r2288S2304N128 r2288S2432N128
private theorem r2288S2560N148 : Budget r2288Packed 2288 r2288Den 2560 148 25 := @join r2288Packed 2288 r2288Den 2560 128 20 24 1 r2288S2560N128 r2288S2688N20
private theorem r2288S2304N404 : Budget r2288Packed 2288 r2288Den 2304 404 56 := @join r2288Packed 2288 r2288Den 2304 256 148 31 25 r2288S2304N256 r2288S2560N148
theorem r2288Part3 : Budget r2288Packed 2288 r2288Den 2304 404 56 := r2288S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
