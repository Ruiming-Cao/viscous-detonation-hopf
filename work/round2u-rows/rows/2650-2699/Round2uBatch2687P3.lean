import Round2uBatch2687Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2687G144 : Budget r2687Packed 2687 r2687Den 2304 16 1 := by decide +kernel
private theorem r2687G145 : Budget r2687Packed 2687 r2687Den 2320 16 1 := by decide +kernel
private theorem r2687G146 : Budget r2687Packed 2687 r2687Den 2336 16 1 := by decide +kernel
private theorem r2687G147 : Budget r2687Packed 2687 r2687Den 2352 16 1 := by decide +kernel
private theorem r2687G148 : Budget r2687Packed 2687 r2687Den 2368 16 1 := by decide +kernel
private theorem r2687G149 : Budget r2687Packed 2687 r2687Den 2384 16 24 := by decide +kernel
private theorem r2687G150 : Budget r2687Packed 2687 r2687Den 2400 16 19 := by decide +kernel
private theorem r2687G151 : Budget r2687Packed 2687 r2687Den 2416 16 10 := by decide +kernel
private theorem r2687G152 : Budget r2687Packed 2687 r2687Den 2432 16 16 := by decide +kernel
private theorem r2687G153 : Budget r2687Packed 2687 r2687Den 2448 16 11 := by decide +kernel
private theorem r2687G154 : Budget r2687Packed 2687 r2687Den 2464 16 9 := by decide +kernel
private theorem r2687G155 : Budget r2687Packed 2687 r2687Den 2480 16 8 := by decide +kernel
private theorem r2687G156 : Budget r2687Packed 2687 r2687Den 2496 16 5 := by decide +kernel
private theorem r2687G157 : Budget r2687Packed 2687 r2687Den 2512 16 13 := by decide +kernel
private theorem r2687G158 : Budget r2687Packed 2687 r2687Den 2528 16 9 := by decide +kernel
private theorem r2687G159 : Budget r2687Packed 2687 r2687Den 2544 16 18 := by decide +kernel
private theorem r2687G160 : Budget r2687Packed 2687 r2687Den 2560 16 28 := by decide +kernel
private theorem r2687G161 : Budget r2687Packed 2687 r2687Den 2576 16 28 := by decide +kernel
private theorem r2687G162 : Budget r2687Packed 2687 r2687Den 2592 16 51 := by decide +kernel
private theorem r2687G163 : Budget r2687Packed 2687 r2687Den 2608 16 65 := by decide +kernel
private theorem r2687G164 : Budget r2687Packed 2687 r2687Den 2624 16 79 := by decide +kernel
private theorem r2687G165 : Budget r2687Packed 2687 r2687Den 2640 16 236 := by decide +kernel
private theorem r2687G166 : Budget r2687Packed 2687 r2687Den 2656 16 157 := by decide +kernel
private theorem r2687G167 : Budget r2687Packed 2687 r2687Den 2672 16 178 := by decide +kernel
private theorem r2687G168 : Budget r2687Packed 2687 r2687Den 2688 16 2 := by decide +kernel
private theorem r2687G169 : Budget r2687Packed 2687 r2687Den 2704 4 0 := by decide +kernel
private theorem r2687S2304N32 : Budget r2687Packed 2687 r2687Den 2304 32 2 := @join r2687Packed 2687 r2687Den 2304 16 16 1 1 r2687G144 r2687G145
private theorem r2687S2336N32 : Budget r2687Packed 2687 r2687Den 2336 32 2 := @join r2687Packed 2687 r2687Den 2336 16 16 1 1 r2687G146 r2687G147
private theorem r2687S2368N32 : Budget r2687Packed 2687 r2687Den 2368 32 25 := @join r2687Packed 2687 r2687Den 2368 16 16 1 24 r2687G148 r2687G149
private theorem r2687S2400N32 : Budget r2687Packed 2687 r2687Den 2400 32 29 := @join r2687Packed 2687 r2687Den 2400 16 16 19 10 r2687G150 r2687G151
private theorem r2687S2432N32 : Budget r2687Packed 2687 r2687Den 2432 32 27 := @join r2687Packed 2687 r2687Den 2432 16 16 16 11 r2687G152 r2687G153
private theorem r2687S2464N32 : Budget r2687Packed 2687 r2687Den 2464 32 17 := @join r2687Packed 2687 r2687Den 2464 16 16 9 8 r2687G154 r2687G155
private theorem r2687S2496N32 : Budget r2687Packed 2687 r2687Den 2496 32 18 := @join r2687Packed 2687 r2687Den 2496 16 16 5 13 r2687G156 r2687G157
private theorem r2687S2528N32 : Budget r2687Packed 2687 r2687Den 2528 32 27 := @join r2687Packed 2687 r2687Den 2528 16 16 9 18 r2687G158 r2687G159
private theorem r2687S2560N32 : Budget r2687Packed 2687 r2687Den 2560 32 56 := @join r2687Packed 2687 r2687Den 2560 16 16 28 28 r2687G160 r2687G161
private theorem r2687S2592N32 : Budget r2687Packed 2687 r2687Den 2592 32 116 := @join r2687Packed 2687 r2687Den 2592 16 16 51 65 r2687G162 r2687G163
private theorem r2687S2624N32 : Budget r2687Packed 2687 r2687Den 2624 32 315 := @join r2687Packed 2687 r2687Den 2624 16 16 79 236 r2687G164 r2687G165
private theorem r2687S2656N32 : Budget r2687Packed 2687 r2687Den 2656 32 335 := @join r2687Packed 2687 r2687Den 2656 16 16 157 178 r2687G166 r2687G167
private theorem r2687S2688N20 : Budget r2687Packed 2687 r2687Den 2688 20 2 := @join r2687Packed 2687 r2687Den 2688 16 4 2 0 r2687G168 r2687G169
private theorem r2687S2304N64 : Budget r2687Packed 2687 r2687Den 2304 64 4 := @join r2687Packed 2687 r2687Den 2304 32 32 2 2 r2687S2304N32 r2687S2336N32
private theorem r2687S2368N64 : Budget r2687Packed 2687 r2687Den 2368 64 54 := @join r2687Packed 2687 r2687Den 2368 32 32 25 29 r2687S2368N32 r2687S2400N32
private theorem r2687S2432N64 : Budget r2687Packed 2687 r2687Den 2432 64 44 := @join r2687Packed 2687 r2687Den 2432 32 32 27 17 r2687S2432N32 r2687S2464N32
private theorem r2687S2496N64 : Budget r2687Packed 2687 r2687Den 2496 64 45 := @join r2687Packed 2687 r2687Den 2496 32 32 18 27 r2687S2496N32 r2687S2528N32
private theorem r2687S2560N64 : Budget r2687Packed 2687 r2687Den 2560 64 172 := @join r2687Packed 2687 r2687Den 2560 32 32 56 116 r2687S2560N32 r2687S2592N32
private theorem r2687S2624N64 : Budget r2687Packed 2687 r2687Den 2624 64 650 := @join r2687Packed 2687 r2687Den 2624 32 32 315 335 r2687S2624N32 r2687S2656N32
private theorem r2687S2304N128 : Budget r2687Packed 2687 r2687Den 2304 128 58 := @join r2687Packed 2687 r2687Den 2304 64 64 4 54 r2687S2304N64 r2687S2368N64
private theorem r2687S2432N128 : Budget r2687Packed 2687 r2687Den 2432 128 89 := @join r2687Packed 2687 r2687Den 2432 64 64 44 45 r2687S2432N64 r2687S2496N64
private theorem r2687S2560N128 : Budget r2687Packed 2687 r2687Den 2560 128 822 := @join r2687Packed 2687 r2687Den 2560 64 64 172 650 r2687S2560N64 r2687S2624N64
private theorem r2687S2304N256 : Budget r2687Packed 2687 r2687Den 2304 256 147 := @join r2687Packed 2687 r2687Den 2304 128 128 58 89 r2687S2304N128 r2687S2432N128
private theorem r2687S2560N148 : Budget r2687Packed 2687 r2687Den 2560 148 824 := @join r2687Packed 2687 r2687Den 2560 128 20 822 2 r2687S2560N128 r2687S2688N20
private theorem r2687S2304N404 : Budget r2687Packed 2687 r2687Den 2304 404 971 := @join r2687Packed 2687 r2687Den 2304 256 148 147 824 r2687S2304N256 r2687S2560N148
theorem r2687Part3 : Budget r2687Packed 2687 r2687Den 2304 404 971 := r2687S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
