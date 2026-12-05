import Round2uBatch1449Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1449G144 : Budget r1449Packed 1449 r1449Den 2304 16 1 := by decide +kernel
private theorem r1449G145 : Budget r1449Packed 1449 r1449Den 2320 16 1 := by decide +kernel
private theorem r1449G146 : Budget r1449Packed 1449 r1449Den 2336 16 1 := by decide +kernel
private theorem r1449G147 : Budget r1449Packed 1449 r1449Den 2352 16 1 := by decide +kernel
private theorem r1449G148 : Budget r1449Packed 1449 r1449Den 2368 16 1 := by decide +kernel
private theorem r1449G149 : Budget r1449Packed 1449 r1449Den 2384 16 1 := by decide +kernel
private theorem r1449G150 : Budget r1449Packed 1449 r1449Den 2400 16 1 := by decide +kernel
private theorem r1449G151 : Budget r1449Packed 1449 r1449Den 2416 16 1 := by decide +kernel
private theorem r1449G152 : Budget r1449Packed 1449 r1449Den 2432 16 1 := by decide +kernel
private theorem r1449G153 : Budget r1449Packed 1449 r1449Den 2448 16 1 := by decide +kernel
private theorem r1449G154 : Budget r1449Packed 1449 r1449Den 2464 16 1 := by decide +kernel
private theorem r1449G155 : Budget r1449Packed 1449 r1449Den 2480 16 1 := by decide +kernel
private theorem r1449G156 : Budget r1449Packed 1449 r1449Den 2496 16 1 := by decide +kernel
private theorem r1449G157 : Budget r1449Packed 1449 r1449Den 2512 16 1 := by decide +kernel
private theorem r1449G158 : Budget r1449Packed 1449 r1449Den 2528 16 1 := by decide +kernel
private theorem r1449G159 : Budget r1449Packed 1449 r1449Den 2544 16 1 := by decide +kernel
private theorem r1449G160 : Budget r1449Packed 1449 r1449Den 2560 16 1 := by decide +kernel
private theorem r1449G161 : Budget r1449Packed 1449 r1449Den 2576 16 1 := by decide +kernel
private theorem r1449G162 : Budget r1449Packed 1449 r1449Den 2592 16 1 := by decide +kernel
private theorem r1449G163 : Budget r1449Packed 1449 r1449Den 2608 16 1 := by decide +kernel
private theorem r1449G164 : Budget r1449Packed 1449 r1449Den 2624 16 1 := by decide +kernel
private theorem r1449G165 : Budget r1449Packed 1449 r1449Den 2640 16 1 := by decide +kernel
private theorem r1449G166 : Budget r1449Packed 1449 r1449Den 2656 16 1 := by decide +kernel
private theorem r1449G167 : Budget r1449Packed 1449 r1449Den 2672 16 1 := by decide +kernel
private theorem r1449G168 : Budget r1449Packed 1449 r1449Den 2688 16 1 := by decide +kernel
private theorem r1449G169 : Budget r1449Packed 1449 r1449Den 2704 4 0 := by decide +kernel
private theorem r1449S2304N32 : Budget r1449Packed 1449 r1449Den 2304 32 2 := @join r1449Packed 1449 r1449Den 2304 16 16 1 1 r1449G144 r1449G145
private theorem r1449S2336N32 : Budget r1449Packed 1449 r1449Den 2336 32 2 := @join r1449Packed 1449 r1449Den 2336 16 16 1 1 r1449G146 r1449G147
private theorem r1449S2368N32 : Budget r1449Packed 1449 r1449Den 2368 32 2 := @join r1449Packed 1449 r1449Den 2368 16 16 1 1 r1449G148 r1449G149
private theorem r1449S2400N32 : Budget r1449Packed 1449 r1449Den 2400 32 2 := @join r1449Packed 1449 r1449Den 2400 16 16 1 1 r1449G150 r1449G151
private theorem r1449S2432N32 : Budget r1449Packed 1449 r1449Den 2432 32 2 := @join r1449Packed 1449 r1449Den 2432 16 16 1 1 r1449G152 r1449G153
private theorem r1449S2464N32 : Budget r1449Packed 1449 r1449Den 2464 32 2 := @join r1449Packed 1449 r1449Den 2464 16 16 1 1 r1449G154 r1449G155
private theorem r1449S2496N32 : Budget r1449Packed 1449 r1449Den 2496 32 2 := @join r1449Packed 1449 r1449Den 2496 16 16 1 1 r1449G156 r1449G157
private theorem r1449S2528N32 : Budget r1449Packed 1449 r1449Den 2528 32 2 := @join r1449Packed 1449 r1449Den 2528 16 16 1 1 r1449G158 r1449G159
private theorem r1449S2560N32 : Budget r1449Packed 1449 r1449Den 2560 32 2 := @join r1449Packed 1449 r1449Den 2560 16 16 1 1 r1449G160 r1449G161
private theorem r1449S2592N32 : Budget r1449Packed 1449 r1449Den 2592 32 2 := @join r1449Packed 1449 r1449Den 2592 16 16 1 1 r1449G162 r1449G163
private theorem r1449S2624N32 : Budget r1449Packed 1449 r1449Den 2624 32 2 := @join r1449Packed 1449 r1449Den 2624 16 16 1 1 r1449G164 r1449G165
private theorem r1449S2656N32 : Budget r1449Packed 1449 r1449Den 2656 32 2 := @join r1449Packed 1449 r1449Den 2656 16 16 1 1 r1449G166 r1449G167
private theorem r1449S2688N20 : Budget r1449Packed 1449 r1449Den 2688 20 1 := @join r1449Packed 1449 r1449Den 2688 16 4 1 0 r1449G168 r1449G169
private theorem r1449S2304N64 : Budget r1449Packed 1449 r1449Den 2304 64 4 := @join r1449Packed 1449 r1449Den 2304 32 32 2 2 r1449S2304N32 r1449S2336N32
private theorem r1449S2368N64 : Budget r1449Packed 1449 r1449Den 2368 64 4 := @join r1449Packed 1449 r1449Den 2368 32 32 2 2 r1449S2368N32 r1449S2400N32
private theorem r1449S2432N64 : Budget r1449Packed 1449 r1449Den 2432 64 4 := @join r1449Packed 1449 r1449Den 2432 32 32 2 2 r1449S2432N32 r1449S2464N32
private theorem r1449S2496N64 : Budget r1449Packed 1449 r1449Den 2496 64 4 := @join r1449Packed 1449 r1449Den 2496 32 32 2 2 r1449S2496N32 r1449S2528N32
private theorem r1449S2560N64 : Budget r1449Packed 1449 r1449Den 2560 64 4 := @join r1449Packed 1449 r1449Den 2560 32 32 2 2 r1449S2560N32 r1449S2592N32
private theorem r1449S2624N64 : Budget r1449Packed 1449 r1449Den 2624 64 4 := @join r1449Packed 1449 r1449Den 2624 32 32 2 2 r1449S2624N32 r1449S2656N32
private theorem r1449S2304N128 : Budget r1449Packed 1449 r1449Den 2304 128 8 := @join r1449Packed 1449 r1449Den 2304 64 64 4 4 r1449S2304N64 r1449S2368N64
private theorem r1449S2432N128 : Budget r1449Packed 1449 r1449Den 2432 128 8 := @join r1449Packed 1449 r1449Den 2432 64 64 4 4 r1449S2432N64 r1449S2496N64
private theorem r1449S2560N128 : Budget r1449Packed 1449 r1449Den 2560 128 8 := @join r1449Packed 1449 r1449Den 2560 64 64 4 4 r1449S2560N64 r1449S2624N64
private theorem r1449S2304N256 : Budget r1449Packed 1449 r1449Den 2304 256 16 := @join r1449Packed 1449 r1449Den 2304 128 128 8 8 r1449S2304N128 r1449S2432N128
private theorem r1449S2560N148 : Budget r1449Packed 1449 r1449Den 2560 148 9 := @join r1449Packed 1449 r1449Den 2560 128 20 8 1 r1449S2560N128 r1449S2688N20
private theorem r1449S2304N404 : Budget r1449Packed 1449 r1449Den 2304 404 25 := @join r1449Packed 1449 r1449Den 2304 256 148 16 9 r1449S2304N256 r1449S2560N148
theorem r1449Part3 : Budget r1449Packed 1449 r1449Den 2304 404 25 := r1449S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
