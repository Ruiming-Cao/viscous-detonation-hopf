import Round2uBatch2501Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2501G144 : Budget r2501Packed 2501 r2501Den 2304 16 1 := by decide +kernel
private theorem r2501G145 : Budget r2501Packed 2501 r2501Den 2320 16 1 := by decide +kernel
private theorem r2501G146 : Budget r2501Packed 2501 r2501Den 2336 16 1 := by decide +kernel
private theorem r2501G147 : Budget r2501Packed 2501 r2501Den 2352 16 1 := by decide +kernel
private theorem r2501G148 : Budget r2501Packed 2501 r2501Den 2368 16 1 := by decide +kernel
private theorem r2501G149 : Budget r2501Packed 2501 r2501Den 2384 16 172 := by decide +kernel
private theorem r2501G150 : Budget r2501Packed 2501 r2501Den 2400 16 140 := by decide +kernel
private theorem r2501G151 : Budget r2501Packed 2501 r2501Den 2416 16 79 := by decide +kernel
private theorem r2501G152 : Budget r2501Packed 2501 r2501Den 2432 16 92 := by decide +kernel
private theorem r2501G153 : Budget r2501Packed 2501 r2501Den 2448 16 62 := by decide +kernel
private theorem r2501G154 : Budget r2501Packed 2501 r2501Den 2464 16 39 := by decide +kernel
private theorem r2501G155 : Budget r2501Packed 2501 r2501Den 2480 16 45 := by decide +kernel
private theorem r2501G156 : Budget r2501Packed 2501 r2501Den 2496 16 81 := by decide +kernel
private theorem r2501G157 : Budget r2501Packed 2501 r2501Den 2512 16 53 := by decide +kernel
private theorem r2501G158 : Budget r2501Packed 2501 r2501Den 2528 16 86 := by decide +kernel
private theorem r2501G159 : Budget r2501Packed 2501 r2501Den 2544 16 61 := by decide +kernel
private theorem r2501G160 : Budget r2501Packed 2501 r2501Den 2560 16 180 := by decide +kernel
private theorem r2501G161 : Budget r2501Packed 2501 r2501Den 2576 16 137 := by decide +kernel
private theorem r2501G162 : Budget r2501Packed 2501 r2501Den 2592 16 248 := by decide +kernel
private theorem r2501G163 : Budget r2501Packed 2501 r2501Den 2608 16 368 := by decide +kernel
private theorem r2501G164 : Budget r2501Packed 2501 r2501Den 2624 16 316 := by decide +kernel
private theorem r2501G165 : Budget r2501Packed 2501 r2501Den 2640 16 674 := by decide +kernel
private theorem r2501G166 : Budget r2501Packed 2501 r2501Den 2656 16 393 := by decide +kernel
private theorem r2501G167 : Budget r2501Packed 2501 r2501Den 2672 16 503 := by decide +kernel
private theorem r2501G168 : Budget r2501Packed 2501 r2501Den 2688 16 16 := by decide +kernel
private theorem r2501G169 : Budget r2501Packed 2501 r2501Den 2704 4 0 := by decide +kernel
private theorem r2501S2304N32 : Budget r2501Packed 2501 r2501Den 2304 32 2 := @join r2501Packed 2501 r2501Den 2304 16 16 1 1 r2501G144 r2501G145
private theorem r2501S2336N32 : Budget r2501Packed 2501 r2501Den 2336 32 2 := @join r2501Packed 2501 r2501Den 2336 16 16 1 1 r2501G146 r2501G147
private theorem r2501S2368N32 : Budget r2501Packed 2501 r2501Den 2368 32 173 := @join r2501Packed 2501 r2501Den 2368 16 16 1 172 r2501G148 r2501G149
private theorem r2501S2400N32 : Budget r2501Packed 2501 r2501Den 2400 32 219 := @join r2501Packed 2501 r2501Den 2400 16 16 140 79 r2501G150 r2501G151
private theorem r2501S2432N32 : Budget r2501Packed 2501 r2501Den 2432 32 154 := @join r2501Packed 2501 r2501Den 2432 16 16 92 62 r2501G152 r2501G153
private theorem r2501S2464N32 : Budget r2501Packed 2501 r2501Den 2464 32 84 := @join r2501Packed 2501 r2501Den 2464 16 16 39 45 r2501G154 r2501G155
private theorem r2501S2496N32 : Budget r2501Packed 2501 r2501Den 2496 32 134 := @join r2501Packed 2501 r2501Den 2496 16 16 81 53 r2501G156 r2501G157
private theorem r2501S2528N32 : Budget r2501Packed 2501 r2501Den 2528 32 147 := @join r2501Packed 2501 r2501Den 2528 16 16 86 61 r2501G158 r2501G159
private theorem r2501S2560N32 : Budget r2501Packed 2501 r2501Den 2560 32 317 := @join r2501Packed 2501 r2501Den 2560 16 16 180 137 r2501G160 r2501G161
private theorem r2501S2592N32 : Budget r2501Packed 2501 r2501Den 2592 32 616 := @join r2501Packed 2501 r2501Den 2592 16 16 248 368 r2501G162 r2501G163
private theorem r2501S2624N32 : Budget r2501Packed 2501 r2501Den 2624 32 990 := @join r2501Packed 2501 r2501Den 2624 16 16 316 674 r2501G164 r2501G165
private theorem r2501S2656N32 : Budget r2501Packed 2501 r2501Den 2656 32 896 := @join r2501Packed 2501 r2501Den 2656 16 16 393 503 r2501G166 r2501G167
private theorem r2501S2688N20 : Budget r2501Packed 2501 r2501Den 2688 20 16 := @join r2501Packed 2501 r2501Den 2688 16 4 16 0 r2501G168 r2501G169
private theorem r2501S2304N64 : Budget r2501Packed 2501 r2501Den 2304 64 4 := @join r2501Packed 2501 r2501Den 2304 32 32 2 2 r2501S2304N32 r2501S2336N32
private theorem r2501S2368N64 : Budget r2501Packed 2501 r2501Den 2368 64 392 := @join r2501Packed 2501 r2501Den 2368 32 32 173 219 r2501S2368N32 r2501S2400N32
private theorem r2501S2432N64 : Budget r2501Packed 2501 r2501Den 2432 64 238 := @join r2501Packed 2501 r2501Den 2432 32 32 154 84 r2501S2432N32 r2501S2464N32
private theorem r2501S2496N64 : Budget r2501Packed 2501 r2501Den 2496 64 281 := @join r2501Packed 2501 r2501Den 2496 32 32 134 147 r2501S2496N32 r2501S2528N32
private theorem r2501S2560N64 : Budget r2501Packed 2501 r2501Den 2560 64 933 := @join r2501Packed 2501 r2501Den 2560 32 32 317 616 r2501S2560N32 r2501S2592N32
private theorem r2501S2624N64 : Budget r2501Packed 2501 r2501Den 2624 64 1886 := @join r2501Packed 2501 r2501Den 2624 32 32 990 896 r2501S2624N32 r2501S2656N32
private theorem r2501S2304N128 : Budget r2501Packed 2501 r2501Den 2304 128 396 := @join r2501Packed 2501 r2501Den 2304 64 64 4 392 r2501S2304N64 r2501S2368N64
private theorem r2501S2432N128 : Budget r2501Packed 2501 r2501Den 2432 128 519 := @join r2501Packed 2501 r2501Den 2432 64 64 238 281 r2501S2432N64 r2501S2496N64
private theorem r2501S2560N128 : Budget r2501Packed 2501 r2501Den 2560 128 2819 := @join r2501Packed 2501 r2501Den 2560 64 64 933 1886 r2501S2560N64 r2501S2624N64
private theorem r2501S2304N256 : Budget r2501Packed 2501 r2501Den 2304 256 915 := @join r2501Packed 2501 r2501Den 2304 128 128 396 519 r2501S2304N128 r2501S2432N128
private theorem r2501S2560N148 : Budget r2501Packed 2501 r2501Den 2560 148 2835 := @join r2501Packed 2501 r2501Den 2560 128 20 2819 16 r2501S2560N128 r2501S2688N20
private theorem r2501S2304N404 : Budget r2501Packed 2501 r2501Den 2304 404 3750 := @join r2501Packed 2501 r2501Den 2304 256 148 915 2835 r2501S2304N256 r2501S2560N148
theorem r2501Part3 : Budget r2501Packed 2501 r2501Den 2304 404 3750 := r2501S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
