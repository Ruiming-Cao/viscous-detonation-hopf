import Round2uBatch2094Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2094G144 : Budget r2094Packed 2094 r2094Den 2304 16 2 := by decide +kernel
private theorem r2094G145 : Budget r2094Packed 2094 r2094Den 2320 16 1 := by decide +kernel
private theorem r2094G146 : Budget r2094Packed 2094 r2094Den 2336 16 1 := by decide +kernel
private theorem r2094G147 : Budget r2094Packed 2094 r2094Den 2352 16 1 := by decide +kernel
private theorem r2094G148 : Budget r2094Packed 2094 r2094Den 2368 16 1 := by decide +kernel
private theorem r2094G149 : Budget r2094Packed 2094 r2094Den 2384 16 1 := by decide +kernel
private theorem r2094G150 : Budget r2094Packed 2094 r2094Den 2400 16 1 := by decide +kernel
private theorem r2094G151 : Budget r2094Packed 2094 r2094Den 2416 16 1 := by decide +kernel
private theorem r2094G152 : Budget r2094Packed 2094 r2094Den 2432 16 1 := by decide +kernel
private theorem r2094G153 : Budget r2094Packed 2094 r2094Den 2448 16 1 := by decide +kernel
private theorem r2094G154 : Budget r2094Packed 2094 r2094Den 2464 16 1 := by decide +kernel
private theorem r2094G155 : Budget r2094Packed 2094 r2094Den 2480 16 1 := by decide +kernel
private theorem r2094G156 : Budget r2094Packed 2094 r2094Den 2496 16 1 := by decide +kernel
private theorem r2094G157 : Budget r2094Packed 2094 r2094Den 2512 16 1 := by decide +kernel
private theorem r2094G158 : Budget r2094Packed 2094 r2094Den 2528 16 1 := by decide +kernel
private theorem r2094G159 : Budget r2094Packed 2094 r2094Den 2544 16 1 := by decide +kernel
private theorem r2094G160 : Budget r2094Packed 2094 r2094Den 2560 16 1 := by decide +kernel
private theorem r2094G161 : Budget r2094Packed 2094 r2094Den 2576 16 1 := by decide +kernel
private theorem r2094G162 : Budget r2094Packed 2094 r2094Den 2592 16 1 := by decide +kernel
private theorem r2094G163 : Budget r2094Packed 2094 r2094Den 2608 16 1 := by decide +kernel
private theorem r2094G164 : Budget r2094Packed 2094 r2094Den 2624 16 1 := by decide +kernel
private theorem r2094G165 : Budget r2094Packed 2094 r2094Den 2640 16 1 := by decide +kernel
private theorem r2094G166 : Budget r2094Packed 2094 r2094Den 2656 16 1 := by decide +kernel
private theorem r2094G167 : Budget r2094Packed 2094 r2094Den 2672 16 1 := by decide +kernel
private theorem r2094G168 : Budget r2094Packed 2094 r2094Den 2688 16 1 := by decide +kernel
private theorem r2094G169 : Budget r2094Packed 2094 r2094Den 2704 4 0 := by decide +kernel
private theorem r2094S2304N32 : Budget r2094Packed 2094 r2094Den 2304 32 3 := @join r2094Packed 2094 r2094Den 2304 16 16 2 1 r2094G144 r2094G145
private theorem r2094S2336N32 : Budget r2094Packed 2094 r2094Den 2336 32 2 := @join r2094Packed 2094 r2094Den 2336 16 16 1 1 r2094G146 r2094G147
private theorem r2094S2368N32 : Budget r2094Packed 2094 r2094Den 2368 32 2 := @join r2094Packed 2094 r2094Den 2368 16 16 1 1 r2094G148 r2094G149
private theorem r2094S2400N32 : Budget r2094Packed 2094 r2094Den 2400 32 2 := @join r2094Packed 2094 r2094Den 2400 16 16 1 1 r2094G150 r2094G151
private theorem r2094S2432N32 : Budget r2094Packed 2094 r2094Den 2432 32 2 := @join r2094Packed 2094 r2094Den 2432 16 16 1 1 r2094G152 r2094G153
private theorem r2094S2464N32 : Budget r2094Packed 2094 r2094Den 2464 32 2 := @join r2094Packed 2094 r2094Den 2464 16 16 1 1 r2094G154 r2094G155
private theorem r2094S2496N32 : Budget r2094Packed 2094 r2094Den 2496 32 2 := @join r2094Packed 2094 r2094Den 2496 16 16 1 1 r2094G156 r2094G157
private theorem r2094S2528N32 : Budget r2094Packed 2094 r2094Den 2528 32 2 := @join r2094Packed 2094 r2094Den 2528 16 16 1 1 r2094G158 r2094G159
private theorem r2094S2560N32 : Budget r2094Packed 2094 r2094Den 2560 32 2 := @join r2094Packed 2094 r2094Den 2560 16 16 1 1 r2094G160 r2094G161
private theorem r2094S2592N32 : Budget r2094Packed 2094 r2094Den 2592 32 2 := @join r2094Packed 2094 r2094Den 2592 16 16 1 1 r2094G162 r2094G163
private theorem r2094S2624N32 : Budget r2094Packed 2094 r2094Den 2624 32 2 := @join r2094Packed 2094 r2094Den 2624 16 16 1 1 r2094G164 r2094G165
private theorem r2094S2656N32 : Budget r2094Packed 2094 r2094Den 2656 32 2 := @join r2094Packed 2094 r2094Den 2656 16 16 1 1 r2094G166 r2094G167
private theorem r2094S2688N20 : Budget r2094Packed 2094 r2094Den 2688 20 1 := @join r2094Packed 2094 r2094Den 2688 16 4 1 0 r2094G168 r2094G169
private theorem r2094S2304N64 : Budget r2094Packed 2094 r2094Den 2304 64 5 := @join r2094Packed 2094 r2094Den 2304 32 32 3 2 r2094S2304N32 r2094S2336N32
private theorem r2094S2368N64 : Budget r2094Packed 2094 r2094Den 2368 64 4 := @join r2094Packed 2094 r2094Den 2368 32 32 2 2 r2094S2368N32 r2094S2400N32
private theorem r2094S2432N64 : Budget r2094Packed 2094 r2094Den 2432 64 4 := @join r2094Packed 2094 r2094Den 2432 32 32 2 2 r2094S2432N32 r2094S2464N32
private theorem r2094S2496N64 : Budget r2094Packed 2094 r2094Den 2496 64 4 := @join r2094Packed 2094 r2094Den 2496 32 32 2 2 r2094S2496N32 r2094S2528N32
private theorem r2094S2560N64 : Budget r2094Packed 2094 r2094Den 2560 64 4 := @join r2094Packed 2094 r2094Den 2560 32 32 2 2 r2094S2560N32 r2094S2592N32
private theorem r2094S2624N64 : Budget r2094Packed 2094 r2094Den 2624 64 4 := @join r2094Packed 2094 r2094Den 2624 32 32 2 2 r2094S2624N32 r2094S2656N32
private theorem r2094S2304N128 : Budget r2094Packed 2094 r2094Den 2304 128 9 := @join r2094Packed 2094 r2094Den 2304 64 64 5 4 r2094S2304N64 r2094S2368N64
private theorem r2094S2432N128 : Budget r2094Packed 2094 r2094Den 2432 128 8 := @join r2094Packed 2094 r2094Den 2432 64 64 4 4 r2094S2432N64 r2094S2496N64
private theorem r2094S2560N128 : Budget r2094Packed 2094 r2094Den 2560 128 8 := @join r2094Packed 2094 r2094Den 2560 64 64 4 4 r2094S2560N64 r2094S2624N64
private theorem r2094S2304N256 : Budget r2094Packed 2094 r2094Den 2304 256 17 := @join r2094Packed 2094 r2094Den 2304 128 128 9 8 r2094S2304N128 r2094S2432N128
private theorem r2094S2560N148 : Budget r2094Packed 2094 r2094Den 2560 148 9 := @join r2094Packed 2094 r2094Den 2560 128 20 8 1 r2094S2560N128 r2094S2688N20
private theorem r2094S2304N404 : Budget r2094Packed 2094 r2094Den 2304 404 26 := @join r2094Packed 2094 r2094Den 2304 256 148 17 9 r2094S2304N256 r2094S2560N148
theorem r2094Part3 : Budget r2094Packed 2094 r2094Den 2304 404 26 := r2094S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
