import Round2uBatch2512Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2512G144 : Budget r2512Packed 2512 r2512Den 2304 16 1 := by decide +kernel
private theorem r2512G145 : Budget r2512Packed 2512 r2512Den 2320 16 1 := by decide +kernel
private theorem r2512G146 : Budget r2512Packed 2512 r2512Den 2336 16 1 := by decide +kernel
private theorem r2512G147 : Budget r2512Packed 2512 r2512Den 2352 16 1 := by decide +kernel
private theorem r2512G148 : Budget r2512Packed 2512 r2512Den 2368 16 1 := by decide +kernel
private theorem r2512G149 : Budget r2512Packed 2512 r2512Den 2384 16 28 := by decide +kernel
private theorem r2512G150 : Budget r2512Packed 2512 r2512Den 2400 16 27 := by decide +kernel
private theorem r2512G151 : Budget r2512Packed 2512 r2512Den 2416 16 29 := by decide +kernel
private theorem r2512G152 : Budget r2512Packed 2512 r2512Den 2432 16 45 := by decide +kernel
private theorem r2512G153 : Budget r2512Packed 2512 r2512Den 2448 16 17 := by decide +kernel
private theorem r2512G154 : Budget r2512Packed 2512 r2512Den 2464 16 17 := by decide +kernel
private theorem r2512G155 : Budget r2512Packed 2512 r2512Den 2480 16 17 := by decide +kernel
private theorem r2512G156 : Budget r2512Packed 2512 r2512Den 2496 16 12 := by decide +kernel
private theorem r2512G157 : Budget r2512Packed 2512 r2512Den 2512 16 16 := by decide +kernel
private theorem r2512G158 : Budget r2512Packed 2512 r2512Den 2528 16 26 := by decide +kernel
private theorem r2512G159 : Budget r2512Packed 2512 r2512Den 2544 16 40 := by decide +kernel
private theorem r2512G160 : Budget r2512Packed 2512 r2512Den 2560 16 36 := by decide +kernel
private theorem r2512G161 : Budget r2512Packed 2512 r2512Den 2576 16 40 := by decide +kernel
private theorem r2512G162 : Budget r2512Packed 2512 r2512Den 2592 16 51 := by decide +kernel
private theorem r2512G163 : Budget r2512Packed 2512 r2512Den 2608 16 85 := by decide +kernel
private theorem r2512G164 : Budget r2512Packed 2512 r2512Den 2624 16 92 := by decide +kernel
private theorem r2512G165 : Budget r2512Packed 2512 r2512Den 2640 16 90 := by decide +kernel
private theorem r2512G166 : Budget r2512Packed 2512 r2512Den 2656 16 162 := by decide +kernel
private theorem r2512G167 : Budget r2512Packed 2512 r2512Den 2672 16 159 := by decide +kernel
private theorem r2512G168 : Budget r2512Packed 2512 r2512Den 2688 16 4 := by decide +kernel
private theorem r2512G169 : Budget r2512Packed 2512 r2512Den 2704 4 0 := by decide +kernel
private theorem r2512S2304N32 : Budget r2512Packed 2512 r2512Den 2304 32 2 := @join r2512Packed 2512 r2512Den 2304 16 16 1 1 r2512G144 r2512G145
private theorem r2512S2336N32 : Budget r2512Packed 2512 r2512Den 2336 32 2 := @join r2512Packed 2512 r2512Den 2336 16 16 1 1 r2512G146 r2512G147
private theorem r2512S2368N32 : Budget r2512Packed 2512 r2512Den 2368 32 29 := @join r2512Packed 2512 r2512Den 2368 16 16 1 28 r2512G148 r2512G149
private theorem r2512S2400N32 : Budget r2512Packed 2512 r2512Den 2400 32 56 := @join r2512Packed 2512 r2512Den 2400 16 16 27 29 r2512G150 r2512G151
private theorem r2512S2432N32 : Budget r2512Packed 2512 r2512Den 2432 32 62 := @join r2512Packed 2512 r2512Den 2432 16 16 45 17 r2512G152 r2512G153
private theorem r2512S2464N32 : Budget r2512Packed 2512 r2512Den 2464 32 34 := @join r2512Packed 2512 r2512Den 2464 16 16 17 17 r2512G154 r2512G155
private theorem r2512S2496N32 : Budget r2512Packed 2512 r2512Den 2496 32 28 := @join r2512Packed 2512 r2512Den 2496 16 16 12 16 r2512G156 r2512G157
private theorem r2512S2528N32 : Budget r2512Packed 2512 r2512Den 2528 32 66 := @join r2512Packed 2512 r2512Den 2528 16 16 26 40 r2512G158 r2512G159
private theorem r2512S2560N32 : Budget r2512Packed 2512 r2512Den 2560 32 76 := @join r2512Packed 2512 r2512Den 2560 16 16 36 40 r2512G160 r2512G161
private theorem r2512S2592N32 : Budget r2512Packed 2512 r2512Den 2592 32 136 := @join r2512Packed 2512 r2512Den 2592 16 16 51 85 r2512G162 r2512G163
private theorem r2512S2624N32 : Budget r2512Packed 2512 r2512Den 2624 32 182 := @join r2512Packed 2512 r2512Den 2624 16 16 92 90 r2512G164 r2512G165
private theorem r2512S2656N32 : Budget r2512Packed 2512 r2512Den 2656 32 321 := @join r2512Packed 2512 r2512Den 2656 16 16 162 159 r2512G166 r2512G167
private theorem r2512S2688N20 : Budget r2512Packed 2512 r2512Den 2688 20 4 := @join r2512Packed 2512 r2512Den 2688 16 4 4 0 r2512G168 r2512G169
private theorem r2512S2304N64 : Budget r2512Packed 2512 r2512Den 2304 64 4 := @join r2512Packed 2512 r2512Den 2304 32 32 2 2 r2512S2304N32 r2512S2336N32
private theorem r2512S2368N64 : Budget r2512Packed 2512 r2512Den 2368 64 85 := @join r2512Packed 2512 r2512Den 2368 32 32 29 56 r2512S2368N32 r2512S2400N32
private theorem r2512S2432N64 : Budget r2512Packed 2512 r2512Den 2432 64 96 := @join r2512Packed 2512 r2512Den 2432 32 32 62 34 r2512S2432N32 r2512S2464N32
private theorem r2512S2496N64 : Budget r2512Packed 2512 r2512Den 2496 64 94 := @join r2512Packed 2512 r2512Den 2496 32 32 28 66 r2512S2496N32 r2512S2528N32
private theorem r2512S2560N64 : Budget r2512Packed 2512 r2512Den 2560 64 212 := @join r2512Packed 2512 r2512Den 2560 32 32 76 136 r2512S2560N32 r2512S2592N32
private theorem r2512S2624N64 : Budget r2512Packed 2512 r2512Den 2624 64 503 := @join r2512Packed 2512 r2512Den 2624 32 32 182 321 r2512S2624N32 r2512S2656N32
private theorem r2512S2304N128 : Budget r2512Packed 2512 r2512Den 2304 128 89 := @join r2512Packed 2512 r2512Den 2304 64 64 4 85 r2512S2304N64 r2512S2368N64
private theorem r2512S2432N128 : Budget r2512Packed 2512 r2512Den 2432 128 190 := @join r2512Packed 2512 r2512Den 2432 64 64 96 94 r2512S2432N64 r2512S2496N64
private theorem r2512S2560N128 : Budget r2512Packed 2512 r2512Den 2560 128 715 := @join r2512Packed 2512 r2512Den 2560 64 64 212 503 r2512S2560N64 r2512S2624N64
private theorem r2512S2304N256 : Budget r2512Packed 2512 r2512Den 2304 256 279 := @join r2512Packed 2512 r2512Den 2304 128 128 89 190 r2512S2304N128 r2512S2432N128
private theorem r2512S2560N148 : Budget r2512Packed 2512 r2512Den 2560 148 719 := @join r2512Packed 2512 r2512Den 2560 128 20 715 4 r2512S2560N128 r2512S2688N20
private theorem r2512S2304N404 : Budget r2512Packed 2512 r2512Den 2304 404 998 := @join r2512Packed 2512 r2512Den 2304 256 148 279 719 r2512S2304N256 r2512S2560N148
theorem r2512Part3 : Budget r2512Packed 2512 r2512Den 2304 404 998 := r2512S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
