import Round2uBatch2303Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2303G144 : Budget r2303Packed 2303 r2303Den 2304 16 12 := by decide +kernel
private theorem r2303G145 : Budget r2303Packed 2303 r2303Den 2320 16 12 := by decide +kernel
private theorem r2303G146 : Budget r2303Packed 2303 r2303Den 2336 16 7 := by decide +kernel
private theorem r2303G147 : Budget r2303Packed 2303 r2303Den 2352 16 3 := by decide +kernel
private theorem r2303G148 : Budget r2303Packed 2303 r2303Den 2368 16 3 := by decide +kernel
private theorem r2303G149 : Budget r2303Packed 2303 r2303Den 2384 16 2 := by decide +kernel
private theorem r2303G150 : Budget r2303Packed 2303 r2303Den 2400 16 2 := by decide +kernel
private theorem r2303G151 : Budget r2303Packed 2303 r2303Den 2416 16 1 := by decide +kernel
private theorem r2303G152 : Budget r2303Packed 2303 r2303Den 2432 16 2 := by decide +kernel
private theorem r2303G153 : Budget r2303Packed 2303 r2303Den 2448 16 1 := by decide +kernel
private theorem r2303G154 : Budget r2303Packed 2303 r2303Den 2464 16 1 := by decide +kernel
private theorem r2303G155 : Budget r2303Packed 2303 r2303Den 2480 16 1 := by decide +kernel
private theorem r2303G156 : Budget r2303Packed 2303 r2303Den 2496 16 2 := by decide +kernel
private theorem r2303G157 : Budget r2303Packed 2303 r2303Den 2512 16 2 := by decide +kernel
private theorem r2303G158 : Budget r2303Packed 2303 r2303Den 2528 16 1 := by decide +kernel
private theorem r2303G159 : Budget r2303Packed 2303 r2303Den 2544 16 3 := by decide +kernel
private theorem r2303G160 : Budget r2303Packed 2303 r2303Den 2560 16 3 := by decide +kernel
private theorem r2303G161 : Budget r2303Packed 2303 r2303Den 2576 16 4 := by decide +kernel
private theorem r2303G162 : Budget r2303Packed 2303 r2303Den 2592 16 4 := by decide +kernel
private theorem r2303G163 : Budget r2303Packed 2303 r2303Den 2608 16 5 := by decide +kernel
private theorem r2303G164 : Budget r2303Packed 2303 r2303Den 2624 16 6 := by decide +kernel
private theorem r2303G165 : Budget r2303Packed 2303 r2303Den 2640 16 7 := by decide +kernel
private theorem r2303G166 : Budget r2303Packed 2303 r2303Den 2656 16 11 := by decide +kernel
private theorem r2303G167 : Budget r2303Packed 2303 r2303Den 2672 16 9 := by decide +kernel
private theorem r2303G168 : Budget r2303Packed 2303 r2303Den 2688 16 1 := by decide +kernel
private theorem r2303G169 : Budget r2303Packed 2303 r2303Den 2704 4 0 := by decide +kernel
private theorem r2303S2304N32 : Budget r2303Packed 2303 r2303Den 2304 32 24 := @join r2303Packed 2303 r2303Den 2304 16 16 12 12 r2303G144 r2303G145
private theorem r2303S2336N32 : Budget r2303Packed 2303 r2303Den 2336 32 10 := @join r2303Packed 2303 r2303Den 2336 16 16 7 3 r2303G146 r2303G147
private theorem r2303S2368N32 : Budget r2303Packed 2303 r2303Den 2368 32 5 := @join r2303Packed 2303 r2303Den 2368 16 16 3 2 r2303G148 r2303G149
private theorem r2303S2400N32 : Budget r2303Packed 2303 r2303Den 2400 32 3 := @join r2303Packed 2303 r2303Den 2400 16 16 2 1 r2303G150 r2303G151
private theorem r2303S2432N32 : Budget r2303Packed 2303 r2303Den 2432 32 3 := @join r2303Packed 2303 r2303Den 2432 16 16 2 1 r2303G152 r2303G153
private theorem r2303S2464N32 : Budget r2303Packed 2303 r2303Den 2464 32 2 := @join r2303Packed 2303 r2303Den 2464 16 16 1 1 r2303G154 r2303G155
private theorem r2303S2496N32 : Budget r2303Packed 2303 r2303Den 2496 32 4 := @join r2303Packed 2303 r2303Den 2496 16 16 2 2 r2303G156 r2303G157
private theorem r2303S2528N32 : Budget r2303Packed 2303 r2303Den 2528 32 4 := @join r2303Packed 2303 r2303Den 2528 16 16 1 3 r2303G158 r2303G159
private theorem r2303S2560N32 : Budget r2303Packed 2303 r2303Den 2560 32 7 := @join r2303Packed 2303 r2303Den 2560 16 16 3 4 r2303G160 r2303G161
private theorem r2303S2592N32 : Budget r2303Packed 2303 r2303Den 2592 32 9 := @join r2303Packed 2303 r2303Den 2592 16 16 4 5 r2303G162 r2303G163
private theorem r2303S2624N32 : Budget r2303Packed 2303 r2303Den 2624 32 13 := @join r2303Packed 2303 r2303Den 2624 16 16 6 7 r2303G164 r2303G165
private theorem r2303S2656N32 : Budget r2303Packed 2303 r2303Den 2656 32 20 := @join r2303Packed 2303 r2303Den 2656 16 16 11 9 r2303G166 r2303G167
private theorem r2303S2688N20 : Budget r2303Packed 2303 r2303Den 2688 20 1 := @join r2303Packed 2303 r2303Den 2688 16 4 1 0 r2303G168 r2303G169
private theorem r2303S2304N64 : Budget r2303Packed 2303 r2303Den 2304 64 34 := @join r2303Packed 2303 r2303Den 2304 32 32 24 10 r2303S2304N32 r2303S2336N32
private theorem r2303S2368N64 : Budget r2303Packed 2303 r2303Den 2368 64 8 := @join r2303Packed 2303 r2303Den 2368 32 32 5 3 r2303S2368N32 r2303S2400N32
private theorem r2303S2432N64 : Budget r2303Packed 2303 r2303Den 2432 64 5 := @join r2303Packed 2303 r2303Den 2432 32 32 3 2 r2303S2432N32 r2303S2464N32
private theorem r2303S2496N64 : Budget r2303Packed 2303 r2303Den 2496 64 8 := @join r2303Packed 2303 r2303Den 2496 32 32 4 4 r2303S2496N32 r2303S2528N32
private theorem r2303S2560N64 : Budget r2303Packed 2303 r2303Den 2560 64 16 := @join r2303Packed 2303 r2303Den 2560 32 32 7 9 r2303S2560N32 r2303S2592N32
private theorem r2303S2624N64 : Budget r2303Packed 2303 r2303Den 2624 64 33 := @join r2303Packed 2303 r2303Den 2624 32 32 13 20 r2303S2624N32 r2303S2656N32
private theorem r2303S2304N128 : Budget r2303Packed 2303 r2303Den 2304 128 42 := @join r2303Packed 2303 r2303Den 2304 64 64 34 8 r2303S2304N64 r2303S2368N64
private theorem r2303S2432N128 : Budget r2303Packed 2303 r2303Den 2432 128 13 := @join r2303Packed 2303 r2303Den 2432 64 64 5 8 r2303S2432N64 r2303S2496N64
private theorem r2303S2560N128 : Budget r2303Packed 2303 r2303Den 2560 128 49 := @join r2303Packed 2303 r2303Den 2560 64 64 16 33 r2303S2560N64 r2303S2624N64
private theorem r2303S2304N256 : Budget r2303Packed 2303 r2303Den 2304 256 55 := @join r2303Packed 2303 r2303Den 2304 128 128 42 13 r2303S2304N128 r2303S2432N128
private theorem r2303S2560N148 : Budget r2303Packed 2303 r2303Den 2560 148 50 := @join r2303Packed 2303 r2303Den 2560 128 20 49 1 r2303S2560N128 r2303S2688N20
private theorem r2303S2304N404 : Budget r2303Packed 2303 r2303Den 2304 404 105 := @join r2303Packed 2303 r2303Den 2304 256 148 55 50 r2303S2304N256 r2303S2560N148
theorem r2303Part3 : Budget r2303Packed 2303 r2303Den 2304 404 105 := r2303S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
