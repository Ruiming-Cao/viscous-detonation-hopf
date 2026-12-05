import Round2uBatch1303Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1303G144 : Budget r1303Packed 1303 r1303Den 2304 16 1 := by decide +kernel
private theorem r1303G145 : Budget r1303Packed 1303 r1303Den 2320 16 1 := by decide +kernel
private theorem r1303G146 : Budget r1303Packed 1303 r1303Den 2336 16 1 := by decide +kernel
private theorem r1303G147 : Budget r1303Packed 1303 r1303Den 2352 16 1 := by decide +kernel
private theorem r1303G148 : Budget r1303Packed 1303 r1303Den 2368 16 1 := by decide +kernel
private theorem r1303G149 : Budget r1303Packed 1303 r1303Den 2384 16 1 := by decide +kernel
private theorem r1303G150 : Budget r1303Packed 1303 r1303Den 2400 16 1 := by decide +kernel
private theorem r1303G151 : Budget r1303Packed 1303 r1303Den 2416 16 1 := by decide +kernel
private theorem r1303G152 : Budget r1303Packed 1303 r1303Den 2432 16 1 := by decide +kernel
private theorem r1303G153 : Budget r1303Packed 1303 r1303Den 2448 16 1 := by decide +kernel
private theorem r1303G154 : Budget r1303Packed 1303 r1303Den 2464 16 1 := by decide +kernel
private theorem r1303G155 : Budget r1303Packed 1303 r1303Den 2480 16 1 := by decide +kernel
private theorem r1303G156 : Budget r1303Packed 1303 r1303Den 2496 16 1 := by decide +kernel
private theorem r1303G157 : Budget r1303Packed 1303 r1303Den 2512 16 1 := by decide +kernel
private theorem r1303G158 : Budget r1303Packed 1303 r1303Den 2528 16 1 := by decide +kernel
private theorem r1303G159 : Budget r1303Packed 1303 r1303Den 2544 16 1 := by decide +kernel
private theorem r1303G160 : Budget r1303Packed 1303 r1303Den 2560 16 1 := by decide +kernel
private theorem r1303G161 : Budget r1303Packed 1303 r1303Den 2576 16 1 := by decide +kernel
private theorem r1303G162 : Budget r1303Packed 1303 r1303Den 2592 16 1 := by decide +kernel
private theorem r1303G163 : Budget r1303Packed 1303 r1303Den 2608 16 1 := by decide +kernel
private theorem r1303G164 : Budget r1303Packed 1303 r1303Den 2624 16 1 := by decide +kernel
private theorem r1303G165 : Budget r1303Packed 1303 r1303Den 2640 16 1 := by decide +kernel
private theorem r1303G166 : Budget r1303Packed 1303 r1303Den 2656 16 1 := by decide +kernel
private theorem r1303G167 : Budget r1303Packed 1303 r1303Den 2672 16 1 := by decide +kernel
private theorem r1303G168 : Budget r1303Packed 1303 r1303Den 2688 16 1 := by decide +kernel
private theorem r1303G169 : Budget r1303Packed 1303 r1303Den 2704 4 0 := by decide +kernel
private theorem r1303S2304N32 : Budget r1303Packed 1303 r1303Den 2304 32 2 := @join r1303Packed 1303 r1303Den 2304 16 16 1 1 r1303G144 r1303G145
private theorem r1303S2336N32 : Budget r1303Packed 1303 r1303Den 2336 32 2 := @join r1303Packed 1303 r1303Den 2336 16 16 1 1 r1303G146 r1303G147
private theorem r1303S2368N32 : Budget r1303Packed 1303 r1303Den 2368 32 2 := @join r1303Packed 1303 r1303Den 2368 16 16 1 1 r1303G148 r1303G149
private theorem r1303S2400N32 : Budget r1303Packed 1303 r1303Den 2400 32 2 := @join r1303Packed 1303 r1303Den 2400 16 16 1 1 r1303G150 r1303G151
private theorem r1303S2432N32 : Budget r1303Packed 1303 r1303Den 2432 32 2 := @join r1303Packed 1303 r1303Den 2432 16 16 1 1 r1303G152 r1303G153
private theorem r1303S2464N32 : Budget r1303Packed 1303 r1303Den 2464 32 2 := @join r1303Packed 1303 r1303Den 2464 16 16 1 1 r1303G154 r1303G155
private theorem r1303S2496N32 : Budget r1303Packed 1303 r1303Den 2496 32 2 := @join r1303Packed 1303 r1303Den 2496 16 16 1 1 r1303G156 r1303G157
private theorem r1303S2528N32 : Budget r1303Packed 1303 r1303Den 2528 32 2 := @join r1303Packed 1303 r1303Den 2528 16 16 1 1 r1303G158 r1303G159
private theorem r1303S2560N32 : Budget r1303Packed 1303 r1303Den 2560 32 2 := @join r1303Packed 1303 r1303Den 2560 16 16 1 1 r1303G160 r1303G161
private theorem r1303S2592N32 : Budget r1303Packed 1303 r1303Den 2592 32 2 := @join r1303Packed 1303 r1303Den 2592 16 16 1 1 r1303G162 r1303G163
private theorem r1303S2624N32 : Budget r1303Packed 1303 r1303Den 2624 32 2 := @join r1303Packed 1303 r1303Den 2624 16 16 1 1 r1303G164 r1303G165
private theorem r1303S2656N32 : Budget r1303Packed 1303 r1303Den 2656 32 2 := @join r1303Packed 1303 r1303Den 2656 16 16 1 1 r1303G166 r1303G167
private theorem r1303S2688N20 : Budget r1303Packed 1303 r1303Den 2688 20 1 := @join r1303Packed 1303 r1303Den 2688 16 4 1 0 r1303G168 r1303G169
private theorem r1303S2304N64 : Budget r1303Packed 1303 r1303Den 2304 64 4 := @join r1303Packed 1303 r1303Den 2304 32 32 2 2 r1303S2304N32 r1303S2336N32
private theorem r1303S2368N64 : Budget r1303Packed 1303 r1303Den 2368 64 4 := @join r1303Packed 1303 r1303Den 2368 32 32 2 2 r1303S2368N32 r1303S2400N32
private theorem r1303S2432N64 : Budget r1303Packed 1303 r1303Den 2432 64 4 := @join r1303Packed 1303 r1303Den 2432 32 32 2 2 r1303S2432N32 r1303S2464N32
private theorem r1303S2496N64 : Budget r1303Packed 1303 r1303Den 2496 64 4 := @join r1303Packed 1303 r1303Den 2496 32 32 2 2 r1303S2496N32 r1303S2528N32
private theorem r1303S2560N64 : Budget r1303Packed 1303 r1303Den 2560 64 4 := @join r1303Packed 1303 r1303Den 2560 32 32 2 2 r1303S2560N32 r1303S2592N32
private theorem r1303S2624N64 : Budget r1303Packed 1303 r1303Den 2624 64 4 := @join r1303Packed 1303 r1303Den 2624 32 32 2 2 r1303S2624N32 r1303S2656N32
private theorem r1303S2304N128 : Budget r1303Packed 1303 r1303Den 2304 128 8 := @join r1303Packed 1303 r1303Den 2304 64 64 4 4 r1303S2304N64 r1303S2368N64
private theorem r1303S2432N128 : Budget r1303Packed 1303 r1303Den 2432 128 8 := @join r1303Packed 1303 r1303Den 2432 64 64 4 4 r1303S2432N64 r1303S2496N64
private theorem r1303S2560N128 : Budget r1303Packed 1303 r1303Den 2560 128 8 := @join r1303Packed 1303 r1303Den 2560 64 64 4 4 r1303S2560N64 r1303S2624N64
private theorem r1303S2304N256 : Budget r1303Packed 1303 r1303Den 2304 256 16 := @join r1303Packed 1303 r1303Den 2304 128 128 8 8 r1303S2304N128 r1303S2432N128
private theorem r1303S2560N148 : Budget r1303Packed 1303 r1303Den 2560 148 9 := @join r1303Packed 1303 r1303Den 2560 128 20 8 1 r1303S2560N128 r1303S2688N20
private theorem r1303S2304N404 : Budget r1303Packed 1303 r1303Den 2304 404 25 := @join r1303Packed 1303 r1303Den 2304 256 148 16 9 r1303S2304N256 r1303S2560N148
theorem r1303Part3 : Budget r1303Packed 1303 r1303Den 2304 404 25 := r1303S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
