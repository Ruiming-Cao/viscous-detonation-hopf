import Round2uBatch2319Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2319G144 : Budget r2319Packed 2319 r2319Den 2304 16 55 := by decide +kernel
private theorem r2319G145 : Budget r2319Packed 2319 r2319Den 2320 16 10 := by decide +kernel
private theorem r2319G146 : Budget r2319Packed 2319 r2319Den 2336 16 11 := by decide +kernel
private theorem r2319G147 : Budget r2319Packed 2319 r2319Den 2352 16 8 := by decide +kernel
private theorem r2319G148 : Budget r2319Packed 2319 r2319Den 2368 16 5 := by decide +kernel
private theorem r2319G149 : Budget r2319Packed 2319 r2319Den 2384 16 4 := by decide +kernel
private theorem r2319G150 : Budget r2319Packed 2319 r2319Den 2400 16 2 := by decide +kernel
private theorem r2319G151 : Budget r2319Packed 2319 r2319Den 2416 16 1 := by decide +kernel
private theorem r2319G152 : Budget r2319Packed 2319 r2319Den 2432 16 2 := by decide +kernel
private theorem r2319G153 : Budget r2319Packed 2319 r2319Den 2448 16 2 := by decide +kernel
private theorem r2319G154 : Budget r2319Packed 2319 r2319Den 2464 16 2 := by decide +kernel
private theorem r2319G155 : Budget r2319Packed 2319 r2319Den 2480 16 2 := by decide +kernel
private theorem r2319G156 : Budget r2319Packed 2319 r2319Den 2496 16 2 := by decide +kernel
private theorem r2319G157 : Budget r2319Packed 2319 r2319Den 2512 16 2 := by decide +kernel
private theorem r2319G158 : Budget r2319Packed 2319 r2319Den 2528 16 2 := by decide +kernel
private theorem r2319G159 : Budget r2319Packed 2319 r2319Den 2544 16 4 := by decide +kernel
private theorem r2319G160 : Budget r2319Packed 2319 r2319Den 2560 16 5 := by decide +kernel
private theorem r2319G161 : Budget r2319Packed 2319 r2319Den 2576 16 5 := by decide +kernel
private theorem r2319G162 : Budget r2319Packed 2319 r2319Den 2592 16 6 := by decide +kernel
private theorem r2319G163 : Budget r2319Packed 2319 r2319Den 2608 16 6 := by decide +kernel
private theorem r2319G164 : Budget r2319Packed 2319 r2319Den 2624 16 7 := by decide +kernel
private theorem r2319G165 : Budget r2319Packed 2319 r2319Den 2640 16 13 := by decide +kernel
private theorem r2319G166 : Budget r2319Packed 2319 r2319Den 2656 16 14 := by decide +kernel
private theorem r2319G167 : Budget r2319Packed 2319 r2319Den 2672 16 12 := by decide +kernel
private theorem r2319G168 : Budget r2319Packed 2319 r2319Den 2688 16 1 := by decide +kernel
private theorem r2319G169 : Budget r2319Packed 2319 r2319Den 2704 4 0 := by decide +kernel
private theorem r2319S2304N32 : Budget r2319Packed 2319 r2319Den 2304 32 65 := @join r2319Packed 2319 r2319Den 2304 16 16 55 10 r2319G144 r2319G145
private theorem r2319S2336N32 : Budget r2319Packed 2319 r2319Den 2336 32 19 := @join r2319Packed 2319 r2319Den 2336 16 16 11 8 r2319G146 r2319G147
private theorem r2319S2368N32 : Budget r2319Packed 2319 r2319Den 2368 32 9 := @join r2319Packed 2319 r2319Den 2368 16 16 5 4 r2319G148 r2319G149
private theorem r2319S2400N32 : Budget r2319Packed 2319 r2319Den 2400 32 3 := @join r2319Packed 2319 r2319Den 2400 16 16 2 1 r2319G150 r2319G151
private theorem r2319S2432N32 : Budget r2319Packed 2319 r2319Den 2432 32 4 := @join r2319Packed 2319 r2319Den 2432 16 16 2 2 r2319G152 r2319G153
private theorem r2319S2464N32 : Budget r2319Packed 2319 r2319Den 2464 32 4 := @join r2319Packed 2319 r2319Den 2464 16 16 2 2 r2319G154 r2319G155
private theorem r2319S2496N32 : Budget r2319Packed 2319 r2319Den 2496 32 4 := @join r2319Packed 2319 r2319Den 2496 16 16 2 2 r2319G156 r2319G157
private theorem r2319S2528N32 : Budget r2319Packed 2319 r2319Den 2528 32 6 := @join r2319Packed 2319 r2319Den 2528 16 16 2 4 r2319G158 r2319G159
private theorem r2319S2560N32 : Budget r2319Packed 2319 r2319Den 2560 32 10 := @join r2319Packed 2319 r2319Den 2560 16 16 5 5 r2319G160 r2319G161
private theorem r2319S2592N32 : Budget r2319Packed 2319 r2319Den 2592 32 12 := @join r2319Packed 2319 r2319Den 2592 16 16 6 6 r2319G162 r2319G163
private theorem r2319S2624N32 : Budget r2319Packed 2319 r2319Den 2624 32 20 := @join r2319Packed 2319 r2319Den 2624 16 16 7 13 r2319G164 r2319G165
private theorem r2319S2656N32 : Budget r2319Packed 2319 r2319Den 2656 32 26 := @join r2319Packed 2319 r2319Den 2656 16 16 14 12 r2319G166 r2319G167
private theorem r2319S2688N20 : Budget r2319Packed 2319 r2319Den 2688 20 1 := @join r2319Packed 2319 r2319Den 2688 16 4 1 0 r2319G168 r2319G169
private theorem r2319S2304N64 : Budget r2319Packed 2319 r2319Den 2304 64 84 := @join r2319Packed 2319 r2319Den 2304 32 32 65 19 r2319S2304N32 r2319S2336N32
private theorem r2319S2368N64 : Budget r2319Packed 2319 r2319Den 2368 64 12 := @join r2319Packed 2319 r2319Den 2368 32 32 9 3 r2319S2368N32 r2319S2400N32
private theorem r2319S2432N64 : Budget r2319Packed 2319 r2319Den 2432 64 8 := @join r2319Packed 2319 r2319Den 2432 32 32 4 4 r2319S2432N32 r2319S2464N32
private theorem r2319S2496N64 : Budget r2319Packed 2319 r2319Den 2496 64 10 := @join r2319Packed 2319 r2319Den 2496 32 32 4 6 r2319S2496N32 r2319S2528N32
private theorem r2319S2560N64 : Budget r2319Packed 2319 r2319Den 2560 64 22 := @join r2319Packed 2319 r2319Den 2560 32 32 10 12 r2319S2560N32 r2319S2592N32
private theorem r2319S2624N64 : Budget r2319Packed 2319 r2319Den 2624 64 46 := @join r2319Packed 2319 r2319Den 2624 32 32 20 26 r2319S2624N32 r2319S2656N32
private theorem r2319S2304N128 : Budget r2319Packed 2319 r2319Den 2304 128 96 := @join r2319Packed 2319 r2319Den 2304 64 64 84 12 r2319S2304N64 r2319S2368N64
private theorem r2319S2432N128 : Budget r2319Packed 2319 r2319Den 2432 128 18 := @join r2319Packed 2319 r2319Den 2432 64 64 8 10 r2319S2432N64 r2319S2496N64
private theorem r2319S2560N128 : Budget r2319Packed 2319 r2319Den 2560 128 68 := @join r2319Packed 2319 r2319Den 2560 64 64 22 46 r2319S2560N64 r2319S2624N64
private theorem r2319S2304N256 : Budget r2319Packed 2319 r2319Den 2304 256 114 := @join r2319Packed 2319 r2319Den 2304 128 128 96 18 r2319S2304N128 r2319S2432N128
private theorem r2319S2560N148 : Budget r2319Packed 2319 r2319Den 2560 148 69 := @join r2319Packed 2319 r2319Den 2560 128 20 68 1 r2319S2560N128 r2319S2688N20
private theorem r2319S2304N404 : Budget r2319Packed 2319 r2319Den 2304 404 183 := @join r2319Packed 2319 r2319Den 2304 256 148 114 69 r2319S2304N256 r2319S2560N148
theorem r2319Part3 : Budget r2319Packed 2319 r2319Den 2304 404 183 := r2319S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
