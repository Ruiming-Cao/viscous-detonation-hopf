import Round2uBatch2370Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2370G144 : Budget r2370Packed 2370 r2370Den 2304 16 1 := by decide +kernel
private theorem r2370G145 : Budget r2370Packed 2370 r2370Den 2320 16 1 := by decide +kernel
private theorem r2370G146 : Budget r2370Packed 2370 r2370Den 2336 16 4 := by decide +kernel
private theorem r2370G147 : Budget r2370Packed 2370 r2370Den 2352 16 30 := by decide +kernel
private theorem r2370G148 : Budget r2370Packed 2370 r2370Den 2368 16 51 := by decide +kernel
private theorem r2370G149 : Budget r2370Packed 2370 r2370Den 2384 16 14 := by decide +kernel
private theorem r2370G150 : Budget r2370Packed 2370 r2370Den 2400 16 28 := by decide +kernel
private theorem r2370G151 : Budget r2370Packed 2370 r2370Den 2416 16 18 := by decide +kernel
private theorem r2370G152 : Budget r2370Packed 2370 r2370Den 2432 16 25 := by decide +kernel
private theorem r2370G153 : Budget r2370Packed 2370 r2370Den 2448 16 16 := by decide +kernel
private theorem r2370G154 : Budget r2370Packed 2370 r2370Den 2464 16 12 := by decide +kernel
private theorem r2370G155 : Budget r2370Packed 2370 r2370Den 2480 16 10 := by decide +kernel
private theorem r2370G156 : Budget r2370Packed 2370 r2370Den 2496 16 18 := by decide +kernel
private theorem r2370G157 : Budget r2370Packed 2370 r2370Den 2512 16 11 := by decide +kernel
private theorem r2370G158 : Budget r2370Packed 2370 r2370Den 2528 16 19 := by decide +kernel
private theorem r2370G159 : Budget r2370Packed 2370 r2370Den 2544 16 27 := by decide +kernel
private theorem r2370G160 : Budget r2370Packed 2370 r2370Den 2560 16 29 := by decide +kernel
private theorem r2370G161 : Budget r2370Packed 2370 r2370Den 2576 16 36 := by decide +kernel
private theorem r2370G162 : Budget r2370Packed 2370 r2370Den 2592 16 37 := by decide +kernel
private theorem r2370G163 : Budget r2370Packed 2370 r2370Den 2608 16 65 := by decide +kernel
private theorem r2370G164 : Budget r2370Packed 2370 r2370Den 2624 16 77 := by decide +kernel
private theorem r2370G165 : Budget r2370Packed 2370 r2370Den 2640 16 96 := by decide +kernel
private theorem r2370G166 : Budget r2370Packed 2370 r2370Den 2656 16 165 := by decide +kernel
private theorem r2370G167 : Budget r2370Packed 2370 r2370Den 2672 16 122 := by decide +kernel
private theorem r2370G168 : Budget r2370Packed 2370 r2370Den 2688 16 4 := by decide +kernel
private theorem r2370G169 : Budget r2370Packed 2370 r2370Den 2704 4 0 := by decide +kernel
private theorem r2370S2304N32 : Budget r2370Packed 2370 r2370Den 2304 32 2 := @join r2370Packed 2370 r2370Den 2304 16 16 1 1 r2370G144 r2370G145
private theorem r2370S2336N32 : Budget r2370Packed 2370 r2370Den 2336 32 34 := @join r2370Packed 2370 r2370Den 2336 16 16 4 30 r2370G146 r2370G147
private theorem r2370S2368N32 : Budget r2370Packed 2370 r2370Den 2368 32 65 := @join r2370Packed 2370 r2370Den 2368 16 16 51 14 r2370G148 r2370G149
private theorem r2370S2400N32 : Budget r2370Packed 2370 r2370Den 2400 32 46 := @join r2370Packed 2370 r2370Den 2400 16 16 28 18 r2370G150 r2370G151
private theorem r2370S2432N32 : Budget r2370Packed 2370 r2370Den 2432 32 41 := @join r2370Packed 2370 r2370Den 2432 16 16 25 16 r2370G152 r2370G153
private theorem r2370S2464N32 : Budget r2370Packed 2370 r2370Den 2464 32 22 := @join r2370Packed 2370 r2370Den 2464 16 16 12 10 r2370G154 r2370G155
private theorem r2370S2496N32 : Budget r2370Packed 2370 r2370Den 2496 32 29 := @join r2370Packed 2370 r2370Den 2496 16 16 18 11 r2370G156 r2370G157
private theorem r2370S2528N32 : Budget r2370Packed 2370 r2370Den 2528 32 46 := @join r2370Packed 2370 r2370Den 2528 16 16 19 27 r2370G158 r2370G159
private theorem r2370S2560N32 : Budget r2370Packed 2370 r2370Den 2560 32 65 := @join r2370Packed 2370 r2370Den 2560 16 16 29 36 r2370G160 r2370G161
private theorem r2370S2592N32 : Budget r2370Packed 2370 r2370Den 2592 32 102 := @join r2370Packed 2370 r2370Den 2592 16 16 37 65 r2370G162 r2370G163
private theorem r2370S2624N32 : Budget r2370Packed 2370 r2370Den 2624 32 173 := @join r2370Packed 2370 r2370Den 2624 16 16 77 96 r2370G164 r2370G165
private theorem r2370S2656N32 : Budget r2370Packed 2370 r2370Den 2656 32 287 := @join r2370Packed 2370 r2370Den 2656 16 16 165 122 r2370G166 r2370G167
private theorem r2370S2688N20 : Budget r2370Packed 2370 r2370Den 2688 20 4 := @join r2370Packed 2370 r2370Den 2688 16 4 4 0 r2370G168 r2370G169
private theorem r2370S2304N64 : Budget r2370Packed 2370 r2370Den 2304 64 36 := @join r2370Packed 2370 r2370Den 2304 32 32 2 34 r2370S2304N32 r2370S2336N32
private theorem r2370S2368N64 : Budget r2370Packed 2370 r2370Den 2368 64 111 := @join r2370Packed 2370 r2370Den 2368 32 32 65 46 r2370S2368N32 r2370S2400N32
private theorem r2370S2432N64 : Budget r2370Packed 2370 r2370Den 2432 64 63 := @join r2370Packed 2370 r2370Den 2432 32 32 41 22 r2370S2432N32 r2370S2464N32
private theorem r2370S2496N64 : Budget r2370Packed 2370 r2370Den 2496 64 75 := @join r2370Packed 2370 r2370Den 2496 32 32 29 46 r2370S2496N32 r2370S2528N32
private theorem r2370S2560N64 : Budget r2370Packed 2370 r2370Den 2560 64 167 := @join r2370Packed 2370 r2370Den 2560 32 32 65 102 r2370S2560N32 r2370S2592N32
private theorem r2370S2624N64 : Budget r2370Packed 2370 r2370Den 2624 64 460 := @join r2370Packed 2370 r2370Den 2624 32 32 173 287 r2370S2624N32 r2370S2656N32
private theorem r2370S2304N128 : Budget r2370Packed 2370 r2370Den 2304 128 147 := @join r2370Packed 2370 r2370Den 2304 64 64 36 111 r2370S2304N64 r2370S2368N64
private theorem r2370S2432N128 : Budget r2370Packed 2370 r2370Den 2432 128 138 := @join r2370Packed 2370 r2370Den 2432 64 64 63 75 r2370S2432N64 r2370S2496N64
private theorem r2370S2560N128 : Budget r2370Packed 2370 r2370Den 2560 128 627 := @join r2370Packed 2370 r2370Den 2560 64 64 167 460 r2370S2560N64 r2370S2624N64
private theorem r2370S2304N256 : Budget r2370Packed 2370 r2370Den 2304 256 285 := @join r2370Packed 2370 r2370Den 2304 128 128 147 138 r2370S2304N128 r2370S2432N128
private theorem r2370S2560N148 : Budget r2370Packed 2370 r2370Den 2560 148 631 := @join r2370Packed 2370 r2370Den 2560 128 20 627 4 r2370S2560N128 r2370S2688N20
private theorem r2370S2304N404 : Budget r2370Packed 2370 r2370Den 2304 404 916 := @join r2370Packed 2370 r2370Den 2304 256 148 285 631 r2370S2304N256 r2370S2560N148
theorem r2370Part3 : Budget r2370Packed 2370 r2370Den 2304 404 916 := r2370S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
