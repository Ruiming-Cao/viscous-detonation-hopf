import Round2uBatch2274Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2274G144 : Budget r2274Packed 2274 r2274Den 2304 16 15 := by decide +kernel
private theorem r2274G145 : Budget r2274Packed 2274 r2274Den 2320 16 15 := by decide +kernel
private theorem r2274G146 : Budget r2274Packed 2274 r2274Den 2336 16 5 := by decide +kernel
private theorem r2274G147 : Budget r2274Packed 2274 r2274Den 2352 16 6 := by decide +kernel
private theorem r2274G148 : Budget r2274Packed 2274 r2274Den 2368 16 4 := by decide +kernel
private theorem r2274G149 : Budget r2274Packed 2274 r2274Den 2384 16 3 := by decide +kernel
private theorem r2274G150 : Budget r2274Packed 2274 r2274Den 2400 16 2 := by decide +kernel
private theorem r2274G151 : Budget r2274Packed 2274 r2274Den 2416 16 1 := by decide +kernel
private theorem r2274G152 : Budget r2274Packed 2274 r2274Den 2432 16 2 := by decide +kernel
private theorem r2274G153 : Budget r2274Packed 2274 r2274Den 2448 16 1 := by decide +kernel
private theorem r2274G154 : Budget r2274Packed 2274 r2274Den 2464 16 1 := by decide +kernel
private theorem r2274G155 : Budget r2274Packed 2274 r2274Den 2480 16 2 := by decide +kernel
private theorem r2274G156 : Budget r2274Packed 2274 r2274Den 2496 16 2 := by decide +kernel
private theorem r2274G157 : Budget r2274Packed 2274 r2274Den 2512 16 3 := by decide +kernel
private theorem r2274G158 : Budget r2274Packed 2274 r2274Den 2528 16 3 := by decide +kernel
private theorem r2274G159 : Budget r2274Packed 2274 r2274Den 2544 16 3 := by decide +kernel
private theorem r2274G160 : Budget r2274Packed 2274 r2274Den 2560 16 4 := by decide +kernel
private theorem r2274G161 : Budget r2274Packed 2274 r2274Den 2576 16 3 := by decide +kernel
private theorem r2274G162 : Budget r2274Packed 2274 r2274Den 2592 16 4 := by decide +kernel
private theorem r2274G163 : Budget r2274Packed 2274 r2274Den 2608 16 6 := by decide +kernel
private theorem r2274G164 : Budget r2274Packed 2274 r2274Den 2624 16 7 := by decide +kernel
private theorem r2274G165 : Budget r2274Packed 2274 r2274Den 2640 16 13 := by decide +kernel
private theorem r2274G166 : Budget r2274Packed 2274 r2274Den 2656 16 14 := by decide +kernel
private theorem r2274G167 : Budget r2274Packed 2274 r2274Den 2672 16 13 := by decide +kernel
private theorem r2274G168 : Budget r2274Packed 2274 r2274Den 2688 16 1 := by decide +kernel
private theorem r2274G169 : Budget r2274Packed 2274 r2274Den 2704 4 0 := by decide +kernel
private theorem r2274S2304N32 : Budget r2274Packed 2274 r2274Den 2304 32 30 := @join r2274Packed 2274 r2274Den 2304 16 16 15 15 r2274G144 r2274G145
private theorem r2274S2336N32 : Budget r2274Packed 2274 r2274Den 2336 32 11 := @join r2274Packed 2274 r2274Den 2336 16 16 5 6 r2274G146 r2274G147
private theorem r2274S2368N32 : Budget r2274Packed 2274 r2274Den 2368 32 7 := @join r2274Packed 2274 r2274Den 2368 16 16 4 3 r2274G148 r2274G149
private theorem r2274S2400N32 : Budget r2274Packed 2274 r2274Den 2400 32 3 := @join r2274Packed 2274 r2274Den 2400 16 16 2 1 r2274G150 r2274G151
private theorem r2274S2432N32 : Budget r2274Packed 2274 r2274Den 2432 32 3 := @join r2274Packed 2274 r2274Den 2432 16 16 2 1 r2274G152 r2274G153
private theorem r2274S2464N32 : Budget r2274Packed 2274 r2274Den 2464 32 3 := @join r2274Packed 2274 r2274Den 2464 16 16 1 2 r2274G154 r2274G155
private theorem r2274S2496N32 : Budget r2274Packed 2274 r2274Den 2496 32 5 := @join r2274Packed 2274 r2274Den 2496 16 16 2 3 r2274G156 r2274G157
private theorem r2274S2528N32 : Budget r2274Packed 2274 r2274Den 2528 32 6 := @join r2274Packed 2274 r2274Den 2528 16 16 3 3 r2274G158 r2274G159
private theorem r2274S2560N32 : Budget r2274Packed 2274 r2274Den 2560 32 7 := @join r2274Packed 2274 r2274Den 2560 16 16 4 3 r2274G160 r2274G161
private theorem r2274S2592N32 : Budget r2274Packed 2274 r2274Den 2592 32 10 := @join r2274Packed 2274 r2274Den 2592 16 16 4 6 r2274G162 r2274G163
private theorem r2274S2624N32 : Budget r2274Packed 2274 r2274Den 2624 32 20 := @join r2274Packed 2274 r2274Den 2624 16 16 7 13 r2274G164 r2274G165
private theorem r2274S2656N32 : Budget r2274Packed 2274 r2274Den 2656 32 27 := @join r2274Packed 2274 r2274Den 2656 16 16 14 13 r2274G166 r2274G167
private theorem r2274S2688N20 : Budget r2274Packed 2274 r2274Den 2688 20 1 := @join r2274Packed 2274 r2274Den 2688 16 4 1 0 r2274G168 r2274G169
private theorem r2274S2304N64 : Budget r2274Packed 2274 r2274Den 2304 64 41 := @join r2274Packed 2274 r2274Den 2304 32 32 30 11 r2274S2304N32 r2274S2336N32
private theorem r2274S2368N64 : Budget r2274Packed 2274 r2274Den 2368 64 10 := @join r2274Packed 2274 r2274Den 2368 32 32 7 3 r2274S2368N32 r2274S2400N32
private theorem r2274S2432N64 : Budget r2274Packed 2274 r2274Den 2432 64 6 := @join r2274Packed 2274 r2274Den 2432 32 32 3 3 r2274S2432N32 r2274S2464N32
private theorem r2274S2496N64 : Budget r2274Packed 2274 r2274Den 2496 64 11 := @join r2274Packed 2274 r2274Den 2496 32 32 5 6 r2274S2496N32 r2274S2528N32
private theorem r2274S2560N64 : Budget r2274Packed 2274 r2274Den 2560 64 17 := @join r2274Packed 2274 r2274Den 2560 32 32 7 10 r2274S2560N32 r2274S2592N32
private theorem r2274S2624N64 : Budget r2274Packed 2274 r2274Den 2624 64 47 := @join r2274Packed 2274 r2274Den 2624 32 32 20 27 r2274S2624N32 r2274S2656N32
private theorem r2274S2304N128 : Budget r2274Packed 2274 r2274Den 2304 128 51 := @join r2274Packed 2274 r2274Den 2304 64 64 41 10 r2274S2304N64 r2274S2368N64
private theorem r2274S2432N128 : Budget r2274Packed 2274 r2274Den 2432 128 17 := @join r2274Packed 2274 r2274Den 2432 64 64 6 11 r2274S2432N64 r2274S2496N64
private theorem r2274S2560N128 : Budget r2274Packed 2274 r2274Den 2560 128 64 := @join r2274Packed 2274 r2274Den 2560 64 64 17 47 r2274S2560N64 r2274S2624N64
private theorem r2274S2304N256 : Budget r2274Packed 2274 r2274Den 2304 256 68 := @join r2274Packed 2274 r2274Den 2304 128 128 51 17 r2274S2304N128 r2274S2432N128
private theorem r2274S2560N148 : Budget r2274Packed 2274 r2274Den 2560 148 65 := @join r2274Packed 2274 r2274Den 2560 128 20 64 1 r2274S2560N128 r2274S2688N20
private theorem r2274S2304N404 : Budget r2274Packed 2274 r2274Den 2304 404 133 := @join r2274Packed 2274 r2274Den 2304 256 148 68 65 r2274S2304N256 r2274S2560N148
theorem r2274Part3 : Budget r2274Packed 2274 r2274Den 2304 404 133 := r2274S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
