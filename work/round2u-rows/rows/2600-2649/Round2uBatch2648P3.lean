import Round2uBatch2648Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2648G144 : Budget r2648Packed 2648 r2648Den 2304 16 1 := by decide +kernel
private theorem r2648G145 : Budget r2648Packed 2648 r2648Den 2320 16 1 := by decide +kernel
private theorem r2648G146 : Budget r2648Packed 2648 r2648Den 2336 16 1 := by decide +kernel
private theorem r2648G147 : Budget r2648Packed 2648 r2648Den 2352 16 1 := by decide +kernel
private theorem r2648G148 : Budget r2648Packed 2648 r2648Den 2368 16 1 := by decide +kernel
private theorem r2648G149 : Budget r2648Packed 2648 r2648Den 2384 16 14 := by decide +kernel
private theorem r2648G150 : Budget r2648Packed 2648 r2648Den 2400 16 7 := by decide +kernel
private theorem r2648G151 : Budget r2648Packed 2648 r2648Den 2416 16 8 := by decide +kernel
private theorem r2648G152 : Budget r2648Packed 2648 r2648Den 2432 16 6 := by decide +kernel
private theorem r2648G153 : Budget r2648Packed 2648 r2648Den 2448 16 4 := by decide +kernel
private theorem r2648G154 : Budget r2648Packed 2648 r2648Den 2464 16 10 := by decide +kernel
private theorem r2648G155 : Budget r2648Packed 2648 r2648Den 2480 16 4 := by decide +kernel
private theorem r2648G156 : Budget r2648Packed 2648 r2648Den 2496 16 8 := by decide +kernel
private theorem r2648G157 : Budget r2648Packed 2648 r2648Den 2512 16 6 := by decide +kernel
private theorem r2648G158 : Budget r2648Packed 2648 r2648Den 2528 16 7 := by decide +kernel
private theorem r2648G159 : Budget r2648Packed 2648 r2648Den 2544 16 9 := by decide +kernel
private theorem r2648G160 : Budget r2648Packed 2648 r2648Den 2560 16 14 := by decide +kernel
private theorem r2648G161 : Budget r2648Packed 2648 r2648Den 2576 16 25 := by decide +kernel
private theorem r2648G162 : Budget r2648Packed 2648 r2648Den 2592 16 17 := by decide +kernel
private theorem r2648G163 : Budget r2648Packed 2648 r2648Den 2608 16 37 := by decide +kernel
private theorem r2648G164 : Budget r2648Packed 2648 r2648Den 2624 16 28 := by decide +kernel
private theorem r2648G165 : Budget r2648Packed 2648 r2648Den 2640 16 46 := by decide +kernel
private theorem r2648G166 : Budget r2648Packed 2648 r2648Den 2656 16 74 := by decide +kernel
private theorem r2648G167 : Budget r2648Packed 2648 r2648Den 2672 16 47 := by decide +kernel
private theorem r2648G168 : Budget r2648Packed 2648 r2648Den 2688 16 1 := by decide +kernel
private theorem r2648G169 : Budget r2648Packed 2648 r2648Den 2704 4 0 := by decide +kernel
private theorem r2648S2304N32 : Budget r2648Packed 2648 r2648Den 2304 32 2 := @join r2648Packed 2648 r2648Den 2304 16 16 1 1 r2648G144 r2648G145
private theorem r2648S2336N32 : Budget r2648Packed 2648 r2648Den 2336 32 2 := @join r2648Packed 2648 r2648Den 2336 16 16 1 1 r2648G146 r2648G147
private theorem r2648S2368N32 : Budget r2648Packed 2648 r2648Den 2368 32 15 := @join r2648Packed 2648 r2648Den 2368 16 16 1 14 r2648G148 r2648G149
private theorem r2648S2400N32 : Budget r2648Packed 2648 r2648Den 2400 32 15 := @join r2648Packed 2648 r2648Den 2400 16 16 7 8 r2648G150 r2648G151
private theorem r2648S2432N32 : Budget r2648Packed 2648 r2648Den 2432 32 10 := @join r2648Packed 2648 r2648Den 2432 16 16 6 4 r2648G152 r2648G153
private theorem r2648S2464N32 : Budget r2648Packed 2648 r2648Den 2464 32 14 := @join r2648Packed 2648 r2648Den 2464 16 16 10 4 r2648G154 r2648G155
private theorem r2648S2496N32 : Budget r2648Packed 2648 r2648Den 2496 32 14 := @join r2648Packed 2648 r2648Den 2496 16 16 8 6 r2648G156 r2648G157
private theorem r2648S2528N32 : Budget r2648Packed 2648 r2648Den 2528 32 16 := @join r2648Packed 2648 r2648Den 2528 16 16 7 9 r2648G158 r2648G159
private theorem r2648S2560N32 : Budget r2648Packed 2648 r2648Den 2560 32 39 := @join r2648Packed 2648 r2648Den 2560 16 16 14 25 r2648G160 r2648G161
private theorem r2648S2592N32 : Budget r2648Packed 2648 r2648Den 2592 32 54 := @join r2648Packed 2648 r2648Den 2592 16 16 17 37 r2648G162 r2648G163
private theorem r2648S2624N32 : Budget r2648Packed 2648 r2648Den 2624 32 74 := @join r2648Packed 2648 r2648Den 2624 16 16 28 46 r2648G164 r2648G165
private theorem r2648S2656N32 : Budget r2648Packed 2648 r2648Den 2656 32 121 := @join r2648Packed 2648 r2648Den 2656 16 16 74 47 r2648G166 r2648G167
private theorem r2648S2688N20 : Budget r2648Packed 2648 r2648Den 2688 20 1 := @join r2648Packed 2648 r2648Den 2688 16 4 1 0 r2648G168 r2648G169
private theorem r2648S2304N64 : Budget r2648Packed 2648 r2648Den 2304 64 4 := @join r2648Packed 2648 r2648Den 2304 32 32 2 2 r2648S2304N32 r2648S2336N32
private theorem r2648S2368N64 : Budget r2648Packed 2648 r2648Den 2368 64 30 := @join r2648Packed 2648 r2648Den 2368 32 32 15 15 r2648S2368N32 r2648S2400N32
private theorem r2648S2432N64 : Budget r2648Packed 2648 r2648Den 2432 64 24 := @join r2648Packed 2648 r2648Den 2432 32 32 10 14 r2648S2432N32 r2648S2464N32
private theorem r2648S2496N64 : Budget r2648Packed 2648 r2648Den 2496 64 30 := @join r2648Packed 2648 r2648Den 2496 32 32 14 16 r2648S2496N32 r2648S2528N32
private theorem r2648S2560N64 : Budget r2648Packed 2648 r2648Den 2560 64 93 := @join r2648Packed 2648 r2648Den 2560 32 32 39 54 r2648S2560N32 r2648S2592N32
private theorem r2648S2624N64 : Budget r2648Packed 2648 r2648Den 2624 64 195 := @join r2648Packed 2648 r2648Den 2624 32 32 74 121 r2648S2624N32 r2648S2656N32
private theorem r2648S2304N128 : Budget r2648Packed 2648 r2648Den 2304 128 34 := @join r2648Packed 2648 r2648Den 2304 64 64 4 30 r2648S2304N64 r2648S2368N64
private theorem r2648S2432N128 : Budget r2648Packed 2648 r2648Den 2432 128 54 := @join r2648Packed 2648 r2648Den 2432 64 64 24 30 r2648S2432N64 r2648S2496N64
private theorem r2648S2560N128 : Budget r2648Packed 2648 r2648Den 2560 128 288 := @join r2648Packed 2648 r2648Den 2560 64 64 93 195 r2648S2560N64 r2648S2624N64
private theorem r2648S2304N256 : Budget r2648Packed 2648 r2648Den 2304 256 88 := @join r2648Packed 2648 r2648Den 2304 128 128 34 54 r2648S2304N128 r2648S2432N128
private theorem r2648S2560N148 : Budget r2648Packed 2648 r2648Den 2560 148 289 := @join r2648Packed 2648 r2648Den 2560 128 20 288 1 r2648S2560N128 r2648S2688N20
private theorem r2648S2304N404 : Budget r2648Packed 2648 r2648Den 2304 404 377 := @join r2648Packed 2648 r2648Den 2304 256 148 88 289 r2648S2304N256 r2648S2560N148
theorem r2648Part3 : Budget r2648Packed 2648 r2648Den 2304 404 377 := r2648S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
