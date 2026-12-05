import Round2uBatch2206Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2206G144 : Budget r2206Packed 2206 r2206Den 2304 16 3 := by decide +kernel
private theorem r2206G145 : Budget r2206Packed 2206 r2206Den 2320 16 3 := by decide +kernel
private theorem r2206G146 : Budget r2206Packed 2206 r2206Den 2336 16 3 := by decide +kernel
private theorem r2206G147 : Budget r2206Packed 2206 r2206Den 2352 16 1 := by decide +kernel
private theorem r2206G148 : Budget r2206Packed 2206 r2206Den 2368 16 1 := by decide +kernel
private theorem r2206G149 : Budget r2206Packed 2206 r2206Den 2384 16 1 := by decide +kernel
private theorem r2206G150 : Budget r2206Packed 2206 r2206Den 2400 16 1 := by decide +kernel
private theorem r2206G151 : Budget r2206Packed 2206 r2206Den 2416 16 1 := by decide +kernel
private theorem r2206G152 : Budget r2206Packed 2206 r2206Den 2432 16 1 := by decide +kernel
private theorem r2206G153 : Budget r2206Packed 2206 r2206Den 2448 16 1 := by decide +kernel
private theorem r2206G154 : Budget r2206Packed 2206 r2206Den 2464 16 1 := by decide +kernel
private theorem r2206G155 : Budget r2206Packed 2206 r2206Den 2480 16 1 := by decide +kernel
private theorem r2206G156 : Budget r2206Packed 2206 r2206Den 2496 16 1 := by decide +kernel
private theorem r2206G157 : Budget r2206Packed 2206 r2206Den 2512 16 1 := by decide +kernel
private theorem r2206G158 : Budget r2206Packed 2206 r2206Den 2528 16 1 := by decide +kernel
private theorem r2206G159 : Budget r2206Packed 2206 r2206Den 2544 16 1 := by decide +kernel
private theorem r2206G160 : Budget r2206Packed 2206 r2206Den 2560 16 1 := by decide +kernel
private theorem r2206G161 : Budget r2206Packed 2206 r2206Den 2576 16 1 := by decide +kernel
private theorem r2206G162 : Budget r2206Packed 2206 r2206Den 2592 16 1 := by decide +kernel
private theorem r2206G163 : Budget r2206Packed 2206 r2206Den 2608 16 1 := by decide +kernel
private theorem r2206G164 : Budget r2206Packed 2206 r2206Den 2624 16 2 := by decide +kernel
private theorem r2206G165 : Budget r2206Packed 2206 r2206Den 2640 16 3 := by decide +kernel
private theorem r2206G166 : Budget r2206Packed 2206 r2206Den 2656 16 2 := by decide +kernel
private theorem r2206G167 : Budget r2206Packed 2206 r2206Den 2672 16 2 := by decide +kernel
private theorem r2206G168 : Budget r2206Packed 2206 r2206Den 2688 16 1 := by decide +kernel
private theorem r2206G169 : Budget r2206Packed 2206 r2206Den 2704 4 0 := by decide +kernel
private theorem r2206S2304N32 : Budget r2206Packed 2206 r2206Den 2304 32 6 := @join r2206Packed 2206 r2206Den 2304 16 16 3 3 r2206G144 r2206G145
private theorem r2206S2336N32 : Budget r2206Packed 2206 r2206Den 2336 32 4 := @join r2206Packed 2206 r2206Den 2336 16 16 3 1 r2206G146 r2206G147
private theorem r2206S2368N32 : Budget r2206Packed 2206 r2206Den 2368 32 2 := @join r2206Packed 2206 r2206Den 2368 16 16 1 1 r2206G148 r2206G149
private theorem r2206S2400N32 : Budget r2206Packed 2206 r2206Den 2400 32 2 := @join r2206Packed 2206 r2206Den 2400 16 16 1 1 r2206G150 r2206G151
private theorem r2206S2432N32 : Budget r2206Packed 2206 r2206Den 2432 32 2 := @join r2206Packed 2206 r2206Den 2432 16 16 1 1 r2206G152 r2206G153
private theorem r2206S2464N32 : Budget r2206Packed 2206 r2206Den 2464 32 2 := @join r2206Packed 2206 r2206Den 2464 16 16 1 1 r2206G154 r2206G155
private theorem r2206S2496N32 : Budget r2206Packed 2206 r2206Den 2496 32 2 := @join r2206Packed 2206 r2206Den 2496 16 16 1 1 r2206G156 r2206G157
private theorem r2206S2528N32 : Budget r2206Packed 2206 r2206Den 2528 32 2 := @join r2206Packed 2206 r2206Den 2528 16 16 1 1 r2206G158 r2206G159
private theorem r2206S2560N32 : Budget r2206Packed 2206 r2206Den 2560 32 2 := @join r2206Packed 2206 r2206Den 2560 16 16 1 1 r2206G160 r2206G161
private theorem r2206S2592N32 : Budget r2206Packed 2206 r2206Den 2592 32 2 := @join r2206Packed 2206 r2206Den 2592 16 16 1 1 r2206G162 r2206G163
private theorem r2206S2624N32 : Budget r2206Packed 2206 r2206Den 2624 32 5 := @join r2206Packed 2206 r2206Den 2624 16 16 2 3 r2206G164 r2206G165
private theorem r2206S2656N32 : Budget r2206Packed 2206 r2206Den 2656 32 4 := @join r2206Packed 2206 r2206Den 2656 16 16 2 2 r2206G166 r2206G167
private theorem r2206S2688N20 : Budget r2206Packed 2206 r2206Den 2688 20 1 := @join r2206Packed 2206 r2206Den 2688 16 4 1 0 r2206G168 r2206G169
private theorem r2206S2304N64 : Budget r2206Packed 2206 r2206Den 2304 64 10 := @join r2206Packed 2206 r2206Den 2304 32 32 6 4 r2206S2304N32 r2206S2336N32
private theorem r2206S2368N64 : Budget r2206Packed 2206 r2206Den 2368 64 4 := @join r2206Packed 2206 r2206Den 2368 32 32 2 2 r2206S2368N32 r2206S2400N32
private theorem r2206S2432N64 : Budget r2206Packed 2206 r2206Den 2432 64 4 := @join r2206Packed 2206 r2206Den 2432 32 32 2 2 r2206S2432N32 r2206S2464N32
private theorem r2206S2496N64 : Budget r2206Packed 2206 r2206Den 2496 64 4 := @join r2206Packed 2206 r2206Den 2496 32 32 2 2 r2206S2496N32 r2206S2528N32
private theorem r2206S2560N64 : Budget r2206Packed 2206 r2206Den 2560 64 4 := @join r2206Packed 2206 r2206Den 2560 32 32 2 2 r2206S2560N32 r2206S2592N32
private theorem r2206S2624N64 : Budget r2206Packed 2206 r2206Den 2624 64 9 := @join r2206Packed 2206 r2206Den 2624 32 32 5 4 r2206S2624N32 r2206S2656N32
private theorem r2206S2304N128 : Budget r2206Packed 2206 r2206Den 2304 128 14 := @join r2206Packed 2206 r2206Den 2304 64 64 10 4 r2206S2304N64 r2206S2368N64
private theorem r2206S2432N128 : Budget r2206Packed 2206 r2206Den 2432 128 8 := @join r2206Packed 2206 r2206Den 2432 64 64 4 4 r2206S2432N64 r2206S2496N64
private theorem r2206S2560N128 : Budget r2206Packed 2206 r2206Den 2560 128 13 := @join r2206Packed 2206 r2206Den 2560 64 64 4 9 r2206S2560N64 r2206S2624N64
private theorem r2206S2304N256 : Budget r2206Packed 2206 r2206Den 2304 256 22 := @join r2206Packed 2206 r2206Den 2304 128 128 14 8 r2206S2304N128 r2206S2432N128
private theorem r2206S2560N148 : Budget r2206Packed 2206 r2206Den 2560 148 14 := @join r2206Packed 2206 r2206Den 2560 128 20 13 1 r2206S2560N128 r2206S2688N20
private theorem r2206S2304N404 : Budget r2206Packed 2206 r2206Den 2304 404 36 := @join r2206Packed 2206 r2206Den 2304 256 148 22 14 r2206S2304N256 r2206S2560N148
theorem r2206Part3 : Budget r2206Packed 2206 r2206Den 2304 404 36 := r2206S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
