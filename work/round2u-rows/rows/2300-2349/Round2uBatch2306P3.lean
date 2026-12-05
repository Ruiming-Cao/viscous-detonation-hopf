import Round2uBatch2306Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2306G144 : Budget r2306Packed 2306 r2306Den 2304 16 46 := by decide +kernel
private theorem r2306G145 : Budget r2306Packed 2306 r2306Den 2320 16 37 := by decide +kernel
private theorem r2306G146 : Budget r2306Packed 2306 r2306Den 2336 16 14 := by decide +kernel
private theorem r2306G147 : Budget r2306Packed 2306 r2306Den 2352 16 12 := by decide +kernel
private theorem r2306G148 : Budget r2306Packed 2306 r2306Den 2368 16 10 := by decide +kernel
private theorem r2306G149 : Budget r2306Packed 2306 r2306Den 2384 16 4 := by decide +kernel
private theorem r2306G150 : Budget r2306Packed 2306 r2306Den 2400 16 4 := by decide +kernel
private theorem r2306G151 : Budget r2306Packed 2306 r2306Den 2416 16 4 := by decide +kernel
private theorem r2306G152 : Budget r2306Packed 2306 r2306Den 2432 16 5 := by decide +kernel
private theorem r2306G153 : Budget r2306Packed 2306 r2306Den 2448 16 4 := by decide +kernel
private theorem r2306G154 : Budget r2306Packed 2306 r2306Den 2464 16 2 := by decide +kernel
private theorem r2306G155 : Budget r2306Packed 2306 r2306Den 2480 16 2 := by decide +kernel
private theorem r2306G156 : Budget r2306Packed 2306 r2306Den 2496 16 6 := by decide +kernel
private theorem r2306G157 : Budget r2306Packed 2306 r2306Den 2512 16 4 := by decide +kernel
private theorem r2306G158 : Budget r2306Packed 2306 r2306Den 2528 16 5 := by decide +kernel
private theorem r2306G159 : Budget r2306Packed 2306 r2306Den 2544 16 5 := by decide +kernel
private theorem r2306G160 : Budget r2306Packed 2306 r2306Den 2560 16 6 := by decide +kernel
private theorem r2306G161 : Budget r2306Packed 2306 r2306Den 2576 16 9 := by decide +kernel
private theorem r2306G162 : Budget r2306Packed 2306 r2306Den 2592 16 7 := by decide +kernel
private theorem r2306G163 : Budget r2306Packed 2306 r2306Den 2608 16 12 := by decide +kernel
private theorem r2306G164 : Budget r2306Packed 2306 r2306Den 2624 16 14 := by decide +kernel
private theorem r2306G165 : Budget r2306Packed 2306 r2306Den 2640 16 33 := by decide +kernel
private theorem r2306G166 : Budget r2306Packed 2306 r2306Den 2656 16 21 := by decide +kernel
private theorem r2306G167 : Budget r2306Packed 2306 r2306Den 2672 16 18 := by decide +kernel
private theorem r2306G168 : Budget r2306Packed 2306 r2306Den 2688 16 1 := by decide +kernel
private theorem r2306G169 : Budget r2306Packed 2306 r2306Den 2704 4 0 := by decide +kernel
private theorem r2306S2304N32 : Budget r2306Packed 2306 r2306Den 2304 32 83 := @join r2306Packed 2306 r2306Den 2304 16 16 46 37 r2306G144 r2306G145
private theorem r2306S2336N32 : Budget r2306Packed 2306 r2306Den 2336 32 26 := @join r2306Packed 2306 r2306Den 2336 16 16 14 12 r2306G146 r2306G147
private theorem r2306S2368N32 : Budget r2306Packed 2306 r2306Den 2368 32 14 := @join r2306Packed 2306 r2306Den 2368 16 16 10 4 r2306G148 r2306G149
private theorem r2306S2400N32 : Budget r2306Packed 2306 r2306Den 2400 32 8 := @join r2306Packed 2306 r2306Den 2400 16 16 4 4 r2306G150 r2306G151
private theorem r2306S2432N32 : Budget r2306Packed 2306 r2306Den 2432 32 9 := @join r2306Packed 2306 r2306Den 2432 16 16 5 4 r2306G152 r2306G153
private theorem r2306S2464N32 : Budget r2306Packed 2306 r2306Den 2464 32 4 := @join r2306Packed 2306 r2306Den 2464 16 16 2 2 r2306G154 r2306G155
private theorem r2306S2496N32 : Budget r2306Packed 2306 r2306Den 2496 32 10 := @join r2306Packed 2306 r2306Den 2496 16 16 6 4 r2306G156 r2306G157
private theorem r2306S2528N32 : Budget r2306Packed 2306 r2306Den 2528 32 10 := @join r2306Packed 2306 r2306Den 2528 16 16 5 5 r2306G158 r2306G159
private theorem r2306S2560N32 : Budget r2306Packed 2306 r2306Den 2560 32 15 := @join r2306Packed 2306 r2306Den 2560 16 16 6 9 r2306G160 r2306G161
private theorem r2306S2592N32 : Budget r2306Packed 2306 r2306Den 2592 32 19 := @join r2306Packed 2306 r2306Den 2592 16 16 7 12 r2306G162 r2306G163
private theorem r2306S2624N32 : Budget r2306Packed 2306 r2306Den 2624 32 47 := @join r2306Packed 2306 r2306Den 2624 16 16 14 33 r2306G164 r2306G165
private theorem r2306S2656N32 : Budget r2306Packed 2306 r2306Den 2656 32 39 := @join r2306Packed 2306 r2306Den 2656 16 16 21 18 r2306G166 r2306G167
private theorem r2306S2688N20 : Budget r2306Packed 2306 r2306Den 2688 20 1 := @join r2306Packed 2306 r2306Den 2688 16 4 1 0 r2306G168 r2306G169
private theorem r2306S2304N64 : Budget r2306Packed 2306 r2306Den 2304 64 109 := @join r2306Packed 2306 r2306Den 2304 32 32 83 26 r2306S2304N32 r2306S2336N32
private theorem r2306S2368N64 : Budget r2306Packed 2306 r2306Den 2368 64 22 := @join r2306Packed 2306 r2306Den 2368 32 32 14 8 r2306S2368N32 r2306S2400N32
private theorem r2306S2432N64 : Budget r2306Packed 2306 r2306Den 2432 64 13 := @join r2306Packed 2306 r2306Den 2432 32 32 9 4 r2306S2432N32 r2306S2464N32
private theorem r2306S2496N64 : Budget r2306Packed 2306 r2306Den 2496 64 20 := @join r2306Packed 2306 r2306Den 2496 32 32 10 10 r2306S2496N32 r2306S2528N32
private theorem r2306S2560N64 : Budget r2306Packed 2306 r2306Den 2560 64 34 := @join r2306Packed 2306 r2306Den 2560 32 32 15 19 r2306S2560N32 r2306S2592N32
private theorem r2306S2624N64 : Budget r2306Packed 2306 r2306Den 2624 64 86 := @join r2306Packed 2306 r2306Den 2624 32 32 47 39 r2306S2624N32 r2306S2656N32
private theorem r2306S2304N128 : Budget r2306Packed 2306 r2306Den 2304 128 131 := @join r2306Packed 2306 r2306Den 2304 64 64 109 22 r2306S2304N64 r2306S2368N64
private theorem r2306S2432N128 : Budget r2306Packed 2306 r2306Den 2432 128 33 := @join r2306Packed 2306 r2306Den 2432 64 64 13 20 r2306S2432N64 r2306S2496N64
private theorem r2306S2560N128 : Budget r2306Packed 2306 r2306Den 2560 128 120 := @join r2306Packed 2306 r2306Den 2560 64 64 34 86 r2306S2560N64 r2306S2624N64
private theorem r2306S2304N256 : Budget r2306Packed 2306 r2306Den 2304 256 164 := @join r2306Packed 2306 r2306Den 2304 128 128 131 33 r2306S2304N128 r2306S2432N128
private theorem r2306S2560N148 : Budget r2306Packed 2306 r2306Den 2560 148 121 := @join r2306Packed 2306 r2306Den 2560 128 20 120 1 r2306S2560N128 r2306S2688N20
private theorem r2306S2304N404 : Budget r2306Packed 2306 r2306Den 2304 404 285 := @join r2306Packed 2306 r2306Den 2304 256 148 164 121 r2306S2304N256 r2306S2560N148
theorem r2306Part3 : Budget r2306Packed 2306 r2306Den 2304 404 285 := r2306S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
