import Round2uBatch2393Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2393G144 : Budget r2393Packed 2393 r2393Den 2304 16 1 := by decide +kernel
private theorem r2393G145 : Budget r2393Packed 2393 r2393Den 2320 16 1 := by decide +kernel
private theorem r2393G146 : Budget r2393Packed 2393 r2393Den 2336 16 1 := by decide +kernel
private theorem r2393G147 : Budget r2393Packed 2393 r2393Den 2352 16 1 := by decide +kernel
private theorem r2393G148 : Budget r2393Packed 2393 r2393Den 2368 16 6 := by decide +kernel
private theorem r2393G149 : Budget r2393Packed 2393 r2393Den 2384 16 21 := by decide +kernel
private theorem r2393G150 : Budget r2393Packed 2393 r2393Den 2400 16 19 := by decide +kernel
private theorem r2393G151 : Budget r2393Packed 2393 r2393Den 2416 16 20 := by decide +kernel
private theorem r2393G152 : Budget r2393Packed 2393 r2393Den 2432 16 13 := by decide +kernel
private theorem r2393G153 : Budget r2393Packed 2393 r2393Den 2448 16 18 := by decide +kernel
private theorem r2393G154 : Budget r2393Packed 2393 r2393Den 2464 16 19 := by decide +kernel
private theorem r2393G155 : Budget r2393Packed 2393 r2393Den 2480 16 19 := by decide +kernel
private theorem r2393G156 : Budget r2393Packed 2393 r2393Den 2496 16 14 := by decide +kernel
private theorem r2393G157 : Budget r2393Packed 2393 r2393Den 2512 16 18 := by decide +kernel
private theorem r2393G158 : Budget r2393Packed 2393 r2393Den 2528 16 17 := by decide +kernel
private theorem r2393G159 : Budget r2393Packed 2393 r2393Den 2544 16 43 := by decide +kernel
private theorem r2393G160 : Budget r2393Packed 2393 r2393Den 2560 16 32 := by decide +kernel
private theorem r2393G161 : Budget r2393Packed 2393 r2393Den 2576 16 35 := by decide +kernel
private theorem r2393G162 : Budget r2393Packed 2393 r2393Den 2592 16 53 := by decide +kernel
private theorem r2393G163 : Budget r2393Packed 2393 r2393Den 2608 16 69 := by decide +kernel
private theorem r2393G164 : Budget r2393Packed 2393 r2393Den 2624 16 115 := by decide +kernel
private theorem r2393G165 : Budget r2393Packed 2393 r2393Den 2640 16 98 := by decide +kernel
private theorem r2393G166 : Budget r2393Packed 2393 r2393Den 2656 16 150 := by decide +kernel
private theorem r2393G167 : Budget r2393Packed 2393 r2393Den 2672 16 120 := by decide +kernel
private theorem r2393G168 : Budget r2393Packed 2393 r2393Den 2688 16 3 := by decide +kernel
private theorem r2393G169 : Budget r2393Packed 2393 r2393Den 2704 4 0 := by decide +kernel
private theorem r2393S2304N32 : Budget r2393Packed 2393 r2393Den 2304 32 2 := @join r2393Packed 2393 r2393Den 2304 16 16 1 1 r2393G144 r2393G145
private theorem r2393S2336N32 : Budget r2393Packed 2393 r2393Den 2336 32 2 := @join r2393Packed 2393 r2393Den 2336 16 16 1 1 r2393G146 r2393G147
private theorem r2393S2368N32 : Budget r2393Packed 2393 r2393Den 2368 32 27 := @join r2393Packed 2393 r2393Den 2368 16 16 6 21 r2393G148 r2393G149
private theorem r2393S2400N32 : Budget r2393Packed 2393 r2393Den 2400 32 39 := @join r2393Packed 2393 r2393Den 2400 16 16 19 20 r2393G150 r2393G151
private theorem r2393S2432N32 : Budget r2393Packed 2393 r2393Den 2432 32 31 := @join r2393Packed 2393 r2393Den 2432 16 16 13 18 r2393G152 r2393G153
private theorem r2393S2464N32 : Budget r2393Packed 2393 r2393Den 2464 32 38 := @join r2393Packed 2393 r2393Den 2464 16 16 19 19 r2393G154 r2393G155
private theorem r2393S2496N32 : Budget r2393Packed 2393 r2393Den 2496 32 32 := @join r2393Packed 2393 r2393Den 2496 16 16 14 18 r2393G156 r2393G157
private theorem r2393S2528N32 : Budget r2393Packed 2393 r2393Den 2528 32 60 := @join r2393Packed 2393 r2393Den 2528 16 16 17 43 r2393G158 r2393G159
private theorem r2393S2560N32 : Budget r2393Packed 2393 r2393Den 2560 32 67 := @join r2393Packed 2393 r2393Den 2560 16 16 32 35 r2393G160 r2393G161
private theorem r2393S2592N32 : Budget r2393Packed 2393 r2393Den 2592 32 122 := @join r2393Packed 2393 r2393Den 2592 16 16 53 69 r2393G162 r2393G163
private theorem r2393S2624N32 : Budget r2393Packed 2393 r2393Den 2624 32 213 := @join r2393Packed 2393 r2393Den 2624 16 16 115 98 r2393G164 r2393G165
private theorem r2393S2656N32 : Budget r2393Packed 2393 r2393Den 2656 32 270 := @join r2393Packed 2393 r2393Den 2656 16 16 150 120 r2393G166 r2393G167
private theorem r2393S2688N20 : Budget r2393Packed 2393 r2393Den 2688 20 3 := @join r2393Packed 2393 r2393Den 2688 16 4 3 0 r2393G168 r2393G169
private theorem r2393S2304N64 : Budget r2393Packed 2393 r2393Den 2304 64 4 := @join r2393Packed 2393 r2393Den 2304 32 32 2 2 r2393S2304N32 r2393S2336N32
private theorem r2393S2368N64 : Budget r2393Packed 2393 r2393Den 2368 64 66 := @join r2393Packed 2393 r2393Den 2368 32 32 27 39 r2393S2368N32 r2393S2400N32
private theorem r2393S2432N64 : Budget r2393Packed 2393 r2393Den 2432 64 69 := @join r2393Packed 2393 r2393Den 2432 32 32 31 38 r2393S2432N32 r2393S2464N32
private theorem r2393S2496N64 : Budget r2393Packed 2393 r2393Den 2496 64 92 := @join r2393Packed 2393 r2393Den 2496 32 32 32 60 r2393S2496N32 r2393S2528N32
private theorem r2393S2560N64 : Budget r2393Packed 2393 r2393Den 2560 64 189 := @join r2393Packed 2393 r2393Den 2560 32 32 67 122 r2393S2560N32 r2393S2592N32
private theorem r2393S2624N64 : Budget r2393Packed 2393 r2393Den 2624 64 483 := @join r2393Packed 2393 r2393Den 2624 32 32 213 270 r2393S2624N32 r2393S2656N32
private theorem r2393S2304N128 : Budget r2393Packed 2393 r2393Den 2304 128 70 := @join r2393Packed 2393 r2393Den 2304 64 64 4 66 r2393S2304N64 r2393S2368N64
private theorem r2393S2432N128 : Budget r2393Packed 2393 r2393Den 2432 128 161 := @join r2393Packed 2393 r2393Den 2432 64 64 69 92 r2393S2432N64 r2393S2496N64
private theorem r2393S2560N128 : Budget r2393Packed 2393 r2393Den 2560 128 672 := @join r2393Packed 2393 r2393Den 2560 64 64 189 483 r2393S2560N64 r2393S2624N64
private theorem r2393S2304N256 : Budget r2393Packed 2393 r2393Den 2304 256 231 := @join r2393Packed 2393 r2393Den 2304 128 128 70 161 r2393S2304N128 r2393S2432N128
private theorem r2393S2560N148 : Budget r2393Packed 2393 r2393Den 2560 148 675 := @join r2393Packed 2393 r2393Den 2560 128 20 672 3 r2393S2560N128 r2393S2688N20
private theorem r2393S2304N404 : Budget r2393Packed 2393 r2393Den 2304 404 906 := @join r2393Packed 2393 r2393Den 2304 256 148 231 675 r2393S2304N256 r2393S2560N148
theorem r2393Part3 : Budget r2393Packed 2393 r2393Den 2304 404 906 := r2393S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
