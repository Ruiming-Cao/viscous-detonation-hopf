import Round2uBatch2262Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2262G144 : Budget r2262Packed 2262 r2262Den 2304 16 12 := by decide +kernel
private theorem r2262G145 : Budget r2262Packed 2262 r2262Den 2320 16 12 := by decide +kernel
private theorem r2262G146 : Budget r2262Packed 2262 r2262Den 2336 16 5 := by decide +kernel
private theorem r2262G147 : Budget r2262Packed 2262 r2262Den 2352 16 4 := by decide +kernel
private theorem r2262G148 : Budget r2262Packed 2262 r2262Den 2368 16 4 := by decide +kernel
private theorem r2262G149 : Budget r2262Packed 2262 r2262Den 2384 16 2 := by decide +kernel
private theorem r2262G150 : Budget r2262Packed 2262 r2262Den 2400 16 2 := by decide +kernel
private theorem r2262G151 : Budget r2262Packed 2262 r2262Den 2416 16 1 := by decide +kernel
private theorem r2262G152 : Budget r2262Packed 2262 r2262Den 2432 16 2 := by decide +kernel
private theorem r2262G153 : Budget r2262Packed 2262 r2262Den 2448 16 1 := by decide +kernel
private theorem r2262G154 : Budget r2262Packed 2262 r2262Den 2464 16 1 := by decide +kernel
private theorem r2262G155 : Budget r2262Packed 2262 r2262Den 2480 16 1 := by decide +kernel
private theorem r2262G156 : Budget r2262Packed 2262 r2262Den 2496 16 1 := by decide +kernel
private theorem r2262G157 : Budget r2262Packed 2262 r2262Den 2512 16 2 := by decide +kernel
private theorem r2262G158 : Budget r2262Packed 2262 r2262Den 2528 16 1 := by decide +kernel
private theorem r2262G159 : Budget r2262Packed 2262 r2262Den 2544 16 4 := by decide +kernel
private theorem r2262G160 : Budget r2262Packed 2262 r2262Den 2560 16 3 := by decide +kernel
private theorem r2262G161 : Budget r2262Packed 2262 r2262Den 2576 16 3 := by decide +kernel
private theorem r2262G162 : Budget r2262Packed 2262 r2262Den 2592 16 4 := by decide +kernel
private theorem r2262G163 : Budget r2262Packed 2262 r2262Den 2608 16 8 := by decide +kernel
private theorem r2262G164 : Budget r2262Packed 2262 r2262Den 2624 16 8 := by decide +kernel
private theorem r2262G165 : Budget r2262Packed 2262 r2262Den 2640 16 7 := by decide +kernel
private theorem r2262G166 : Budget r2262Packed 2262 r2262Den 2656 16 10 := by decide +kernel
private theorem r2262G167 : Budget r2262Packed 2262 r2262Den 2672 16 7 := by decide +kernel
private theorem r2262G168 : Budget r2262Packed 2262 r2262Den 2688 16 1 := by decide +kernel
private theorem r2262G169 : Budget r2262Packed 2262 r2262Den 2704 4 0 := by decide +kernel
private theorem r2262S2304N32 : Budget r2262Packed 2262 r2262Den 2304 32 24 := @join r2262Packed 2262 r2262Den 2304 16 16 12 12 r2262G144 r2262G145
private theorem r2262S2336N32 : Budget r2262Packed 2262 r2262Den 2336 32 9 := @join r2262Packed 2262 r2262Den 2336 16 16 5 4 r2262G146 r2262G147
private theorem r2262S2368N32 : Budget r2262Packed 2262 r2262Den 2368 32 6 := @join r2262Packed 2262 r2262Den 2368 16 16 4 2 r2262G148 r2262G149
private theorem r2262S2400N32 : Budget r2262Packed 2262 r2262Den 2400 32 3 := @join r2262Packed 2262 r2262Den 2400 16 16 2 1 r2262G150 r2262G151
private theorem r2262S2432N32 : Budget r2262Packed 2262 r2262Den 2432 32 3 := @join r2262Packed 2262 r2262Den 2432 16 16 2 1 r2262G152 r2262G153
private theorem r2262S2464N32 : Budget r2262Packed 2262 r2262Den 2464 32 2 := @join r2262Packed 2262 r2262Den 2464 16 16 1 1 r2262G154 r2262G155
private theorem r2262S2496N32 : Budget r2262Packed 2262 r2262Den 2496 32 3 := @join r2262Packed 2262 r2262Den 2496 16 16 1 2 r2262G156 r2262G157
private theorem r2262S2528N32 : Budget r2262Packed 2262 r2262Den 2528 32 5 := @join r2262Packed 2262 r2262Den 2528 16 16 1 4 r2262G158 r2262G159
private theorem r2262S2560N32 : Budget r2262Packed 2262 r2262Den 2560 32 6 := @join r2262Packed 2262 r2262Den 2560 16 16 3 3 r2262G160 r2262G161
private theorem r2262S2592N32 : Budget r2262Packed 2262 r2262Den 2592 32 12 := @join r2262Packed 2262 r2262Den 2592 16 16 4 8 r2262G162 r2262G163
private theorem r2262S2624N32 : Budget r2262Packed 2262 r2262Den 2624 32 15 := @join r2262Packed 2262 r2262Den 2624 16 16 8 7 r2262G164 r2262G165
private theorem r2262S2656N32 : Budget r2262Packed 2262 r2262Den 2656 32 17 := @join r2262Packed 2262 r2262Den 2656 16 16 10 7 r2262G166 r2262G167
private theorem r2262S2688N20 : Budget r2262Packed 2262 r2262Den 2688 20 1 := @join r2262Packed 2262 r2262Den 2688 16 4 1 0 r2262G168 r2262G169
private theorem r2262S2304N64 : Budget r2262Packed 2262 r2262Den 2304 64 33 := @join r2262Packed 2262 r2262Den 2304 32 32 24 9 r2262S2304N32 r2262S2336N32
private theorem r2262S2368N64 : Budget r2262Packed 2262 r2262Den 2368 64 9 := @join r2262Packed 2262 r2262Den 2368 32 32 6 3 r2262S2368N32 r2262S2400N32
private theorem r2262S2432N64 : Budget r2262Packed 2262 r2262Den 2432 64 5 := @join r2262Packed 2262 r2262Den 2432 32 32 3 2 r2262S2432N32 r2262S2464N32
private theorem r2262S2496N64 : Budget r2262Packed 2262 r2262Den 2496 64 8 := @join r2262Packed 2262 r2262Den 2496 32 32 3 5 r2262S2496N32 r2262S2528N32
private theorem r2262S2560N64 : Budget r2262Packed 2262 r2262Den 2560 64 18 := @join r2262Packed 2262 r2262Den 2560 32 32 6 12 r2262S2560N32 r2262S2592N32
private theorem r2262S2624N64 : Budget r2262Packed 2262 r2262Den 2624 64 32 := @join r2262Packed 2262 r2262Den 2624 32 32 15 17 r2262S2624N32 r2262S2656N32
private theorem r2262S2304N128 : Budget r2262Packed 2262 r2262Den 2304 128 42 := @join r2262Packed 2262 r2262Den 2304 64 64 33 9 r2262S2304N64 r2262S2368N64
private theorem r2262S2432N128 : Budget r2262Packed 2262 r2262Den 2432 128 13 := @join r2262Packed 2262 r2262Den 2432 64 64 5 8 r2262S2432N64 r2262S2496N64
private theorem r2262S2560N128 : Budget r2262Packed 2262 r2262Den 2560 128 50 := @join r2262Packed 2262 r2262Den 2560 64 64 18 32 r2262S2560N64 r2262S2624N64
private theorem r2262S2304N256 : Budget r2262Packed 2262 r2262Den 2304 256 55 := @join r2262Packed 2262 r2262Den 2304 128 128 42 13 r2262S2304N128 r2262S2432N128
private theorem r2262S2560N148 : Budget r2262Packed 2262 r2262Den 2560 148 51 := @join r2262Packed 2262 r2262Den 2560 128 20 50 1 r2262S2560N128 r2262S2688N20
private theorem r2262S2304N404 : Budget r2262Packed 2262 r2262Den 2304 404 106 := @join r2262Packed 2262 r2262Den 2304 256 148 55 51 r2262S2304N256 r2262S2560N148
theorem r2262Part3 : Budget r2262Packed 2262 r2262Den 2304 404 106 := r2262S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
