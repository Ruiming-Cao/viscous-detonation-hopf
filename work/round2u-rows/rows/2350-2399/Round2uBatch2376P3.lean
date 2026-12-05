import Round2uBatch2376Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2376G144 : Budget r2376Packed 2376 r2376Den 2304 16 1 := by decide +kernel
private theorem r2376G145 : Budget r2376Packed 2376 r2376Den 2320 16 1 := by decide +kernel
private theorem r2376G146 : Budget r2376Packed 2376 r2376Den 2336 16 1 := by decide +kernel
private theorem r2376G147 : Budget r2376Packed 2376 r2376Den 2352 16 1 := by decide +kernel
private theorem r2376G148 : Budget r2376Packed 2376 r2376Den 2368 16 8 := by decide +kernel
private theorem r2376G149 : Budget r2376Packed 2376 r2376Den 2384 16 7 := by decide +kernel
private theorem r2376G150 : Budget r2376Packed 2376 r2376Den 2400 16 8 := by decide +kernel
private theorem r2376G151 : Budget r2376Packed 2376 r2376Den 2416 16 4 := by decide +kernel
private theorem r2376G152 : Budget r2376Packed 2376 r2376Den 2432 16 7 := by decide +kernel
private theorem r2376G153 : Budget r2376Packed 2376 r2376Den 2448 16 5 := by decide +kernel
private theorem r2376G154 : Budget r2376Packed 2376 r2376Den 2464 16 5 := by decide +kernel
private theorem r2376G155 : Budget r2376Packed 2376 r2376Den 2480 16 4 := by decide +kernel
private theorem r2376G156 : Budget r2376Packed 2376 r2376Den 2496 16 6 := by decide +kernel
private theorem r2376G157 : Budget r2376Packed 2376 r2376Den 2512 16 5 := by decide +kernel
private theorem r2376G158 : Budget r2376Packed 2376 r2376Den 2528 16 8 := by decide +kernel
private theorem r2376G159 : Budget r2376Packed 2376 r2376Den 2544 16 10 := by decide +kernel
private theorem r2376G160 : Budget r2376Packed 2376 r2376Den 2560 16 15 := by decide +kernel
private theorem r2376G161 : Budget r2376Packed 2376 r2376Den 2576 16 11 := by decide +kernel
private theorem r2376G162 : Budget r2376Packed 2376 r2376Den 2592 16 9 := by decide +kernel
private theorem r2376G163 : Budget r2376Packed 2376 r2376Den 2608 16 26 := by decide +kernel
private theorem r2376G164 : Budget r2376Packed 2376 r2376Den 2624 16 27 := by decide +kernel
private theorem r2376G165 : Budget r2376Packed 2376 r2376Den 2640 16 25 := by decide +kernel
private theorem r2376G166 : Budget r2376Packed 2376 r2376Den 2656 16 38 := by decide +kernel
private theorem r2376G167 : Budget r2376Packed 2376 r2376Den 2672 16 70 := by decide +kernel
private theorem r2376G168 : Budget r2376Packed 2376 r2376Den 2688 16 2 := by decide +kernel
private theorem r2376G169 : Budget r2376Packed 2376 r2376Den 2704 4 0 := by decide +kernel
private theorem r2376S2304N32 : Budget r2376Packed 2376 r2376Den 2304 32 2 := @join r2376Packed 2376 r2376Den 2304 16 16 1 1 r2376G144 r2376G145
private theorem r2376S2336N32 : Budget r2376Packed 2376 r2376Den 2336 32 2 := @join r2376Packed 2376 r2376Den 2336 16 16 1 1 r2376G146 r2376G147
private theorem r2376S2368N32 : Budget r2376Packed 2376 r2376Den 2368 32 15 := @join r2376Packed 2376 r2376Den 2368 16 16 8 7 r2376G148 r2376G149
private theorem r2376S2400N32 : Budget r2376Packed 2376 r2376Den 2400 32 12 := @join r2376Packed 2376 r2376Den 2400 16 16 8 4 r2376G150 r2376G151
private theorem r2376S2432N32 : Budget r2376Packed 2376 r2376Den 2432 32 12 := @join r2376Packed 2376 r2376Den 2432 16 16 7 5 r2376G152 r2376G153
private theorem r2376S2464N32 : Budget r2376Packed 2376 r2376Den 2464 32 9 := @join r2376Packed 2376 r2376Den 2464 16 16 5 4 r2376G154 r2376G155
private theorem r2376S2496N32 : Budget r2376Packed 2376 r2376Den 2496 32 11 := @join r2376Packed 2376 r2376Den 2496 16 16 6 5 r2376G156 r2376G157
private theorem r2376S2528N32 : Budget r2376Packed 2376 r2376Den 2528 32 18 := @join r2376Packed 2376 r2376Den 2528 16 16 8 10 r2376G158 r2376G159
private theorem r2376S2560N32 : Budget r2376Packed 2376 r2376Den 2560 32 26 := @join r2376Packed 2376 r2376Den 2560 16 16 15 11 r2376G160 r2376G161
private theorem r2376S2592N32 : Budget r2376Packed 2376 r2376Den 2592 32 35 := @join r2376Packed 2376 r2376Den 2592 16 16 9 26 r2376G162 r2376G163
private theorem r2376S2624N32 : Budget r2376Packed 2376 r2376Den 2624 32 52 := @join r2376Packed 2376 r2376Den 2624 16 16 27 25 r2376G164 r2376G165
private theorem r2376S2656N32 : Budget r2376Packed 2376 r2376Den 2656 32 108 := @join r2376Packed 2376 r2376Den 2656 16 16 38 70 r2376G166 r2376G167
private theorem r2376S2688N20 : Budget r2376Packed 2376 r2376Den 2688 20 2 := @join r2376Packed 2376 r2376Den 2688 16 4 2 0 r2376G168 r2376G169
private theorem r2376S2304N64 : Budget r2376Packed 2376 r2376Den 2304 64 4 := @join r2376Packed 2376 r2376Den 2304 32 32 2 2 r2376S2304N32 r2376S2336N32
private theorem r2376S2368N64 : Budget r2376Packed 2376 r2376Den 2368 64 27 := @join r2376Packed 2376 r2376Den 2368 32 32 15 12 r2376S2368N32 r2376S2400N32
private theorem r2376S2432N64 : Budget r2376Packed 2376 r2376Den 2432 64 21 := @join r2376Packed 2376 r2376Den 2432 32 32 12 9 r2376S2432N32 r2376S2464N32
private theorem r2376S2496N64 : Budget r2376Packed 2376 r2376Den 2496 64 29 := @join r2376Packed 2376 r2376Den 2496 32 32 11 18 r2376S2496N32 r2376S2528N32
private theorem r2376S2560N64 : Budget r2376Packed 2376 r2376Den 2560 64 61 := @join r2376Packed 2376 r2376Den 2560 32 32 26 35 r2376S2560N32 r2376S2592N32
private theorem r2376S2624N64 : Budget r2376Packed 2376 r2376Den 2624 64 160 := @join r2376Packed 2376 r2376Den 2624 32 32 52 108 r2376S2624N32 r2376S2656N32
private theorem r2376S2304N128 : Budget r2376Packed 2376 r2376Den 2304 128 31 := @join r2376Packed 2376 r2376Den 2304 64 64 4 27 r2376S2304N64 r2376S2368N64
private theorem r2376S2432N128 : Budget r2376Packed 2376 r2376Den 2432 128 50 := @join r2376Packed 2376 r2376Den 2432 64 64 21 29 r2376S2432N64 r2376S2496N64
private theorem r2376S2560N128 : Budget r2376Packed 2376 r2376Den 2560 128 221 := @join r2376Packed 2376 r2376Den 2560 64 64 61 160 r2376S2560N64 r2376S2624N64
private theorem r2376S2304N256 : Budget r2376Packed 2376 r2376Den 2304 256 81 := @join r2376Packed 2376 r2376Den 2304 128 128 31 50 r2376S2304N128 r2376S2432N128
private theorem r2376S2560N148 : Budget r2376Packed 2376 r2376Den 2560 148 223 := @join r2376Packed 2376 r2376Den 2560 128 20 221 2 r2376S2560N128 r2376S2688N20
private theorem r2376S2304N404 : Budget r2376Packed 2376 r2376Den 2304 404 304 := @join r2376Packed 2376 r2376Den 2304 256 148 81 223 r2376S2304N256 r2376S2560N148
theorem r2376Part3 : Budget r2376Packed 2376 r2376Den 2304 404 304 := r2376S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
