import Round2uBatch2467Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2467G144 : Budget r2467Packed 2467 r2467Den 2304 16 1 := by decide +kernel
private theorem r2467G145 : Budget r2467Packed 2467 r2467Den 2320 16 1 := by decide +kernel
private theorem r2467G146 : Budget r2467Packed 2467 r2467Den 2336 16 1 := by decide +kernel
private theorem r2467G147 : Budget r2467Packed 2467 r2467Den 2352 16 1 := by decide +kernel
private theorem r2467G148 : Budget r2467Packed 2467 r2467Den 2368 16 2 := by decide +kernel
private theorem r2467G149 : Budget r2467Packed 2467 r2467Den 2384 16 58 := by decide +kernel
private theorem r2467G150 : Budget r2467Packed 2467 r2467Den 2400 16 39 := by decide +kernel
private theorem r2467G151 : Budget r2467Packed 2467 r2467Den 2416 16 44 := by decide +kernel
private theorem r2467G152 : Budget r2467Packed 2467 r2467Den 2432 16 25 := by decide +kernel
private theorem r2467G153 : Budget r2467Packed 2467 r2467Den 2448 16 57 := by decide +kernel
private theorem r2467G154 : Budget r2467Packed 2467 r2467Den 2464 16 21 := by decide +kernel
private theorem r2467G155 : Budget r2467Packed 2467 r2467Den 2480 16 22 := by decide +kernel
private theorem r2467G156 : Budget r2467Packed 2467 r2467Den 2496 16 40 := by decide +kernel
private theorem r2467G157 : Budget r2467Packed 2467 r2467Den 2512 16 38 := by decide +kernel
private theorem r2467G158 : Budget r2467Packed 2467 r2467Den 2528 16 35 := by decide +kernel
private theorem r2467G159 : Budget r2467Packed 2467 r2467Den 2544 16 45 := by decide +kernel
private theorem r2467G160 : Budget r2467Packed 2467 r2467Den 2560 16 64 := by decide +kernel
private theorem r2467G161 : Budget r2467Packed 2467 r2467Den 2576 16 91 := by decide +kernel
private theorem r2467G162 : Budget r2467Packed 2467 r2467Den 2592 16 73 := by decide +kernel
private theorem r2467G163 : Budget r2467Packed 2467 r2467Den 2608 16 135 := by decide +kernel
private theorem r2467G164 : Budget r2467Packed 2467 r2467Den 2624 16 93 := by decide +kernel
private theorem r2467G165 : Budget r2467Packed 2467 r2467Den 2640 16 208 := by decide +kernel
private theorem r2467G166 : Budget r2467Packed 2467 r2467Den 2656 16 264 := by decide +kernel
private theorem r2467G167 : Budget r2467Packed 2467 r2467Den 2672 16 210 := by decide +kernel
private theorem r2467G168 : Budget r2467Packed 2467 r2467Den 2688 16 7 := by decide +kernel
private theorem r2467G169 : Budget r2467Packed 2467 r2467Den 2704 4 0 := by decide +kernel
private theorem r2467S2304N32 : Budget r2467Packed 2467 r2467Den 2304 32 2 := @join r2467Packed 2467 r2467Den 2304 16 16 1 1 r2467G144 r2467G145
private theorem r2467S2336N32 : Budget r2467Packed 2467 r2467Den 2336 32 2 := @join r2467Packed 2467 r2467Den 2336 16 16 1 1 r2467G146 r2467G147
private theorem r2467S2368N32 : Budget r2467Packed 2467 r2467Den 2368 32 60 := @join r2467Packed 2467 r2467Den 2368 16 16 2 58 r2467G148 r2467G149
private theorem r2467S2400N32 : Budget r2467Packed 2467 r2467Den 2400 32 83 := @join r2467Packed 2467 r2467Den 2400 16 16 39 44 r2467G150 r2467G151
private theorem r2467S2432N32 : Budget r2467Packed 2467 r2467Den 2432 32 82 := @join r2467Packed 2467 r2467Den 2432 16 16 25 57 r2467G152 r2467G153
private theorem r2467S2464N32 : Budget r2467Packed 2467 r2467Den 2464 32 43 := @join r2467Packed 2467 r2467Den 2464 16 16 21 22 r2467G154 r2467G155
private theorem r2467S2496N32 : Budget r2467Packed 2467 r2467Den 2496 32 78 := @join r2467Packed 2467 r2467Den 2496 16 16 40 38 r2467G156 r2467G157
private theorem r2467S2528N32 : Budget r2467Packed 2467 r2467Den 2528 32 80 := @join r2467Packed 2467 r2467Den 2528 16 16 35 45 r2467G158 r2467G159
private theorem r2467S2560N32 : Budget r2467Packed 2467 r2467Den 2560 32 155 := @join r2467Packed 2467 r2467Den 2560 16 16 64 91 r2467G160 r2467G161
private theorem r2467S2592N32 : Budget r2467Packed 2467 r2467Den 2592 32 208 := @join r2467Packed 2467 r2467Den 2592 16 16 73 135 r2467G162 r2467G163
private theorem r2467S2624N32 : Budget r2467Packed 2467 r2467Den 2624 32 301 := @join r2467Packed 2467 r2467Den 2624 16 16 93 208 r2467G164 r2467G165
private theorem r2467S2656N32 : Budget r2467Packed 2467 r2467Den 2656 32 474 := @join r2467Packed 2467 r2467Den 2656 16 16 264 210 r2467G166 r2467G167
private theorem r2467S2688N20 : Budget r2467Packed 2467 r2467Den 2688 20 7 := @join r2467Packed 2467 r2467Den 2688 16 4 7 0 r2467G168 r2467G169
private theorem r2467S2304N64 : Budget r2467Packed 2467 r2467Den 2304 64 4 := @join r2467Packed 2467 r2467Den 2304 32 32 2 2 r2467S2304N32 r2467S2336N32
private theorem r2467S2368N64 : Budget r2467Packed 2467 r2467Den 2368 64 143 := @join r2467Packed 2467 r2467Den 2368 32 32 60 83 r2467S2368N32 r2467S2400N32
private theorem r2467S2432N64 : Budget r2467Packed 2467 r2467Den 2432 64 125 := @join r2467Packed 2467 r2467Den 2432 32 32 82 43 r2467S2432N32 r2467S2464N32
private theorem r2467S2496N64 : Budget r2467Packed 2467 r2467Den 2496 64 158 := @join r2467Packed 2467 r2467Den 2496 32 32 78 80 r2467S2496N32 r2467S2528N32
private theorem r2467S2560N64 : Budget r2467Packed 2467 r2467Den 2560 64 363 := @join r2467Packed 2467 r2467Den 2560 32 32 155 208 r2467S2560N32 r2467S2592N32
private theorem r2467S2624N64 : Budget r2467Packed 2467 r2467Den 2624 64 775 := @join r2467Packed 2467 r2467Den 2624 32 32 301 474 r2467S2624N32 r2467S2656N32
private theorem r2467S2304N128 : Budget r2467Packed 2467 r2467Den 2304 128 147 := @join r2467Packed 2467 r2467Den 2304 64 64 4 143 r2467S2304N64 r2467S2368N64
private theorem r2467S2432N128 : Budget r2467Packed 2467 r2467Den 2432 128 283 := @join r2467Packed 2467 r2467Den 2432 64 64 125 158 r2467S2432N64 r2467S2496N64
private theorem r2467S2560N128 : Budget r2467Packed 2467 r2467Den 2560 128 1138 := @join r2467Packed 2467 r2467Den 2560 64 64 363 775 r2467S2560N64 r2467S2624N64
private theorem r2467S2304N256 : Budget r2467Packed 2467 r2467Den 2304 256 430 := @join r2467Packed 2467 r2467Den 2304 128 128 147 283 r2467S2304N128 r2467S2432N128
private theorem r2467S2560N148 : Budget r2467Packed 2467 r2467Den 2560 148 1145 := @join r2467Packed 2467 r2467Den 2560 128 20 1138 7 r2467S2560N128 r2467S2688N20
private theorem r2467S2304N404 : Budget r2467Packed 2467 r2467Den 2304 404 1575 := @join r2467Packed 2467 r2467Den 2304 256 148 430 1145 r2467S2304N256 r2467S2560N148
theorem r2467Part3 : Budget r2467Packed 2467 r2467Den 2304 404 1575 := r2467S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
