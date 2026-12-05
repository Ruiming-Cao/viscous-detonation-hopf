import Round2uBatch2704Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2704G144 : Budget r2704Packed 2704 r2704Den 2304 16 1 := by decide +kernel
private theorem r2704G145 : Budget r2704Packed 2704 r2704Den 2320 16 1 := by decide +kernel
private theorem r2704G146 : Budget r2704Packed 2704 r2704Den 2336 16 1 := by decide +kernel
private theorem r2704G147 : Budget r2704Packed 2704 r2704Den 2352 16 1 := by decide +kernel
private theorem r2704G148 : Budget r2704Packed 2704 r2704Den 2368 16 1 := by decide +kernel
private theorem r2704G149 : Budget r2704Packed 2704 r2704Den 2384 16 13 := by decide +kernel
private theorem r2704G150 : Budget r2704Packed 2704 r2704Den 2400 16 9 := by decide +kernel
private theorem r2704G151 : Budget r2704Packed 2704 r2704Den 2416 16 8 := by decide +kernel
private theorem r2704G152 : Budget r2704Packed 2704 r2704Den 2432 16 7 := by decide +kernel
private theorem r2704G153 : Budget r2704Packed 2704 r2704Den 2448 16 6 := by decide +kernel
private theorem r2704G154 : Budget r2704Packed 2704 r2704Den 2464 16 4 := by decide +kernel
private theorem r2704G155 : Budget r2704Packed 2704 r2704Den 2480 16 7 := by decide +kernel
private theorem r2704G156 : Budget r2704Packed 2704 r2704Den 2496 16 8 := by decide +kernel
private theorem r2704G157 : Budget r2704Packed 2704 r2704Den 2512 16 10 := by decide +kernel
private theorem r2704G158 : Budget r2704Packed 2704 r2704Den 2528 16 8 := by decide +kernel
private theorem r2704G159 : Budget r2704Packed 2704 r2704Den 2544 16 18 := by decide +kernel
private theorem r2704G160 : Budget r2704Packed 2704 r2704Den 2560 16 12 := by decide +kernel
private theorem r2704G161 : Budget r2704Packed 2704 r2704Den 2576 16 26 := by decide +kernel
private theorem r2704G162 : Budget r2704Packed 2704 r2704Den 2592 16 20 := by decide +kernel
private theorem r2704G163 : Budget r2704Packed 2704 r2704Den 2608 16 36 := by decide +kernel
private theorem r2704G164 : Budget r2704Packed 2704 r2704Den 2624 16 37 := by decide +kernel
private theorem r2704G165 : Budget r2704Packed 2704 r2704Den 2640 16 65 := by decide +kernel
private theorem r2704G166 : Budget r2704Packed 2704 r2704Den 2656 16 66 := by decide +kernel
private theorem r2704G167 : Budget r2704Packed 2704 r2704Den 2672 16 50 := by decide +kernel
private theorem r2704G168 : Budget r2704Packed 2704 r2704Den 2688 16 83570 := by decide +kernel
private theorem r2704G169 : Budget r2704Packed 2704 r2704Den 2704 4 0 := by decide +kernel
private theorem r2704S2304N32 : Budget r2704Packed 2704 r2704Den 2304 32 2 := @join r2704Packed 2704 r2704Den 2304 16 16 1 1 r2704G144 r2704G145
private theorem r2704S2336N32 : Budget r2704Packed 2704 r2704Den 2336 32 2 := @join r2704Packed 2704 r2704Den 2336 16 16 1 1 r2704G146 r2704G147
private theorem r2704S2368N32 : Budget r2704Packed 2704 r2704Den 2368 32 14 := @join r2704Packed 2704 r2704Den 2368 16 16 1 13 r2704G148 r2704G149
private theorem r2704S2400N32 : Budget r2704Packed 2704 r2704Den 2400 32 17 := @join r2704Packed 2704 r2704Den 2400 16 16 9 8 r2704G150 r2704G151
private theorem r2704S2432N32 : Budget r2704Packed 2704 r2704Den 2432 32 13 := @join r2704Packed 2704 r2704Den 2432 16 16 7 6 r2704G152 r2704G153
private theorem r2704S2464N32 : Budget r2704Packed 2704 r2704Den 2464 32 11 := @join r2704Packed 2704 r2704Den 2464 16 16 4 7 r2704G154 r2704G155
private theorem r2704S2496N32 : Budget r2704Packed 2704 r2704Den 2496 32 18 := @join r2704Packed 2704 r2704Den 2496 16 16 8 10 r2704G156 r2704G157
private theorem r2704S2528N32 : Budget r2704Packed 2704 r2704Den 2528 32 26 := @join r2704Packed 2704 r2704Den 2528 16 16 8 18 r2704G158 r2704G159
private theorem r2704S2560N32 : Budget r2704Packed 2704 r2704Den 2560 32 38 := @join r2704Packed 2704 r2704Den 2560 16 16 12 26 r2704G160 r2704G161
private theorem r2704S2592N32 : Budget r2704Packed 2704 r2704Den 2592 32 56 := @join r2704Packed 2704 r2704Den 2592 16 16 20 36 r2704G162 r2704G163
private theorem r2704S2624N32 : Budget r2704Packed 2704 r2704Den 2624 32 102 := @join r2704Packed 2704 r2704Den 2624 16 16 37 65 r2704G164 r2704G165
private theorem r2704S2656N32 : Budget r2704Packed 2704 r2704Den 2656 32 116 := @join r2704Packed 2704 r2704Den 2656 16 16 66 50 r2704G166 r2704G167
private theorem r2704S2688N20 : Budget r2704Packed 2704 r2704Den 2688 20 83570 := @join r2704Packed 2704 r2704Den 2688 16 4 83570 0 r2704G168 r2704G169
private theorem r2704S2304N64 : Budget r2704Packed 2704 r2704Den 2304 64 4 := @join r2704Packed 2704 r2704Den 2304 32 32 2 2 r2704S2304N32 r2704S2336N32
private theorem r2704S2368N64 : Budget r2704Packed 2704 r2704Den 2368 64 31 := @join r2704Packed 2704 r2704Den 2368 32 32 14 17 r2704S2368N32 r2704S2400N32
private theorem r2704S2432N64 : Budget r2704Packed 2704 r2704Den 2432 64 24 := @join r2704Packed 2704 r2704Den 2432 32 32 13 11 r2704S2432N32 r2704S2464N32
private theorem r2704S2496N64 : Budget r2704Packed 2704 r2704Den 2496 64 44 := @join r2704Packed 2704 r2704Den 2496 32 32 18 26 r2704S2496N32 r2704S2528N32
private theorem r2704S2560N64 : Budget r2704Packed 2704 r2704Den 2560 64 94 := @join r2704Packed 2704 r2704Den 2560 32 32 38 56 r2704S2560N32 r2704S2592N32
private theorem r2704S2624N64 : Budget r2704Packed 2704 r2704Den 2624 64 218 := @join r2704Packed 2704 r2704Den 2624 32 32 102 116 r2704S2624N32 r2704S2656N32
private theorem r2704S2304N128 : Budget r2704Packed 2704 r2704Den 2304 128 35 := @join r2704Packed 2704 r2704Den 2304 64 64 4 31 r2704S2304N64 r2704S2368N64
private theorem r2704S2432N128 : Budget r2704Packed 2704 r2704Den 2432 128 68 := @join r2704Packed 2704 r2704Den 2432 64 64 24 44 r2704S2432N64 r2704S2496N64
private theorem r2704S2560N128 : Budget r2704Packed 2704 r2704Den 2560 128 312 := @join r2704Packed 2704 r2704Den 2560 64 64 94 218 r2704S2560N64 r2704S2624N64
private theorem r2704S2304N256 : Budget r2704Packed 2704 r2704Den 2304 256 103 := @join r2704Packed 2704 r2704Den 2304 128 128 35 68 r2704S2304N128 r2704S2432N128
private theorem r2704S2560N148 : Budget r2704Packed 2704 r2704Den 2560 148 83882 := @join r2704Packed 2704 r2704Den 2560 128 20 312 83570 r2704S2560N128 r2704S2688N20
private theorem r2704S2304N404 : Budget r2704Packed 2704 r2704Den 2304 404 83985 := @join r2704Packed 2704 r2704Den 2304 256 148 103 83882 r2704S2304N256 r2704S2560N148
theorem r2704Part3 : Budget r2704Packed 2704 r2704Den 2304 404 83985 := r2704S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
