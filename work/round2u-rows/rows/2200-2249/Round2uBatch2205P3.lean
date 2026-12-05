import Round2uBatch2205Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2205G144 : Budget r2205Packed 2205 r2205Den 2304 16 1 := by decide +kernel
private theorem r2205G145 : Budget r2205Packed 2205 r2205Den 2320 16 2 := by decide +kernel
private theorem r2205G146 : Budget r2205Packed 2205 r2205Den 2336 16 1 := by decide +kernel
private theorem r2205G147 : Budget r2205Packed 2205 r2205Den 2352 16 1 := by decide +kernel
private theorem r2205G148 : Budget r2205Packed 2205 r2205Den 2368 16 1 := by decide +kernel
private theorem r2205G149 : Budget r2205Packed 2205 r2205Den 2384 16 1 := by decide +kernel
private theorem r2205G150 : Budget r2205Packed 2205 r2205Den 2400 16 1 := by decide +kernel
private theorem r2205G151 : Budget r2205Packed 2205 r2205Den 2416 16 1 := by decide +kernel
private theorem r2205G152 : Budget r2205Packed 2205 r2205Den 2432 16 1 := by decide +kernel
private theorem r2205G153 : Budget r2205Packed 2205 r2205Den 2448 16 1 := by decide +kernel
private theorem r2205G154 : Budget r2205Packed 2205 r2205Den 2464 16 1 := by decide +kernel
private theorem r2205G155 : Budget r2205Packed 2205 r2205Den 2480 16 1 := by decide +kernel
private theorem r2205G156 : Budget r2205Packed 2205 r2205Den 2496 16 1 := by decide +kernel
private theorem r2205G157 : Budget r2205Packed 2205 r2205Den 2512 16 1 := by decide +kernel
private theorem r2205G158 : Budget r2205Packed 2205 r2205Den 2528 16 1 := by decide +kernel
private theorem r2205G159 : Budget r2205Packed 2205 r2205Den 2544 16 1 := by decide +kernel
private theorem r2205G160 : Budget r2205Packed 2205 r2205Den 2560 16 1 := by decide +kernel
private theorem r2205G161 : Budget r2205Packed 2205 r2205Den 2576 16 1 := by decide +kernel
private theorem r2205G162 : Budget r2205Packed 2205 r2205Den 2592 16 1 := by decide +kernel
private theorem r2205G163 : Budget r2205Packed 2205 r2205Den 2608 16 1 := by decide +kernel
private theorem r2205G164 : Budget r2205Packed 2205 r2205Den 2624 16 1 := by decide +kernel
private theorem r2205G165 : Budget r2205Packed 2205 r2205Den 2640 16 2 := by decide +kernel
private theorem r2205G166 : Budget r2205Packed 2205 r2205Den 2656 16 2 := by decide +kernel
private theorem r2205G167 : Budget r2205Packed 2205 r2205Den 2672 16 2 := by decide +kernel
private theorem r2205G168 : Budget r2205Packed 2205 r2205Den 2688 16 1 := by decide +kernel
private theorem r2205G169 : Budget r2205Packed 2205 r2205Den 2704 4 0 := by decide +kernel
private theorem r2205S2304N32 : Budget r2205Packed 2205 r2205Den 2304 32 3 := @join r2205Packed 2205 r2205Den 2304 16 16 1 2 r2205G144 r2205G145
private theorem r2205S2336N32 : Budget r2205Packed 2205 r2205Den 2336 32 2 := @join r2205Packed 2205 r2205Den 2336 16 16 1 1 r2205G146 r2205G147
private theorem r2205S2368N32 : Budget r2205Packed 2205 r2205Den 2368 32 2 := @join r2205Packed 2205 r2205Den 2368 16 16 1 1 r2205G148 r2205G149
private theorem r2205S2400N32 : Budget r2205Packed 2205 r2205Den 2400 32 2 := @join r2205Packed 2205 r2205Den 2400 16 16 1 1 r2205G150 r2205G151
private theorem r2205S2432N32 : Budget r2205Packed 2205 r2205Den 2432 32 2 := @join r2205Packed 2205 r2205Den 2432 16 16 1 1 r2205G152 r2205G153
private theorem r2205S2464N32 : Budget r2205Packed 2205 r2205Den 2464 32 2 := @join r2205Packed 2205 r2205Den 2464 16 16 1 1 r2205G154 r2205G155
private theorem r2205S2496N32 : Budget r2205Packed 2205 r2205Den 2496 32 2 := @join r2205Packed 2205 r2205Den 2496 16 16 1 1 r2205G156 r2205G157
private theorem r2205S2528N32 : Budget r2205Packed 2205 r2205Den 2528 32 2 := @join r2205Packed 2205 r2205Den 2528 16 16 1 1 r2205G158 r2205G159
private theorem r2205S2560N32 : Budget r2205Packed 2205 r2205Den 2560 32 2 := @join r2205Packed 2205 r2205Den 2560 16 16 1 1 r2205G160 r2205G161
private theorem r2205S2592N32 : Budget r2205Packed 2205 r2205Den 2592 32 2 := @join r2205Packed 2205 r2205Den 2592 16 16 1 1 r2205G162 r2205G163
private theorem r2205S2624N32 : Budget r2205Packed 2205 r2205Den 2624 32 3 := @join r2205Packed 2205 r2205Den 2624 16 16 1 2 r2205G164 r2205G165
private theorem r2205S2656N32 : Budget r2205Packed 2205 r2205Den 2656 32 4 := @join r2205Packed 2205 r2205Den 2656 16 16 2 2 r2205G166 r2205G167
private theorem r2205S2688N20 : Budget r2205Packed 2205 r2205Den 2688 20 1 := @join r2205Packed 2205 r2205Den 2688 16 4 1 0 r2205G168 r2205G169
private theorem r2205S2304N64 : Budget r2205Packed 2205 r2205Den 2304 64 5 := @join r2205Packed 2205 r2205Den 2304 32 32 3 2 r2205S2304N32 r2205S2336N32
private theorem r2205S2368N64 : Budget r2205Packed 2205 r2205Den 2368 64 4 := @join r2205Packed 2205 r2205Den 2368 32 32 2 2 r2205S2368N32 r2205S2400N32
private theorem r2205S2432N64 : Budget r2205Packed 2205 r2205Den 2432 64 4 := @join r2205Packed 2205 r2205Den 2432 32 32 2 2 r2205S2432N32 r2205S2464N32
private theorem r2205S2496N64 : Budget r2205Packed 2205 r2205Den 2496 64 4 := @join r2205Packed 2205 r2205Den 2496 32 32 2 2 r2205S2496N32 r2205S2528N32
private theorem r2205S2560N64 : Budget r2205Packed 2205 r2205Den 2560 64 4 := @join r2205Packed 2205 r2205Den 2560 32 32 2 2 r2205S2560N32 r2205S2592N32
private theorem r2205S2624N64 : Budget r2205Packed 2205 r2205Den 2624 64 7 := @join r2205Packed 2205 r2205Den 2624 32 32 3 4 r2205S2624N32 r2205S2656N32
private theorem r2205S2304N128 : Budget r2205Packed 2205 r2205Den 2304 128 9 := @join r2205Packed 2205 r2205Den 2304 64 64 5 4 r2205S2304N64 r2205S2368N64
private theorem r2205S2432N128 : Budget r2205Packed 2205 r2205Den 2432 128 8 := @join r2205Packed 2205 r2205Den 2432 64 64 4 4 r2205S2432N64 r2205S2496N64
private theorem r2205S2560N128 : Budget r2205Packed 2205 r2205Den 2560 128 11 := @join r2205Packed 2205 r2205Den 2560 64 64 4 7 r2205S2560N64 r2205S2624N64
private theorem r2205S2304N256 : Budget r2205Packed 2205 r2205Den 2304 256 17 := @join r2205Packed 2205 r2205Den 2304 128 128 9 8 r2205S2304N128 r2205S2432N128
private theorem r2205S2560N148 : Budget r2205Packed 2205 r2205Den 2560 148 12 := @join r2205Packed 2205 r2205Den 2560 128 20 11 1 r2205S2560N128 r2205S2688N20
private theorem r2205S2304N404 : Budget r2205Packed 2205 r2205Den 2304 404 29 := @join r2205Packed 2205 r2205Den 2304 256 148 17 12 r2205S2304N256 r2205S2560N148
theorem r2205Part3 : Budget r2205Packed 2205 r2205Den 2304 404 29 := r2205S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
