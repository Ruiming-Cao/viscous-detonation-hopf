import Round2uBatch2532Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2532G144 : Budget r2532Packed 2532 r2532Den 2304 16 1 := by decide +kernel
private theorem r2532G145 : Budget r2532Packed 2532 r2532Den 2320 16 1 := by decide +kernel
private theorem r2532G146 : Budget r2532Packed 2532 r2532Den 2336 16 1 := by decide +kernel
private theorem r2532G147 : Budget r2532Packed 2532 r2532Den 2352 16 1 := by decide +kernel
private theorem r2532G148 : Budget r2532Packed 2532 r2532Den 2368 16 1 := by decide +kernel
private theorem r2532G149 : Budget r2532Packed 2532 r2532Den 2384 16 29 := by decide +kernel
private theorem r2532G150 : Budget r2532Packed 2532 r2532Den 2400 16 23 := by decide +kernel
private theorem r2532G151 : Budget r2532Packed 2532 r2532Den 2416 16 15 := by decide +kernel
private theorem r2532G152 : Budget r2532Packed 2532 r2532Den 2432 16 21 := by decide +kernel
private theorem r2532G153 : Budget r2532Packed 2532 r2532Den 2448 16 17 := by decide +kernel
private theorem r2532G154 : Budget r2532Packed 2532 r2532Den 2464 16 13 := by decide +kernel
private theorem r2532G155 : Budget r2532Packed 2532 r2532Den 2480 16 13 := by decide +kernel
private theorem r2532G156 : Budget r2532Packed 2532 r2532Den 2496 16 9 := by decide +kernel
private theorem r2532G157 : Budget r2532Packed 2532 r2532Den 2512 16 16 := by decide +kernel
private theorem r2532G158 : Budget r2532Packed 2532 r2532Den 2528 16 26 := by decide +kernel
private theorem r2532G159 : Budget r2532Packed 2532 r2532Den 2544 16 35 := by decide +kernel
private theorem r2532G160 : Budget r2532Packed 2532 r2532Den 2560 16 32 := by decide +kernel
private theorem r2532G161 : Budget r2532Packed 2532 r2532Den 2576 16 37 := by decide +kernel
private theorem r2532G162 : Budget r2532Packed 2532 r2532Den 2592 16 50 := by decide +kernel
private theorem r2532G163 : Budget r2532Packed 2532 r2532Den 2608 16 55 := by decide +kernel
private theorem r2532G164 : Budget r2532Packed 2532 r2532Den 2624 16 30 := by decide +kernel
private theorem r2532G165 : Budget r2532Packed 2532 r2532Den 2640 16 99 := by decide +kernel
private theorem r2532G166 : Budget r2532Packed 2532 r2532Den 2656 16 120 := by decide +kernel
private theorem r2532G167 : Budget r2532Packed 2532 r2532Den 2672 16 163 := by decide +kernel
private theorem r2532G168 : Budget r2532Packed 2532 r2532Den 2688 16 4 := by decide +kernel
private theorem r2532G169 : Budget r2532Packed 2532 r2532Den 2704 4 0 := by decide +kernel
private theorem r2532S2304N32 : Budget r2532Packed 2532 r2532Den 2304 32 2 := @join r2532Packed 2532 r2532Den 2304 16 16 1 1 r2532G144 r2532G145
private theorem r2532S2336N32 : Budget r2532Packed 2532 r2532Den 2336 32 2 := @join r2532Packed 2532 r2532Den 2336 16 16 1 1 r2532G146 r2532G147
private theorem r2532S2368N32 : Budget r2532Packed 2532 r2532Den 2368 32 30 := @join r2532Packed 2532 r2532Den 2368 16 16 1 29 r2532G148 r2532G149
private theorem r2532S2400N32 : Budget r2532Packed 2532 r2532Den 2400 32 38 := @join r2532Packed 2532 r2532Den 2400 16 16 23 15 r2532G150 r2532G151
private theorem r2532S2432N32 : Budget r2532Packed 2532 r2532Den 2432 32 38 := @join r2532Packed 2532 r2532Den 2432 16 16 21 17 r2532G152 r2532G153
private theorem r2532S2464N32 : Budget r2532Packed 2532 r2532Den 2464 32 26 := @join r2532Packed 2532 r2532Den 2464 16 16 13 13 r2532G154 r2532G155
private theorem r2532S2496N32 : Budget r2532Packed 2532 r2532Den 2496 32 25 := @join r2532Packed 2532 r2532Den 2496 16 16 9 16 r2532G156 r2532G157
private theorem r2532S2528N32 : Budget r2532Packed 2532 r2532Den 2528 32 61 := @join r2532Packed 2532 r2532Den 2528 16 16 26 35 r2532G158 r2532G159
private theorem r2532S2560N32 : Budget r2532Packed 2532 r2532Den 2560 32 69 := @join r2532Packed 2532 r2532Den 2560 16 16 32 37 r2532G160 r2532G161
private theorem r2532S2592N32 : Budget r2532Packed 2532 r2532Den 2592 32 105 := @join r2532Packed 2532 r2532Den 2592 16 16 50 55 r2532G162 r2532G163
private theorem r2532S2624N32 : Budget r2532Packed 2532 r2532Den 2624 32 129 := @join r2532Packed 2532 r2532Den 2624 16 16 30 99 r2532G164 r2532G165
private theorem r2532S2656N32 : Budget r2532Packed 2532 r2532Den 2656 32 283 := @join r2532Packed 2532 r2532Den 2656 16 16 120 163 r2532G166 r2532G167
private theorem r2532S2688N20 : Budget r2532Packed 2532 r2532Den 2688 20 4 := @join r2532Packed 2532 r2532Den 2688 16 4 4 0 r2532G168 r2532G169
private theorem r2532S2304N64 : Budget r2532Packed 2532 r2532Den 2304 64 4 := @join r2532Packed 2532 r2532Den 2304 32 32 2 2 r2532S2304N32 r2532S2336N32
private theorem r2532S2368N64 : Budget r2532Packed 2532 r2532Den 2368 64 68 := @join r2532Packed 2532 r2532Den 2368 32 32 30 38 r2532S2368N32 r2532S2400N32
private theorem r2532S2432N64 : Budget r2532Packed 2532 r2532Den 2432 64 64 := @join r2532Packed 2532 r2532Den 2432 32 32 38 26 r2532S2432N32 r2532S2464N32
private theorem r2532S2496N64 : Budget r2532Packed 2532 r2532Den 2496 64 86 := @join r2532Packed 2532 r2532Den 2496 32 32 25 61 r2532S2496N32 r2532S2528N32
private theorem r2532S2560N64 : Budget r2532Packed 2532 r2532Den 2560 64 174 := @join r2532Packed 2532 r2532Den 2560 32 32 69 105 r2532S2560N32 r2532S2592N32
private theorem r2532S2624N64 : Budget r2532Packed 2532 r2532Den 2624 64 412 := @join r2532Packed 2532 r2532Den 2624 32 32 129 283 r2532S2624N32 r2532S2656N32
private theorem r2532S2304N128 : Budget r2532Packed 2532 r2532Den 2304 128 72 := @join r2532Packed 2532 r2532Den 2304 64 64 4 68 r2532S2304N64 r2532S2368N64
private theorem r2532S2432N128 : Budget r2532Packed 2532 r2532Den 2432 128 150 := @join r2532Packed 2532 r2532Den 2432 64 64 64 86 r2532S2432N64 r2532S2496N64
private theorem r2532S2560N128 : Budget r2532Packed 2532 r2532Den 2560 128 586 := @join r2532Packed 2532 r2532Den 2560 64 64 174 412 r2532S2560N64 r2532S2624N64
private theorem r2532S2304N256 : Budget r2532Packed 2532 r2532Den 2304 256 222 := @join r2532Packed 2532 r2532Den 2304 128 128 72 150 r2532S2304N128 r2532S2432N128
private theorem r2532S2560N148 : Budget r2532Packed 2532 r2532Den 2560 148 590 := @join r2532Packed 2532 r2532Den 2560 128 20 586 4 r2532S2560N128 r2532S2688N20
private theorem r2532S2304N404 : Budget r2532Packed 2532 r2532Den 2304 404 812 := @join r2532Packed 2532 r2532Den 2304 256 148 222 590 r2532S2304N256 r2532S2560N148
theorem r2532Part3 : Budget r2532Packed 2532 r2532Den 2304 404 812 := r2532S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
