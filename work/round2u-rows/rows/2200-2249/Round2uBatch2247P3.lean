import Round2uBatch2247Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2247G144 : Budget r2247Packed 2247 r2247Den 2304 16 4 := by decide +kernel
private theorem r2247G145 : Budget r2247Packed 2247 r2247Den 2320 16 3 := by decide +kernel
private theorem r2247G146 : Budget r2247Packed 2247 r2247Den 2336 16 1 := by decide +kernel
private theorem r2247G147 : Budget r2247Packed 2247 r2247Den 2352 16 1 := by decide +kernel
private theorem r2247G148 : Budget r2247Packed 2247 r2247Den 2368 16 1 := by decide +kernel
private theorem r2247G149 : Budget r2247Packed 2247 r2247Den 2384 16 1 := by decide +kernel
private theorem r2247G150 : Budget r2247Packed 2247 r2247Den 2400 16 1 := by decide +kernel
private theorem r2247G151 : Budget r2247Packed 2247 r2247Den 2416 16 1 := by decide +kernel
private theorem r2247G152 : Budget r2247Packed 2247 r2247Den 2432 16 1 := by decide +kernel
private theorem r2247G153 : Budget r2247Packed 2247 r2247Den 2448 16 1 := by decide +kernel
private theorem r2247G154 : Budget r2247Packed 2247 r2247Den 2464 16 1 := by decide +kernel
private theorem r2247G155 : Budget r2247Packed 2247 r2247Den 2480 16 1 := by decide +kernel
private theorem r2247G156 : Budget r2247Packed 2247 r2247Den 2496 16 1 := by decide +kernel
private theorem r2247G157 : Budget r2247Packed 2247 r2247Den 2512 16 1 := by decide +kernel
private theorem r2247G158 : Budget r2247Packed 2247 r2247Den 2528 16 1 := by decide +kernel
private theorem r2247G159 : Budget r2247Packed 2247 r2247Den 2544 16 1 := by decide +kernel
private theorem r2247G160 : Budget r2247Packed 2247 r2247Den 2560 16 1 := by decide +kernel
private theorem r2247G161 : Budget r2247Packed 2247 r2247Den 2576 16 1 := by decide +kernel
private theorem r2247G162 : Budget r2247Packed 2247 r2247Den 2592 16 1 := by decide +kernel
private theorem r2247G163 : Budget r2247Packed 2247 r2247Den 2608 16 1 := by decide +kernel
private theorem r2247G164 : Budget r2247Packed 2247 r2247Den 2624 16 2 := by decide +kernel
private theorem r2247G165 : Budget r2247Packed 2247 r2247Den 2640 16 3 := by decide +kernel
private theorem r2247G166 : Budget r2247Packed 2247 r2247Den 2656 16 3 := by decide +kernel
private theorem r2247G167 : Budget r2247Packed 2247 r2247Den 2672 16 2 := by decide +kernel
private theorem r2247G168 : Budget r2247Packed 2247 r2247Den 2688 16 1 := by decide +kernel
private theorem r2247G169 : Budget r2247Packed 2247 r2247Den 2704 4 0 := by decide +kernel
private theorem r2247S2304N32 : Budget r2247Packed 2247 r2247Den 2304 32 7 := @join r2247Packed 2247 r2247Den 2304 16 16 4 3 r2247G144 r2247G145
private theorem r2247S2336N32 : Budget r2247Packed 2247 r2247Den 2336 32 2 := @join r2247Packed 2247 r2247Den 2336 16 16 1 1 r2247G146 r2247G147
private theorem r2247S2368N32 : Budget r2247Packed 2247 r2247Den 2368 32 2 := @join r2247Packed 2247 r2247Den 2368 16 16 1 1 r2247G148 r2247G149
private theorem r2247S2400N32 : Budget r2247Packed 2247 r2247Den 2400 32 2 := @join r2247Packed 2247 r2247Den 2400 16 16 1 1 r2247G150 r2247G151
private theorem r2247S2432N32 : Budget r2247Packed 2247 r2247Den 2432 32 2 := @join r2247Packed 2247 r2247Den 2432 16 16 1 1 r2247G152 r2247G153
private theorem r2247S2464N32 : Budget r2247Packed 2247 r2247Den 2464 32 2 := @join r2247Packed 2247 r2247Den 2464 16 16 1 1 r2247G154 r2247G155
private theorem r2247S2496N32 : Budget r2247Packed 2247 r2247Den 2496 32 2 := @join r2247Packed 2247 r2247Den 2496 16 16 1 1 r2247G156 r2247G157
private theorem r2247S2528N32 : Budget r2247Packed 2247 r2247Den 2528 32 2 := @join r2247Packed 2247 r2247Den 2528 16 16 1 1 r2247G158 r2247G159
private theorem r2247S2560N32 : Budget r2247Packed 2247 r2247Den 2560 32 2 := @join r2247Packed 2247 r2247Den 2560 16 16 1 1 r2247G160 r2247G161
private theorem r2247S2592N32 : Budget r2247Packed 2247 r2247Den 2592 32 2 := @join r2247Packed 2247 r2247Den 2592 16 16 1 1 r2247G162 r2247G163
private theorem r2247S2624N32 : Budget r2247Packed 2247 r2247Den 2624 32 5 := @join r2247Packed 2247 r2247Den 2624 16 16 2 3 r2247G164 r2247G165
private theorem r2247S2656N32 : Budget r2247Packed 2247 r2247Den 2656 32 5 := @join r2247Packed 2247 r2247Den 2656 16 16 3 2 r2247G166 r2247G167
private theorem r2247S2688N20 : Budget r2247Packed 2247 r2247Den 2688 20 1 := @join r2247Packed 2247 r2247Den 2688 16 4 1 0 r2247G168 r2247G169
private theorem r2247S2304N64 : Budget r2247Packed 2247 r2247Den 2304 64 9 := @join r2247Packed 2247 r2247Den 2304 32 32 7 2 r2247S2304N32 r2247S2336N32
private theorem r2247S2368N64 : Budget r2247Packed 2247 r2247Den 2368 64 4 := @join r2247Packed 2247 r2247Den 2368 32 32 2 2 r2247S2368N32 r2247S2400N32
private theorem r2247S2432N64 : Budget r2247Packed 2247 r2247Den 2432 64 4 := @join r2247Packed 2247 r2247Den 2432 32 32 2 2 r2247S2432N32 r2247S2464N32
private theorem r2247S2496N64 : Budget r2247Packed 2247 r2247Den 2496 64 4 := @join r2247Packed 2247 r2247Den 2496 32 32 2 2 r2247S2496N32 r2247S2528N32
private theorem r2247S2560N64 : Budget r2247Packed 2247 r2247Den 2560 64 4 := @join r2247Packed 2247 r2247Den 2560 32 32 2 2 r2247S2560N32 r2247S2592N32
private theorem r2247S2624N64 : Budget r2247Packed 2247 r2247Den 2624 64 10 := @join r2247Packed 2247 r2247Den 2624 32 32 5 5 r2247S2624N32 r2247S2656N32
private theorem r2247S2304N128 : Budget r2247Packed 2247 r2247Den 2304 128 13 := @join r2247Packed 2247 r2247Den 2304 64 64 9 4 r2247S2304N64 r2247S2368N64
private theorem r2247S2432N128 : Budget r2247Packed 2247 r2247Den 2432 128 8 := @join r2247Packed 2247 r2247Den 2432 64 64 4 4 r2247S2432N64 r2247S2496N64
private theorem r2247S2560N128 : Budget r2247Packed 2247 r2247Den 2560 128 14 := @join r2247Packed 2247 r2247Den 2560 64 64 4 10 r2247S2560N64 r2247S2624N64
private theorem r2247S2304N256 : Budget r2247Packed 2247 r2247Den 2304 256 21 := @join r2247Packed 2247 r2247Den 2304 128 128 13 8 r2247S2304N128 r2247S2432N128
private theorem r2247S2560N148 : Budget r2247Packed 2247 r2247Den 2560 148 15 := @join r2247Packed 2247 r2247Den 2560 128 20 14 1 r2247S2560N128 r2247S2688N20
private theorem r2247S2304N404 : Budget r2247Packed 2247 r2247Den 2304 404 36 := @join r2247Packed 2247 r2247Den 2304 256 148 21 15 r2247S2304N256 r2247S2560N148
theorem r2247Part3 : Budget r2247Packed 2247 r2247Den 2304 404 36 := r2247S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
